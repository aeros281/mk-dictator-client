# AGENTS.md

A Flutter app that turns a phone into a touchpad and keyboard for a computer running the mk-dictator server (Rust, Windows and Linux/Wayland).

**Status: first version built.** Tested on a foldable emulator against the server's dry-run mode, not yet on a real phone. Settle new [open questions](docs/OPEN_QUESTIONS.md) with the user before building on them.

```sh
flutter analyze
flutter test       # also runs ../mk-dictator in dry-run mode if it is built
flutter gen-l10n   # after editing lib/l10n/*.arb (keep English and Vietnamese in step)
```

To regenerate `lib/gen` after a schema change (needs `protoc`):

```sh
dart pub global activate protoc_plugin 25.1.0
protoc --dart_out=lib/gen -I proto proto/mkdictator/v1/input.proto
```

To update the macro icons, see `tool/build_icons.dart`.

An emulator reaches a server on the same PC at `10.0.2.2`.

## Server repository

The server is in `../mk-dictator`. It is the source of truth for the protocol; if these docs disagree with it, the server wins.

- `../mk-dictator/proto/mkdictator/v1/input.proto`: the schema
- `../mk-dictator/docs/PROTOCOL.md`: protocol guide with Dart examples (untested)
- `../mk-dictator/web/app.js`: a working client; reference for gestures and live typing

Run it without touching the real mouse and keyboard (prints each event):

```sh
cd ../mk-dictator
cargo run -- --dry-run
```

As of 2026-12-29 the URL and QR code output is on the server branch `feat/lan-url-qr-code`, not yet merged to `master`.

## Rules

- Low latency comes first. Never queue or delay pointer motion behind other work.
- Gestures, sensitivity and scroll direction belong in this app. The server only knows moves, clicks, scrolls, keys and text.
- Never leave a key or button held: release on gesture cancel, backgrounding and disconnect.
- Never log or store typed text. It may contain passwords, and the connection is not encrypted. Only macros, which the user writes to be saved, are stored; never log them.
- Do not edit generated protobuf code or change the schema here. Schema changes start in the server; copy the file to `proto/` and run `dart run tool/check_proto.dart`.
- Support foldable phones: never lock orientation or assume a fixed screen size, and keep the connection and typed text through a fold or unfold.

## Docs

- [Requirements](docs/REQUIREMENTS.md): what the user asked for, and what is only proposed
- [Protocol for this client](docs/PROTOCOL.md): connection, events, pitfalls
- [Proposed design](docs/DESIGN.md): structure, gestures, typing, testing
- [Open questions](docs/OPEN_QUESTIONS.md): decisions still to make

When a question is settled, move the decision into the relevant doc and remove it from the open list.
