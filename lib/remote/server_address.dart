/// Where the server listens.
class ServerAddress {
  const ServerAddress(this.host, this.port);

  static const defaultPort = 8765;

  final String host;
  final int port;

  /// Accepts the URL from the QR code, or a typed `host` or `host:port`.
  static ServerAddress? parse(String input) {
    var text = input.trim();
    text = text.replaceFirst(RegExp('^(http|ws)://', caseSensitive: false), '');
    if (text.isEmpty || text.contains('://') || text.contains(RegExp(r'\s'))) {
      return null;
    }
    // A made-up scheme, because Uri drops an explicit port 80 from http URLs.
    final uri = Uri.tryParse('mk://$text');
    if (uri == null || uri.host.isEmpty || uri.userInfo.isNotEmpty) return null;
    // Uri reports port 0 as no port at all.
    if (RegExp(r':0+(/|$)').hasMatch(text)) return null;
    final port = uri.hasPort ? uri.port : defaultPort;
    if (port < 1 || port > 65535) return null;
    return ServerAddress(uri.host, port);
  }

  @override
  String toString() => host.contains(':') ? '[$host]:$port' : '$host:$port';

  @override
  bool operator ==(Object other) =>
      other is ServerAddress && other.host == host && other.port == port;

  @override
  int get hashCode => Object.hash(host, port);
}
