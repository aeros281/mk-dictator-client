/// USB HID usages, `(page << 16) | id`.
abstract final class Keys {
  static const enter = 0x70028;
  static const escape = 0x70029;
  static const backspace = 0x7002a;
  static const tab = 0x7002b;
  static const home = 0x7004a;
  static const pageUp = 0x7004b;
  static const delete = 0x7004c;
  static const end = 0x7004d;
  static const pageDown = 0x7004e;
  static const right = 0x7004f;
  static const left = 0x70050;
  static const down = 0x70051;
  static const up = 0x70052;
  static const f1 = 0x7003a; // F2 to F12 follow.
  static const nextTrack = 0xc00b5;
  static const previousTrack = 0xc00b6;
  static const playPause = 0xc00cd;
  static const mute = 0xc00e2;
  static const volumeUp = 0xc00e9;
  static const volumeDown = 0xc00ea;
  static const brightnessUp = 0xc006f;
  static const brightnessDown = 0xc0070;
  static const control = 0x700e0;
  static const shift = 0x700e1;
  static const alt = 0x700e2;
  static const meta = 0x700e3;

  static const modifiers = [control, shift, alt, meta];

  static const _symbols = {
    '0': 0x70027, ' ': 0x7002c, '-': 0x7002d, '=': 0x7002e, '+': 0x7002e, //
    '[': 0x7002f, ']': 0x70030, r'\': 0x70031, ';': 0x70033, "'": 0x70034,
    '`': 0x70035, ',': 0x70036, '.': 0x70037, '/': 0x70038,
  };

  /// The key for a character in a shortcut, assuming a US layout.
  static int? forCharacter(String character) {
    if (character.length != 1) return null;
    final code = character.toLowerCase().codeUnitAt(0);
    if (code >= 0x61 && code <= 0x7a) return 0x70004 + code - 0x61;
    if (code >= 0x31 && code <= 0x39) return 0x7001e + code - 0x31;
    return _symbols[character];
  }
}
