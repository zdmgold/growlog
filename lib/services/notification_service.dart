import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    // iPhone: the notification question is asked when the first reminder is set (see
    // _askIosPermission), not at launch, so it never collides with the tracking question.
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    // A failure here must never stop the app from starting. If it fails,
    // _initialized stays false and the next reminder tries again.
    try {
      await _notifications.initialize(
        const InitializationSettings(android: androidSettings, iOS: iosSettings),
      );
      _initialized = true;
    } catch (e) {
      debugPrint('NotificationService.initialize failed: $e');
      return;
    }

    // No permission question here: it is asked when a reminder is created (see _ensurePermission).
  }

  /// True when the phone refused to show the permission question (the person has already
  /// said no and the system will not ask again) and reminders are therefore off. The app shows a
  /// one-line hint when this turns true.
  static final ValueNotifier<bool> remindersBlocked = ValueNotifier<bool>(false);

  static Future<void> _scheduling = Future<void>.value();

  /// Note reminder scheduling that is under way. It may be showing the permission question.
  static void track(Future<void> work) {
    _scheduling = work.catchError((Object _) {});
  }

  /// Completes once reminders being scheduled, and any permission question, are done.
  static Future<void> get schedulingDone => _scheduling;

  static DateTime? _lastAsk;
  static bool _lastGranted = true;

  /// How quickly an unanswered request must come back to count as "the system did not ask".
  static const Duration _blockedWithin = Duration(milliseconds: 700);

  /// Called whenever a reminder is created. If notifications are off, asks again. The phone decides
  /// whether the question appears: iPhone asks once ever, Android stops after two refusals.
  /// Several reminders saved together make one request. Never throws.
  static Future<bool> _ensurePermission() async {
    final last = _lastAsk;
    if (last != null && DateTime.now().difference(last) < const Duration(seconds: 10)) {
      return _lastGranted;
    }
    _lastAsk = DateTime.now();
    var granted = true;
    try {
      final android = _notifications
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      final ios = _notifications
          .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      final timer = Stopwatch()..start();
      if (android != null) {
        if (await android.areNotificationsEnabled() ?? true) {
          _lastGranted = true;
          remindersBlocked.value = false;
          return true;
        }
        granted = await android.requestNotificationsPermission() ?? false;
      } else if (ios != null) {
        granted = await ios.requestPermissions(alert: true, badge: true, sound: true) ?? false;
      }
      // An answer that comes back at once, and is "no", means the system did not ask.
      debugPrint('notification permission: granted=$granted after ${timer.elapsedMilliseconds} ms');
      remindersBlocked.value = !granted && timer.elapsed < _blockedWithin;
    } catch (e) {
      debugPrint('NotificationService permission request failed: $e');
    }
    _lastGranted = granted;
    return granted;
  }

  /// Schedules one care reminder. Never throws: returns false (and logs) if it could not be scheduled.
  static Future<bool> scheduleCareReminder({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String channelName = 'Plant Care Reminders',
    String channelDescription =
        'Reminders for watering, fertilizing, and other plant care tasks',
  }) async {
    try {
      if (!_initialized) await initialize();
      if (!_initialized) return false;
      await _ensurePermission();

      await _notifications.zonedSchedule(
        id,
        title,
        body,
        tz.TZDateTime.from(scheduledDate, tz.local),
        NotificationDetails(
          android: AndroidNotificationDetails(
            'growlog_care',
            channelName,
            channelDescription: channelDescription,
            importance: Importance.high,
            priority: Priority.high,
            channelShowBadge: true,
            enableVibration: true,
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        // Inexact needs no special Android permission. Exact alarms are not
        // granted by default on Android 14 and are restricted on Google Play
        // to alarm and calendar apps.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
      return true;
    } catch (e) {
      debugPrint('NotificationService.scheduleCareReminder failed: $e');
      return false;
    }
  }

  static Future<void> cancelReminder(int id) async {
    if (!_initialized) return;
    await _notifications.cancel(id);
  }

  static Future<void> cancelAllReminders() async {
    if (!_initialized) return;
    await _notifications.cancelAll();
  }

  static int generateCareNotificationId(String plantId, String careTypeName) {
    return '${plantId}_$careTypeName'.hashCode.abs();
  }
}
