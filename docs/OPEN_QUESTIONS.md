# Open questions

Suggestions are starting points, not decisions.

## Before building features

1. **What goes in the first version?** See the proposed list in [REQUIREMENTS.md](REQUIREMENTS.md).
2. **WebSocket only, or UDP from the start?** *Suggestion: WebSocket first, with motion behind one `moveBy` method. Add UDP after measuring on real Wi-Fi.*
3. **Screen layout?** One screen with touchpad and keyboard, or separate tabs? Portrait, landscape or both? What should change between the cover, unfolded and half-folded screens of a foldable? *Suggestion: tabs on narrow screens, touchpad and keyboard together on wide or half-folded ones.*
4. **Which state management?** *Suggestion: Flutter's built-in `ChangeNotifier` or `ValueNotifier`; the app has little shared state.*
5. **Which languages in the UI?** English, Vietnamese or both?

## Packages to evaluate

Versions and maintenance status were not checked, because pub.dev was unreachable when this was written.

| Need | Candidate |
| --- | --- |
| WebSocket | `web_socket_channel`, or `dart:io` directly |
| Protobuf | `protobuf`, `fixnum`; `protoc_plugin` to generate code (also needs `protoc`, which was not on the PC's PATH) |
| QR scanning | `mobile_scanner` |
| Saved settings | `shared_preferences` |
| Keep screen on | `wakelock_plus` |
