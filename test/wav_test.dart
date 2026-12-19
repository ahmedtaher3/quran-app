import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/recite/cloud_stt.dart';

void main() {
  test('wav header', () {
    final w = wav(Uint8List(32000), 16000);
    final b = ByteData.sublistView(w);
    expect(String.fromCharCodes(w.sublist(0, 4)), 'RIFF');
    expect(String.fromCharCodes(w.sublist(8, 16)), 'WAVEfmt ');
    expect(b.getUint32(24, Endian.little), 16000);
    expect(b.getUint32(40, Endian.little), 32000);
    expect(w.length, 32044);
  });
}
