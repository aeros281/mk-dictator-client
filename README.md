# mk-dictator Flutter client

A phone app that controls a computer's mouse and keyboard through the [mk-dictator server](../mk-dictator/README.md).

Android only for now, in English and Vietnamese, with layouts for foldable phones. Start the server on the computer, then scan its QR code or type its address. The connection is not encrypted, so use it on trusted networks only.

```sh
flutter run
dart run tool/check_proto.dart  # compare the copied schema with ../mk-dictator
```
