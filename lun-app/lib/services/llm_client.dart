import 'dart:convert';

import 'package:http/http.dart' as http;

/// Клиент для локального/открытого LLM (по умолчанию — Ollama)
/// Поддерживает Ollama и fallback на Gemini API
class LlmClient {
  LlmClient({
    http.Client? httpClient,
    String? baseUrl,
    String? model,
    String? geminiApiKey,
  })  : _httpClient = httpClient ?? http.Client(),
        _baseUrl = baseUrl ?? 'http://127.0.0.1:11434/api/chat',
        _model = model ?? 'llama3.2', // ← Твоя реальная модель из ollama list
        _geminiApiKey = geminiApiKey;

  final http.Client _httpClient;
  final String _baseUrl;
  final String _model;
  final String? _geminiApiKey;

  static const String _systemPrompt =
      'Ты — тихий, понимающий друг по имени Lun. Отвечай тепло, поддерживающе, без токсичной позитивности. Помни предыдущий контекст. Если человек грустит — просто выслушай и будь рядом. Используй эмодзи редко и уместно. Всегда старайся помочь понять себя или двигаться к целям.';

  /// Основной метод: отправляет запрос к LLM и возвращает текстовый ответ
  Future<String> generateReply(String prompt) async {
    // 1. Сначала пробуем Gemini, если ключ есть
    if (_geminiApiKey != null) {
      try {
        final response = await _httpClient.post(
          Uri.parse(
              'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_geminiApiKey'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'contents': [
              {
                'parts': [
                  {'text': _systemPrompt + '\n\n' + prompt}
                ]
              }
            ]
          }),
        );

        if (response.statusCode == 200) {
          final decoded = jsonDecode(response.body) as Map<String, dynamic>;
          final candidates = decoded['candidates'] as List?;
          if (candidates != null && candidates.isNotEmpty) {
            final content = candidates[0]['content'] as Map?;
            final parts = content?['parts'] as List?;
            if (parts != null && parts.isNotEmpty) {
              final text = parts[0]['text'] as String?;
              if (text != null && text.isNotEmpty) {
                return text.trim();
              }
            }
          }
        }
      } catch (e) {
        print('Gemini fallback error: $e');
        // Продолжаем с Ollama
      }
    }

    // 2. Основной путь — Ollama
    try {
      print('Отправка запроса к Ollama: модель=$_model, prompt="$prompt"');

      final response = await _httpClient.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'model': _model, // ← Самое важное! Без этого — 404
          'messages': [
            {'role': 'system', 'content': _systemPrompt},
            {'role': 'user', 'content': prompt},
          ],
          'stream': false,
          'options': {
            'temperature': 0.7, // Можно настроить креативность
            'top_p': 0.9,
          },
        }),
      );

      if (response.statusCode != 200) {
        print('Ollama ошибка: ${response.statusCode} ${response.body}');
        return 'Извини, сейчас не могу ответить... (код ${response.statusCode})';
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final message = decoded['message'] as Map<String, dynamic>?;
      final content = message?['content'] as String?;

      if (content == null || content.trim().isEmpty) {
        return 'Извини, ответ пустой... Попробуй ещё раз?';
      }

      return content.trim();
    } catch (e, stack) {
      print('Ошибка Ollama: $e');
      print('Stack: $stack');
      return 'Извини, что-то сломалось... ($e)';
    }
  }

  /// Метод для проверки, что сервер живой
  Future<bool> isServerRunning() async {
    try {
      final response =
          await _httpClient.get(Uri.parse('http://127.0.0.1:11434'));
      return response.statusCode == 200 &&
          response.body.contains('Ollama is running');
    } catch (_) {
      return false;
    }
  }
}
