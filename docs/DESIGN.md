# Design

Built as described and tested on an emulator. Gesture values, latency and Vietnamese keyboards still need a real phone.

## Structure

```
UI (touchpad, keyboard, connect)
   │ gestures and text
   ▼
Input controllers ──> RemoteClient ──> WebSocket
                                   └─> UDP (motion only)
```

- **RemoteClient**: owns the connection, session, reconnects and UDP totals. Exposes methods such as `moveBy`, `click` and `sendText`, plus a connection state. Plain Dart, so it can be tested without a UI.
- **Gesture recogniser**: turns raw touches into calls on RemoteClient. Also plain Dart.
- **Live typing**: compares the input field with what was already sent.

## Touchpad

Use a raw `Listener`, not `GestureDetector`. The latter waits for a movement threshold before it reports a drag, which makes the pointer feel late to start and loses small movements.

Values from the web client, to tune on a real phone:

| Rule | Value |
| --- | --- |
| Tap: longest duration | 220 ms |
| Tap: largest movement per finger | 8 px |
| Tap then drag: longest gap | 250 ms |
| Scroll distance per wheel notch | 40 px |
| Pointer speed | 0.5x to 4x, default 1.6x |

The web client's behaviour, as a reference:

- One finger moves the pointer. A second finger switches to scrolling until **all** fingers lift, so the pointer does not jump at the end of a scroll.
- A tap sends its click at once, without waiting to see if a drag follows.
- Content follows the fingers when scrolling. A setting could reverse this.
- A cancelled touch releases a drag and never clicks.

System gestures (Android back, iOS home) can steal touches near screen edges, so leave a margin or use a full-screen mode.

## Keyboard

**Live typing** cannot rely on key events: phone keyboards mostly do not send them, and they rewrite earlier text through autocorrect, suggestions and composed accents (Vietnamese "viet" becomes "việt"). On every change:

1. Find the common prefix of the text already sent and the current text.
2. Send one Backspace per removed character.
3. Send the new characters as `Text`.

Count Unicode code points, not UTF-16 units, or an emoji produces too many Backspaces. Applications differ in how much one Backspace removes from combined emoji, so those may still go wrong.

Backspace in an empty field gives no text change. A common solution is to keep an invisible placeholder character in the field and restore it after each deletion.

Autocorrect is off for live typing: on Enter it rewrote "ls" to "LSU" on the test emulator.

**Modifiers** are one-shot in the web client: tap Ctrl, type "c", and Ctrl clears. Characters are mapped to keys for this, assuming a US layout.

**Batch**: a multi-line field, a Send button and an optional "press Enter after". Clear the field only once the message has been handed to an open connection.

## Foldable phones

- Choose the layout from the space available (`LayoutBuilder` or `MediaQuery.sizeOf`), not from the device type or orientation. This also covers split screen.
- Read the hinge and fold state from `MediaQuery.displayFeaturesOf`. Keep buttons and keys off a hinge or fold.
- Half-folded, like a small laptop: a natural layout is the touchpad on one half and the keyboard on the other.
- Folding or unfolding resizes the running app. Keep RemoteClient and the text controllers above the layout, so the connection and typed text survive.
- A resize can interrupt a touch. Treat it as a gesture cancel: release any held button and never click.

The Android manifest already handles these size changes without restarting the activity. Keep its `configChanges` list.

Code: `ControlArrangement.choose` in `lib/ui/control_layout.dart` picks the layout.

## Connection and app lifecycle

- A UDP datagram is never acknowledged, so the app cannot tell that UDP is blocked. The settings text describes the symptom: clicks work but the pointer does not move.
- Reconnect with increasing delays (the web client uses 0.5 to 5 seconds). Every reconnect is a new session.
- When the app goes to the background, send `ReleaseAll`; on return, check the connection. The OS may suspend the app, and the server disconnects it after 10 seconds.
- Consider keeping the screen on while connected.

## Platform setup to remember

- **Android**: the release manifest needs the `INTERNET` permission, which the Flutter template leaves out. Already added.
- **iOS**: needs a local network usage description, and the user must accept the prompt. Building needs a Mac.
- **Both**: camera permission for QR scanning.
- Check that unencrypted `ws://` works in release builds on each platform.

## Testing

- Unit tests: gesture recogniser, live typing, UDP totals, URL parsing
- Integration: start the server with `--dry-run --bind 127.0.0.1` and check the events it prints
- Widget tests: cover-screen, unfolded and half-folded sizes, and resizing while connected or dragging
- Real phone: latency, gestures and phone keyboards, including Vietnamese input. Emulators cannot show these well.
