import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  //AIzaSyB4LJN7aZAbxhi_e3xQHaxnPKM8BmAkrCg
  //gemini-2.5-flash
  static const String _apiKey = 'YOUR_API_KEY';
  static const String _model = 'YOUR_MODEL';

  static Future<String> sendMessage(String userMessage) async {
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$_apiKey',
    );

    final headers = {'Content-Type': 'application/json'};

    final body = jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": userMessage}
          ]
        }
      ]
    });

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"];
        return text ?? "⚠️ No response from Gemini.";
      } else {
        return "❌ Error ${response.statusCode}: ${response.body}";
      }
    } catch (e) {
      return "⚠️ Network error: $e";
    }
  }
}
