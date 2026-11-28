import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:carts_app/Utils/remote_urls.dart';

class ImageSearchService {
  // OpenAI API key can be passed via environment (--dart-define=OPENAI_API_KEY=...)
  static const String fallbackOpenAiApiKey = String.fromEnvironment('OPENAI_API_KEY', defaultValue: '');

  /// Detects the item in an image using OpenAI Vision.
  /// Tries server-side backend endpoint first; falls back to direct OpenAI Vision call if server is unreachable.
  static Future<String> detectItem(XFile imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final base64String = base64Encode(bytes);
    final dataUri = "data:image/jpeg;base64,$base64String";

    // 1. Try Laravel Backend endpoint first
    try {
      log("Calling server image-search endpoint: ${RemoteUrl.imageSearch}");
      final serverResponse = await http
          .post(
            Uri.parse(RemoteUrl.imageSearch),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({
              'image_base64': dataUri,
            }),
          )
          .timeout(const Duration(seconds: 25));

      if (serverResponse.statusCode == 200) {
        final decoded = jsonDecode(serverResponse.body);
        if (decoded['response'] == true && decoded['query'] != null) {
          final query = _cleanQueryText(decoded['query'].toString());
          if (query.isNotEmpty) {
            log("Server detected item: $query");
            return query;
          }
        }
      } else {
        log("Server image-search returned status ${serverResponse.statusCode}: ${serverResponse.body}");
      }
    } catch (e) {
      log("Server image-search failed or unreachable: $e. Falling back to direct OpenAI API.");
    }

    // 2. Direct OpenAI Vision API Fallback
    return await _detectDirectFromOpenAi(dataUri);
  }

  static Future<String> _detectDirectFromOpenAi(String dataUri) async {
    if (fallbackOpenAiApiKey.isEmpty) {
      log("Direct OpenAI API key is not configured.");
      return "";
    }
    const prompt =
        "Identify the primary retail product or item shown in this image.\n"
        "Provide ONLY a concise, specific e-commerce search query (1 to 5 words) suitable for searching a shopping catalog in India (e.g., 'Apple iPhone 15', 'boAt Airdopes 141', 'Puma running shoes', 'Casio watch', 'Handbag', 'Coffee mug').\n"
        "Return ONLY the plain product name text with no quotes, no markdown, no explanations, and no extra punctuation.";

    try {
      final response = await http
          .post(
            Uri.parse('https://api.openai.com/v1/chat/completions'),
            headers: {
              'Authorization': 'Bearer $fallbackOpenAiApiKey',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'model': 'gpt-4o-mini',
              'messages': [
                {
                  'role': 'user',
                  'content': [
                    {'type': 'text', 'text': prompt},
                    {
                      'type': 'image_url',
                      'image_url': {
                        'url': dataUri,
                        'detail': 'low',
                      }
                    }
                  ]
                }
              ],
              'max_tokens': 50,
              'temperature': 0.2,
            }),
          )
          .timeout(const Duration(seconds: 25));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final rawText = decoded['choices'][0]['message']['content'] ?? '';
        final query = _cleanQueryText(rawText.toString());
        if (query.isNotEmpty) {
          return query;
        }
        throw Exception("Could not recognize item from image.");
      } else {
        final decoded = jsonDecode(response.body);
        final errorMsg = decoded['error']?['message'] ??
            "OpenAI API error with status ${response.statusCode}";
        throw Exception(errorMsg);
      }
    } catch (e) {
      log("Direct OpenAI call failed: $e");
      rethrow;
    }
  }

  static String _cleanQueryText(String raw) {
    return raw
        .replaceAll('"', '')
        .replaceAll("'", '')
        .replaceAll('`', '')
        .replaceAll('\n', ' ')
        .replaceAll(RegExp(r'\.+$'), '')
        .trim();
  }
}
