import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:untitled/core/ai_proxy.dart';

const _proxy = String.fromEnvironment('AI_PROXY_URL', defaultValue: aiProxyUrl);

/// Cloud speech-to-text through the AI proxy (proxy/worker.js, which holds
/// the OpenAI key): copes with a child's unclear pronunciation better than
/// the on-device engines. Throws on any failure so callers fall back.
class CloudStt {
  /// Asks the proxy whether cloud recitation is on (switched in the
  /// Cloudflare dashboard). Off on any failure: on-device engine only.
  static Future<bool> available() async {
    if (_proxy.isEmpty) return false;
    try {
      final res = await http
          .get(Uri.parse(_proxy))
          .timeout(const Duration(seconds: 3));
      return res.statusCode == 200 && jsonDecode(res.body)['stt'] == true;
    } catch (_) {
      return false;
    }
  }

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

/// 16-bit mono PCM -> WAV file bytes.
Uint8List wav(Uint8List pcm, int rate) {
  final h = ByteData(44);
  void tag(int at, String s) {
    for (var i = 0; i < 4; i++) {
      h.setUint8(at + i, s.codeUnitAt(i));
    }
  }

  tag(0, 'RIFF');
  h.setUint32(4, 36 + pcm.length, Endian.little);
  tag(8, 'WAVE');
  tag(12, 'fmt ');
  h.setUint32(16, 16, Endian.little);
  h.setUint16(20, 1, Endian.little); // PCM
  h.setUint16(22, 1, Endian.little); // mono
  h.setUint32(24, rate, Endian.little);
  h.setUint32(28, rate * 2, Endian.little);
  h.setUint16(32, 2, Endian.little);
  h.setUint16(34, 16, Endian.little);
  tag(36, 'data');
  h.setUint32(40, pcm.length, Endian.little);
  return Uint8List.fromList([...h.buffer.asUint8List(), ...pcm]);
}
