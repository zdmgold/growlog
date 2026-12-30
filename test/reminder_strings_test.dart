import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/l10n/app_localizations.dart';
import 'package:growlog/models/scan_record.dart';
import 'package:growlog/screens/plant_detail_screen.dart';
import 'package:growlog/services/scan_service.dart';

const _langs = ['en', 'es', 'fr', 'de', 'pt', 'ar', 'hi', 'ja', 'ko', 'zh', 'he'];

void main() {
  test('every language has all 12 reminder texts, the channel text and the plant name in them', () async {
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    for (final code in _langs) {
      final l = await AppLocalizations.delegate.load(Locale(code));
      final titles = [
        l.reminderTitleWater('Aloe'),
        l.reminderTitleFertilize('Aloe'),
        l.reminderTitleMist('Aloe'),
        l.reminderTitleRepot('Aloe'),
        l.reminderTitlePrune('Aloe'),
        l.reminderTitleTreat('Aloe'),
      ];
      final bodies = [
        l.reminderBodyWater('Aloe'),
        l.reminderBodyFertilize('Aloe'),
        l.reminderBodyMist('Aloe'),
        l.reminderBodyRepot('Aloe'),
        l.reminderBodyPrune('Aloe'),
        l.reminderBodyTreat('Aloe'),
      ];
      for (final t in [...titles, ...bodies]) {
        expect(t.contains('Aloe'), isTrue, reason: '$code: $t');
        expect(t.contains('{'), isFalse, reason: '$code: $t');
      }
      expect(l.notificationChannelName.trim().isNotEmpty, isTrue, reason: code);
      expect(l.notificationChannelDescription.trim().isNotEmpty, isTrue, reason: code);
      if (code != 'en') {
        expect(titles[0] == en.reminderTitleWater('Aloe'), isFalse, reason: '$code title not translated');
        expect(bodies[0] == en.reminderBodyWater('Aloe'), isFalse, reason: '$code body not translated');
        expect(l.notificationChannelName == en.notificationChannelName, isFalse, reason: code);
        expect(l.unknownPlant == en.unknownPlant, isFalse, reason: code);
      }
    }
  });

  test('an unnamed scan shows "Unknown plant" in the app language; a named one keeps its name', () async {
    final unnamed = ScanService.parse('IS_PLANT: yes\nSPECIES:\nHEALTH: Healthy', id: 'x', imagePath: '/tmp/x.jpg');
    expect(unnamed.commonName, ScanRecord.unknownName);
    final de = await AppLocalizations.delegate.load(const Locale('de'));
    final ja = await AppLocalizations.delegate.load(const Locale('ja'));
    expect(unnamed.displayName(de), 'Unbekannte Pflanze');
    expect(unnamed.displayName(ja), '不明な植物');
    final named = ScanService.parse('IS_PLANT: yes\nSPECIES: Aloe\nHEALTH: Healthy', id: 'y', imagePath: '/tmp/y.jpg');
    expect(named.displayName(de), 'Aloe');
  });

  test('the Hero tag differs per screen, so Home and Garden cards never share one', () {
    expect(PlantDetailScreen.heroTagFor('home', 'p1'), isNot(PlantDetailScreen.heroTagFor('garden', 'p1')));
    expect(PlantDetailScreen.heroTagFor('home', 'p1'), isNot(PlantDetailScreen.heroTagFor('home', 'p2')));
  });

  test('care badge phrases use noun forms in every language, and they differ from the verb labels where a language needs it', () async {
    final es = await AppLocalizations.delegate.load(const Locale('es'));
    expect(es.careOverdue(es.careNounWater), 'Atrasado: Riego');
    final fr = await AppLocalizations.delegate.load(const Locale('fr'));
    expect(fr.careOverdue(fr.careNounWater), 'Arrosage en retard');
    final pt = await AppLocalizations.delegate.load(const Locale('pt'));
    expect(pt.careOverdue(pt.careNounWater), 'Atrasado: Rega');
    for (final code in _langs) {
      final l = await AppLocalizations.delegate.load(Locale(code));
      for (final n in [l.careNounWater, l.careNounFertilize, l.careNounMist, l.careNounRepot, l.careNounPrune, l.careNounTreat]) {
        expect(n.trim().isNotEmpty, isTrue, reason: code);
      }
    }
  });
}
