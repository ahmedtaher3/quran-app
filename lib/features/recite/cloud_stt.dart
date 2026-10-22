import 'dart:convert';

import 'package:http/http.dart' as http;

/// Set at build time: `flutter run --dart-define-from-file=secrets.json`.
/// Empty -> the app only uses on-device speech recognition.
// ponytail: key ships inside the app binary, fine for a family device;
// move it behind a small proxy (e.g. Cloudflare Worker) before publishing.
const _key = String.fromEnvironment('OPENAI_API_KEY');
const _model = String.fromEnvironment('OPENAI_STT_MODEL',
    defaultValue: 'gpt-4o-mini-transcribe');

/// OpenAI speech-to-text: copes with a child's unclear pronunciation better
/// than the on-device engines. Throws on any failure so callers fall back.
class CloudStt {
  static bool get enabled => _key.isNotEmpty;

  /// [prompt] biases recognition toward the expected ayah.
  static Future<String> transcribe(String path, {String? prompt}) async {
    final req = http.MultipartRequest(
        'POST', Uri.parse('https://api.openai.com/v1/audio/transcriptions'))
      ..headers['Authorization'] = 'Bearer $_key'
      ..fields['model'] = _model
      ..fields['language'] = 'ar'
      ..files.add(await http.MultipartFile.fromPath('file', path));
    if (prompt != null) req.fields['prompt'] = prompt;
    final res = await http.Response.fromStream(
        await req.send().timeout(const Duration(seconds: 20)));
    if (res.statusCode != 200) {
      throw Exception('STT ${res.statusCode}: ${res.body}');
    }
    return (jsonDecode(utf8.decode(res.bodyBytes))['text'] as String?) ?? '';
  }
}
