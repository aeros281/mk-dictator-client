import 'package:flutter_test/flutter_test.dart';
import 'package:mkdictator/remote/server_address.dart';

void main() {
  test('accepts QR URLs and typed addresses', () {
    const cases = {
      'http://192.168.68.76:8765': '192.168.68.76:8765',
      'http://192.168.68.76:80/': '192.168.68.76:80',
      ' 192.168.1.5 ': '192.168.1.5:8765',
      '192.168.1.5:9000': '192.168.1.5:9000',
      'desk.local': 'desk.local:8765',
      'http://[::1]:8765': '[::1]:8765',
    };
    cases.forEach((input, expected) {
      expect(ServerAddress.parse(input).toString(), expected, reason: input);
    });
  });

  test('rejects anything else', () {
    for (final input in [
      '',
      'https://example.com',
      'WIFI:S:home;T:WPA;P:secret;;',
      'two words',
      '192.168.1.5:99999',
      '192.168.1.5:0',
      'http://user@host',
    ]) {
      expect(ServerAddress.parse(input), isNull, reason: input);
    }
  });
}
