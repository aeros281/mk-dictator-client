// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MK Dictator';

  @override
  String get connectTitle => 'Connect to a computer';

  @override
  String get connectHelp =>
      'Start the mk-dictator server on the computer, then scan the QR code it shows. Use a network you trust: the connection is not encrypted.';

  @override
  String get scanQr => 'Scan QR code';

  @override
  String get scanHelp => 'Point the camera at the QR code shown by the server';

  @override
  String get scanInvalid => 'This is not a server QR code';

  @override
  String get scanFailed =>
      'The camera is not available. Allow camera access in the phone\'s settings, or type the address instead.';

  @override
  String get address => 'Address';

  @override
  String get addressHint => '192.168.1.5:8765';

  @override
  String get addressInvalid => 'Enter an address such as 192.168.1.5:8765';

  @override
  String get connect => 'Connect';

  @override
  String get connecting => 'Connecting…';

  @override
  String get connected => 'Connected';

  @override
  String latency(int ms) {
    return '$ms ms';
  }

  @override
  String get waiting => 'Not connected, retrying…';

  @override
  String get versionMismatch =>
      'The server uses a different protocol version. Some things may not work.';

  @override
  String serverError(String message) {
    return 'Server: $message';
  }

  @override
  String get changeComputer => 'Change computer';

  @override
  String get settings => 'Settings';

  @override
  String get touchpad => 'Touchpad';

  @override
  String get keyboard => 'Keyboard';

  @override
  String get touchpadHint =>
      'Tap to click · Two fingers to scroll\nTap with two fingers to right-click\nTap, then drag to hold';

  @override
  String get leftButton => 'Left button';

  @override
  String get middleButton => 'Middle button';

  @override
  String get rightButton => 'Right button';

  @override
  String get liveLabel => 'Type live';

  @override
  String get liveHelp => 'Each character is sent as you type';

  @override
  String get batchLabel => 'Type first, then send';

  @override
  String get enterAfter => 'Press Enter after';

  @override
  String get send => 'Send';

  @override
  String get notSent => 'Not connected. The text was kept.';

  @override
  String get pointerSpeed => 'Pointer speed';

  @override
  String speedValue(String speed) {
    return '$speed×';
  }

  @override
  String get acceleration => 'Pointer acceleration';

  @override
  String get accelerationHelp => 'Fast swipes move the pointer further';

  @override
  String get reverseScroll => 'Reverse scrolling';

  @override
  String get reverseScrollHelp => 'Off: content follows your fingers';

  @override
  String get useUdp => 'Fast pointer motion (UDP)';

  @override
  String get useUdpHelp =>
      'Turn this off if clicks work but the pointer does not move';

  @override
  String get keyBackspace => 'Backspace';

  @override
  String get keyLeft => 'Left';

  @override
  String get keyRight => 'Right';

  @override
  String get keyUp => 'Up';

  @override
  String get keyDown => 'Down';

  @override
  String get keyPreviousTrack => 'Previous track';

  @override
  String get keyPlayPause => 'Play or pause';

  @override
  String get keyNextTrack => 'Next track';

  @override
  String get keyMute => 'Mute';

  @override
  String get keyVolumeDown => 'Volume down';

  @override
  String get keyVolumeUp => 'Volume up';

  @override
  String get keyBrightnessDown => 'Brightness down';

  @override
  String get keyBrightnessUp => 'Brightness up';

  @override
  String get macros => 'Macros';

  @override
  String get macrosHelp =>
      'A macro sends several steps with one tap. Example: Ctrl + T, then “youtube.com”, then Enter opens YouTube in a new browser tab.';

  @override
  String get newMacro => 'New macro';

  @override
  String get editMacro => 'Edit macro';

  @override
  String editNamed(String name) {
    return 'Edit $name';
  }

  @override
  String get macroNotSent => 'The macro did not finish. Check the connection.';

  @override
  String get macroName => 'Name';

  @override
  String get macroNameMissing => 'Enter a name';

  @override
  String get macroIcon => 'Choose an icon';

  @override
  String get macroSteps => 'Steps';

  @override
  String get macroStepsMissing => 'Add at least one step';

  @override
  String get stepPress => 'Press a key';

  @override
  String get stepText => 'Type text';

  @override
  String get stepKey => 'Key';

  @override
  String get stepOneCharacter => 'One character';

  @override
  String get stepCharacter => 'Character';

  @override
  String get stepCharacterMissing => 'Enter one';

  @override
  String get stepCharacterNoKey => 'Not usable with Ctrl, Shift, Alt or Win';

  @override
  String get stepTextLabel => 'Text to type';

  @override
  String get stepTextMissing => 'Enter some text';

  @override
  String get stepRemove => 'Remove step';

  @override
  String get stepMove => 'Move step';

  @override
  String get macroPrivacy =>
      'Macros are saved on this phone without encryption. Do not put passwords in them.';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get discard => 'Discard';

  @override
  String get macroDeleteQuestion => 'Delete this macro?';

  @override
  String get macroDiscardQuestion => 'Discard your changes?';

  @override
  String get iconSearch => 'Search icons, such as Netflix';

  @override
  String get iconLetter => 'First letter';

  @override
  String get iconGeneral => 'General';

  @override
  String get iconBrands => 'Brands';

  @override
  String get iconNone => 'No icons found';

  @override
  String get iconCredits =>
      'Brand icons from Simple Icons and Bootstrap Icons. Logos are trademarks of their owners.';
}
