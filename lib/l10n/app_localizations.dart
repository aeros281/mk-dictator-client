import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'MK Dictator'**
  String get appTitle;

  /// No description provided for @connectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to a computer'**
  String get connectTitle;

  /// No description provided for @connectHelp.
  ///
  /// In en, this message translates to:
  /// **'Start the mk-dictator server on the computer, then scan the QR code it shows. Use a network you trust: the connection is not encrypted.'**
  String get connectHelp;

  /// No description provided for @scanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get scanQr;

  /// No description provided for @scanHelp.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the QR code shown by the server'**
  String get scanHelp;

  /// No description provided for @scanInvalid.
  ///
  /// In en, this message translates to:
  /// **'This is not a server QR code'**
  String get scanInvalid;

  /// No description provided for @scanFailed.
  ///
  /// In en, this message translates to:
  /// **'The camera is not available. Allow camera access in the phone\'s settings, or type the address instead.'**
  String get scanFailed;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'192.168.1.5:8765'**
  String get addressHint;

  /// No description provided for @addressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an address such as 192.168.1.5:8765'**
  String get addressInvalid;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @connecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get connecting;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @latency.
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String latency(int ms);

  /// No description provided for @waiting.
  ///
  /// In en, this message translates to:
  /// **'Not connected, retrying…'**
  String get waiting;

  /// No description provided for @versionMismatch.
  ///
  /// In en, this message translates to:
  /// **'The server uses a different protocol version. Some things may not work.'**
  String get versionMismatch;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server: {message}'**
  String serverError(String message);

  /// No description provided for @changeComputer.
  ///
  /// In en, this message translates to:
  /// **'Change computer'**
  String get changeComputer;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @touchpad.
  ///
  /// In en, this message translates to:
  /// **'Touchpad'**
  String get touchpad;

  /// No description provided for @keyboard.
  ///
  /// In en, this message translates to:
  /// **'Keyboard'**
  String get keyboard;

  /// No description provided for @touchpadHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to click · Two fingers to scroll\nTap with two fingers to right-click\nTap, then drag to hold'**
  String get touchpadHint;

  /// No description provided for @leftButton.
  ///
  /// In en, this message translates to:
  /// **'Left button'**
  String get leftButton;

  /// No description provided for @middleButton.
  ///
  /// In en, this message translates to:
  /// **'Middle button'**
  String get middleButton;

  /// No description provided for @rightButton.
  ///
  /// In en, this message translates to:
  /// **'Right button'**
  String get rightButton;

  /// No description provided for @liveLabel.
  ///
  /// In en, this message translates to:
  /// **'Type live'**
  String get liveLabel;

  /// No description provided for @liveHelp.
  ///
  /// In en, this message translates to:
  /// **'Each character is sent as you type'**
  String get liveHelp;

  /// No description provided for @batchLabel.
  ///
  /// In en, this message translates to:
  /// **'Type first, then send'**
  String get batchLabel;

  /// No description provided for @enterAfter.
  ///
  /// In en, this message translates to:
  /// **'Press Enter after'**
  String get enterAfter;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @notSent.
  ///
  /// In en, this message translates to:
  /// **'Not connected. The text was kept.'**
  String get notSent;

  /// No description provided for @pointerSpeed.
  ///
  /// In en, this message translates to:
  /// **'Pointer speed'**
  String get pointerSpeed;

  /// No description provided for @speedValue.
  ///
  /// In en, this message translates to:
  /// **'{speed}×'**
  String speedValue(String speed);

  /// No description provided for @reverseScroll.
  ///
  /// In en, this message translates to:
  /// **'Reverse scrolling'**
  String get reverseScroll;

  /// No description provided for @reverseScrollHelp.
  ///
  /// In en, this message translates to:
  /// **'Off: content follows your fingers'**
  String get reverseScrollHelp;

  /// No description provided for @useUdp.
  ///
  /// In en, this message translates to:
  /// **'Fast pointer motion (UDP)'**
  String get useUdp;

  /// No description provided for @useUdpHelp.
  ///
  /// In en, this message translates to:
  /// **'Turn this off if clicks work but the pointer does not move'**
  String get useUdpHelp;

  /// No description provided for @keyBackspace.
  ///
  /// In en, this message translates to:
  /// **'Backspace'**
  String get keyBackspace;

  /// No description provided for @keyLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get keyLeft;

  /// No description provided for @keyRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get keyRight;

  /// No description provided for @keyUp.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get keyUp;

  /// No description provided for @keyDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get keyDown;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
