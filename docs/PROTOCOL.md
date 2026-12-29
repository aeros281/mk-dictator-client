# Protocol for this client

A summary of what the app must do. The full reference is [the server's PROTOCOL.md](../../mk-dictator/docs/PROTOCOL.md) and [input.proto](../../mk-dictator/proto/mkdictator/v1/input.proto). Protocol version: 1.

## Connecting

1. The QR code holds a plain URL such as `http://192.168.68.76:8765`. Parse it with `Uri.parse` and take `host` and `port`.
2. Open `ws://<host>:<port>/ws`.
3. The first message is `ServerPacket.welcome`:

| Field | Use |
| --- | --- |
| `protocol_version` | Warn if it is not 1 |
| `session_id` | Needed for UDP; new on every connection |
| `udp_port` | 0 means UDP is disabled |
| `platform` | `windows` or `linux`; for example, to label the Win/Super key |

The QR code is an ordinary web link, so a phone camera opens the server's web page instead of this app.

## Sending

One **binary** WebSocket message is one `ClientPacket` with one or more events, run in order. Text frames close the connection.

| Event | Notes |
| --- | --- |
| `PointerMove{dx, dy}` | Relative pixels, +x right, +y down; fractions accumulate |
| `PointerButton{button, action, motion}` | `motion` is only for UDP clients |
| `Scroll{dx, dy, finish}` | Wheel notches, +y down, +x right; `finish` when the scroll ends, after any glide |
| `Key{hid_usage, action}` | Physical key, `(page << 16) \| id` |
| `Text{text}` | Unicode; newline and tab become Enter and Tab |
| `ReleaseAll` | Releases everything this client holds |
| `Ping{nonce}` | Answered by `Pong` with the same nonce; use it to show latency |

Actions are `PRESS`, `RELEASE` and `CLICK` (press then release).

**Key or Text?** `Key` names a physical key, so the computer's layout decides the character. Use it for shortcuts, arrows and hardware keyboards. Use `Text` for characters from a phone keyboard.

**Shortcuts**: send Ctrl `PRESS`, C `CLICK`, Ctrl `RELEASE` in one packet. Do not hold modifiers while sending `Text`.

### Key codes for on-screen keys

Flutter's `PhysicalKeyboardKey.usbHidUsage` uses the same numbers, so constants such as `PhysicalKeyboardKey.escape.usbHidUsage` can be used instead of literals.

| Key | Usage | Key | Usage |
| --- | --- | --- | --- |
| A to Z | `0x70004` to `0x7001D` | Right, Left | `0x7004F`, `0x70050` |
| 1 to 9, 0 | `0x7001E` to `0x70027` | Down, Up | `0x70051`, `0x70052` |
| Enter, Esc | `0x70028`, `0x70029` | Home, End | `0x7004A`, `0x7004D` |
| Backspace, Tab | `0x7002A`, `0x7002B` | Page Up, Page Down | `0x7004B`, `0x7004E` |
| Space, Delete | `0x7002C`, `0x7004C` | F1 to F12 | `0x7003A` to `0x70045` |
| Next, Previous, Play/Pause | `0xC00B5`, `0xC00B6`, `0xC00CD` | Brightness Up, Down | `0xC006F`, `0xC0070` |
| Ctrl, Shift, Alt, Win (left) | `0x700E0` to `0x700E3` | Mute, Volume Up, Volume Down | `0xC00E2`, `0xC00E9`, `0xC00EA` |

## Limits and errors

- Message: 64 KiB. Text: 10,000 characters per event. Split longer text into several packets.
- An invalid event returns `Error` and is skipped. A malformed message returns `Error` and closes the connection.
- The server pings about every 3 seconds and disconnects a client that is silent for 10. `dart:io` WebSockets answer pings automatically.
- On disconnect the server releases everything the client held.

## UDP motion

Optional. It avoids pointer stalls when Wi-Fi drops a packet.

- Send `MotionDatagram{session_id, motion{seq, total_x, total_y}}` to `udp_port`, from the same IP address as the WebSocket.
- Totals are **cumulative** since the session began, not per message, so any later datagram makes up for a lost one.
- `seq` starts at 1 and increases with every datagram. Older or equal values are ignored.
- Put the latest `seq` and totals in `PointerButton.motion`, or a click may land before the motion that led to it.
- When motion stops, resend the totals once or twice with a new `seq`, in case the last datagram was lost.
- Never mix UDP motion and `PointerMove` in one session.
- Reset `seq` and totals on every new connection.

If UDP is blocked the server cannot tell the client. The app needs its own way to detect that or a setting to turn UDP off.

## Dart notes

- Generated names `Key`, `Text` and `Action` clash with Flutter. Import the generated file with a prefix.
- 64-bit fields use `Int64` from the `fixnum` package.
- Flutter **web** sends an `Origin` header, so the server must be started with `--allow-origin <url>`. Native apps are unaffected.
