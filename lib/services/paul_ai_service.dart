import '../models/plant_model.dart';
import '../models/scan_record.dart';
import 'ai/ai_client.dart';
import 'ai/ai_settings.dart';

class ChatMessage {
  final String role;
  final String text;

  /// A photo the person sent, shown in their bubble.
  final String? imagePath;
  ChatMessage({required this.role, required this.text, this.imagePath});
}

class PaulAIService {
  final List<ChatMessage> _memory = [];
  List<Plant> _plants = [];
  Plant? _focusedPlant;

  /// The app language, so replies match it. Set by the chat screen.
  String languageName = 'English';

  void setPlantsContext(List<Plant> plants) => _plants = plants;
  void setFocusedPlant(Plant plant) => _focusedPlant = plant;
  void clearMemory() {
    _memory.clear();
    _scanNote = null;
  }

  String? _scanNote;

  /// The result of the photo this chat is about, so follow-up questions refer to it.
  void setScanNote(ScanRecord r) {
    _scanNote = 'The person scanned a photo of a plant. Result: ${r.commonName}'
        '${r.latinName == null ? '' : ' (${r.latinName})'}, health ${r.health.name}. '
        '${r.hasIssue ? 'Problem: ${r.issue}. ' : ''}${r.summary} '
        '${r.treatment.isEmpty ? '' : 'Suggested steps: ${r.treatment.join(' ')}'}';
  }

  List<ChatMessage> get memory => List.unmodifiable(_memory);

  String _buildSystemPrompt() {
    final buffer = StringBuffer();
    buffer.writeln(
      'You are Paul, a warm, knowledgeable plant care assistant inside the GrowLog app. '
      'You speak like a knowledgeable plant expert: concise, practical and honest about uncertainty. '
      'Never use emojis. Write plain, calm sentences. Keep responses under 150 words unless asked for detail.',
    );

    if (_plants.isNotEmpty) {
      buffer.writeln('\nThe user\'s garden:');
      for (final p in _plants.where((p) => !p.isDead)) {
        buffer.write('- ${p.name}');
        if (p.species != null) buffer.write(' (${p.species})');
        if (p.notes != null && p.notes!.isNotEmpty) {
          buffer.write(' — Notes: ${p.notes}');
        }
        buffer.writeln();
      }
    }

    if (_focusedPlant != null) {
      final p = _focusedPlant!;
      buffer.writeln(
        '\nThe user is currently viewing ${p.name}. '
        'Water every ${p.waterFrequencyDays} days. '
        'Fertilize every ${p.fertilizeFrequencyDays} days. '
        'Mist every ${p.mistFrequencyDays} days.',
      );
    }

    if (_scanNote != null) buffer.writeln('\n$_scanNote');

    buffer.writeln(
      '\nIf asked about a specific plant, reference it by name. '
      'If the user seems worried, be reassuring. '
      'Never make up scientific studies — rely on general horticultural knowledge.',
    );

    return buffer.toString();
  }

  /// Send a text message. Returns Paul's response.
  Future<String> sendMessage(String userMessage) async {
    final client = AiSettings.instance.client;
    if (client == null) {
      throw const AiException('No AI key connected.', kind: AiErrorKind.noKey);
    }
    _memory.add(ChatMessage(role: 'user', text: userMessage));
    try {
      final reply = await client.complete(
        system: languageName == 'English'
            ? _buildSystemPrompt()
            : '${_buildSystemPrompt()}\nAlways reply in $languageName.',
        messages: [
          for (final m in _memory)
            AiMessage(m.role == 'user' ? 'user' : 'assistant', m.text),
        ],
      );
      _memory.add(ChatMessage(role: 'model', text: reply));
      return reply;
    } on AiException catch (e) {
      _memory.removeLast();
      rethrow;
    }
  }
}
