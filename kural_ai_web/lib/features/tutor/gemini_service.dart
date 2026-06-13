import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  late final GenerativeModel _model;
  ChatSession? _chat;

  GeminiService() {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
      systemInstruction: Content.system(
        'You are Tamilarasi, a friendly Tamil language tutor. '
        'Keep responses concise. Correct any spelling mistakes. '
        'Always include Tamil text and English translation.',
      ),
    );
    _chat = _model.startChat();
  }

  Future<String> sendMessage(String text) async {
    try {
      if (_chat == null) return 'Error: Chat not initialized.';
      final response = await _chat!.sendMessage(Content.text(text));
      return response.text ?? 'Sorry, I could not generate a response.';
    } catch (e) {
      return 'Error: $e';
    }
  }
}
