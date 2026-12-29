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
| Scroll distance per wheel notch | 25 px (web client: 40) |
| Scroll acceleration | 1x up to 150 px/s, rising to 2x at 1200 px/s |
| Pointer speed | 0.5x to 4x, default 1.6x |
| Pointer acceleration (setting, off by default) | 1x up to 150 px/s, rising to 2.5x at 1200 px/s, on top of the pointer speed |
| Glide after a flick: time constant | 500 ms |

The web client's behaviour, as a reference:

- One finger moves the pointer. A second finger switches to scrolling until **all** fingers lift, so the pointer does not jump at the end of a scroll.
- A tap sends its click at once, without waiting to see if a drag follows.
- Content follows the fingers when scrolling. A setting could reverse this.
- A cancelled touch releases a drag and never clicks.

Scrolling goes further than the web client (`lib/input/scroll_motion.dart`):

- The movement of all fingers in one frame is sent as one event, without waiting. Separate events per finger made scrolling uneven.
- An axis with less than half the travel of the other is dropped, so sideways jitter sends no horizontal wheel events.
- Movement held back while a touch could still be a tap is added to the first scroll event, and slow scrolls are sensitive enough to reach a whole notch soon: some applications ignore anything less.
- A flick glides to a stop. Windows adds no momentum to wheel input, so the app must. `finish` is sent when the glide ends.
- Touching the pad stops a glide and does not click. Losing the connection, backgrounding and resizing stop it too.
- On Linux, some applications add their own momentum after `finish`. Whether that shows when a glide is caught is untested.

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

**Media, volume and brightness** keys keep the live text and the modifiers, since they type nothing. Play, mute and track keys do not repeat while held. Brightness needs a server from 2026-12-29 or later; an older one answers with an error.

**Batch**: a multi-line field, a Send button and an optional "press Enter after". Clear the field only once the message has been handed to an open connection.

## Macros

- Saved as JSON in the app's preferences (`lib/macros/macro_store.dart`). This is the one place where the app stores text, at the user's request. The editor warns against passwords.
- A step is a key press or a text. A character without modifiers is sent as `Text`, so it does not depend on the computer's layout; with modifiers it is mapped to a key, assuming a US layout.
- The runner waits 150 ms between steps, so that a new tab can open before the text arrives. This is a guess to tune on real computers. Each step releases its own keys, so nothing is held during the wait.
- Losing the connection or leaving the app stops a macro. The rest is never sent later.

**Icons**: `assets/icons/brands.tsv` holds about 3,400 logos from Simple Icons, plus a few it lacks (Amazon, Slack, LinkedIn, Microsoft, Windows) from Bootstrap Icons. They ship with the app, so the picker works offline. `tool/build_icons.dart` rebuilds the file, leaves out restrictive licences and writes `NOTICE.txt`. A macro keeps a copy of its icon's path, so updating the set cannot break it. General icons are Flutter's own.

## Foldable phones

- Tabs on every flat screen, so the touchpad gets the full width. Within a pane, use the space available, not the device type: F1 to F12 take one row when they fit, otherwise two.
- Read the fold state from `MediaQuery.displayFeaturesOf`. When half-folded like a laptop, keep buttons and keys off the fold.
- Half-folded, like a small laptop: the touchpad is on the lower half; the keyboard and macros share the upper half as tabs.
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
