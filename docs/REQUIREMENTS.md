# Requirements

## Requested by the user

- The phone acts as a **touchpad** for the computer.
- Keyboard input works in two ways:
  - **Individual keys**, each sent as it is pressed
  - **Batch**: type a whole text in an input field, then send it at once
- **Speed** is a priority, which is why the protocol is protobuf.
- **Connect by QR code**: scan the code the server prints, then read the IP and port from its URL.
- **Foldable phones** are supported: the app works on the cover screen and the unfolded screen, and when switching between them.

## Decided for the app

- Android first, without choices that rule out iOS
- Name "MK Dictator", application ID `com.anhtran.mkdictator`
- Flutter stable; the project was created with 3.50.4 (Dart 3.14.4)
- `input.proto` is copied from the server into `proto/`, and `dart run tool/check_proto.dart` reports differences
- Pointer motion uses UDP from the start, with a setting to turn it off. The WebSocket is used when the server has UDP disabled.
- Layout: tabs on narrow screens, side by side on wide ones, one pane on each half when half-folded; portrait and landscape
- Interface in English and Vietnamese, following the phone's language
- State management: Flutter's built-in `ChangeNotifier`

## Already decided on the server

These shape the app and are not open here:

- WebSocket carries everything. UDP is optional and carries pointer motion only.
- There is no authentication or encryption, so the app is for trusted networks.
- The server runs on Windows and Linux/Wayland. The Windows side has been tested; the Linux side has only been compiled.

## First version (built)

- Move, tap, two-finger tap, two-finger scroll, tap-and-drag
- Left, middle and right buttons
- Live typing and batch text
- Modifiers (Ctrl, Shift, Alt, Win) and keys missing from phone keyboards: Esc, Tab, Delete, Home, End, arrows
- Enter an address by hand when scanning is not possible
- Remember the last server; reconnect automatically
- Pointer speed, scroll direction and UDP settings

## Proposed, not confirmed

Later:

- Media and volume keys (the server already supports them)
- Function keys and custom shortcut buttons
- Several saved computers
- Hardware keyboard or mouse attached to the phone

Needs server work first:

- Finding servers automatically on the network
- Authentication or encryption
- Clipboard sync, screen view, or absolute pointer positioning
