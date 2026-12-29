// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'MK Dictator';

  @override
  String get connectTitle => 'Kết nối với máy tính';

  @override
  String get connectHelp =>
      'Chạy máy chủ mk-dictator trên máy tính, rồi quét mã QR hiện ra. Chỉ dùng trong mạng bạn tin cậy: kết nối không được mã hóa.';

  @override
  String get scanQr => 'Quét mã QR';

  @override
  String get scanHelp => 'Hướng camera vào mã QR do máy chủ hiển thị';

  @override
  String get scanInvalid => 'Đây không phải mã QR của máy chủ';

  @override
  String get scanFailed =>
      'Không dùng được camera. Hãy cấp quyền camera trong cài đặt điện thoại, hoặc nhập địa chỉ.';

  @override
  String get address => 'Địa chỉ';

  @override
  String get addressHint => '192.168.1.5:8765';

  @override
  String get addressInvalid => 'Nhập địa chỉ, ví dụ 192.168.1.5:8765';

  @override
  String get connect => 'Kết nối';

  @override
  String get connecting => 'Đang kết nối…';

  @override
  String get connected => 'Đã kết nối';

  @override
  String latency(int ms) {
    return '$ms ms';
  }

  @override
  String get waiting => 'Mất kết nối, đang thử lại…';

  @override
  String get versionMismatch =>
      'Máy chủ dùng phiên bản giao thức khác. Một số chức năng có thể không hoạt động.';

  @override
  String serverError(String message) {
    return 'Máy chủ: $message';
  }

  @override
  String get changeComputer => 'Đổi máy tính';

  @override
  String get settings => 'Cài đặt';

  @override
  String get touchpad => 'Bàn di chuột';

  @override
  String get keyboard => 'Bàn phím';

  @override
  String get touchpadHint =>
      'Chạm để nhấp chuột · Hai ngón để cuộn\nChạm hai ngón để nhấp chuột phải\nChạm rồi kéo để giữ chuột';

  @override
  String get leftButton => 'Chuột trái';

  @override
  String get middleButton => 'Chuột giữa';

  @override
  String get rightButton => 'Chuột phải';

  @override
  String get liveLabel => 'Gõ trực tiếp';

  @override
  String get liveHelp => 'Mỗi ký tự được gửi ngay khi gõ';

  @override
  String get batchLabel => 'Soạn trước, gửi sau';

  @override
  String get enterAfter => 'Nhấn Enter sau khi gửi';

  @override
  String get send => 'Gửi';

  @override
  String get notSent => 'Chưa kết nối. Văn bản được giữ lại.';

  @override
  String get pointerSpeed => 'Tốc độ con trỏ';

  @override
  String speedValue(String speed) {
    return '$speed×';
  }

  @override
  String get reverseScroll => 'Đảo chiều cuộn';

  @override
  String get reverseScrollHelp => 'Khi tắt: nội dung di chuyển theo ngón tay';

  @override
  String get useUdp => 'Di chuyển con trỏ nhanh (UDP)';

  @override
  String get useUdpHelp =>
      'Hãy tắt nếu nhấp chuột được nhưng con trỏ không di chuyển';

  @override
  String get keyBackspace => 'Xóa lùi';

  @override
  String get keyLeft => 'Trái';

  @override
  String get keyRight => 'Phải';

  @override
  String get keyUp => 'Lên';

  @override
  String get keyDown => 'Xuống';
}
