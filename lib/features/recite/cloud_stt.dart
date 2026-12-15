import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:untitled/core/ai_proxy.dart';

const _proxy = String.fromEnvironment('AI_PROXY_URL', defaultValue: aiProxyUrl);

/// Cloud speech-to-text through the AI proxy (proxy/worker.js, which holds
/// the OpenAI key): copes with a child's unclear pronunciation better than
/// the on-device engines. Throws on any failure so callers fall back.
class CloudStt {
  static bool get enabled => cloudSttOn && _proxy.isNotEmpty;

  /// [prompt] biases recognition toward the expected ayah.
  static Future<String> transcribe(String path, {String? prompt}) async {
    final req = http.MultipartRequest('POST', Uri.parse('$_proxy/stt'))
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
