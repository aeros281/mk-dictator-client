import 'dart:io';

/// Checks that the copied schema matches the server's.
///
/// Usage: dart run tool/check_proto.dart [path to the server repository]
void main(List<String> args) {
  const schema = 'proto/mkdictator/v1/input.proto';
  final root = File.fromUri(Platform.script).parent.parent.path;
  final server = args.isEmpty ? '$root/../mk-dictator' : args.first;
  final local = File('$root/$schema');
  final source = File('$server/$schema');

  for (final file in [local, source]) {
    if (!file.existsSync()) {
      stderr.writeln('Not found: ${file.path}');
      exitCode = 2;
      return;
    }
  }

  // Git may check the two repositories out with different line endings.
  String read(File file) => file.readAsStringSync().replaceAll('\r\n', '\n');

  if (read(local) == read(source)) {
    stdout.writeln('Schema matches the server.');
  } else {
    stderr.writeln(
      'Schema differs from the server. Copy ${source.path} to ${local.path}.',
    );
    exitCode = 1;
  }
}
