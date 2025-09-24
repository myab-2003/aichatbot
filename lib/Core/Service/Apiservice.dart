import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenRouterService {
  static const String _apiKey = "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"; // ⚠️ يفضل وضعه في backend
  static const String _apiUrl = "https://openrouter.ai/api/v1/chat/completions";

  Future<String> sendMessage(String userMessage) async {
    final headers = {
      'Authorization': 'Bearer $_apiKey',
      'Content-Type': 'application/json',
    };

    final body = jsonEncode({
      'model': 'deepseek/deepseek-v3.1-terminus',
      'messages': [
        {'role': 'system', 'content': 'You are a helpful assistant.'},
        {'role': 'user', 'content': userMessage},
      ],
      'max_tokens': 200,
      'temperature': 0.7,
    });

    final res = await http.post(
      Uri.parse(_apiUrl),
      headers: headers,
      body: body,
    );
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final content = data['choices']?[0]?['message']?['content'];
      if (content is String) return content;
      throw Exception('Unexpected response structure');
    } else {
      throw Exception('API error ${res.statusCode}: ${res.body}');
    }
  }
}
