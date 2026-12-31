import 'package:flutter_test/flutter_test.dart';
import 'package:quron_nuri/logic/audio_size.dart';

void main() {
  test('hajm taxmini va yozilishi', () {
    expect(estimateBytes(10), 10 * defaultBytesPerWord);
    expect(estimateBytes(10, knownBytes: 300, knownWords: 3), 1000);
    expect(formatBytes(1572864), '1.5 MB');
    expect(formatBytes(2 * 1024 * 1024 * 1024), '2.0 GB');
  });
}
