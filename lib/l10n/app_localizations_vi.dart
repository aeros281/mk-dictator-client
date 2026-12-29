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
  String get acceleration => 'Tăng tốc con trỏ';

  @override
  String get accelerationHelp => 'Vuốt nhanh thì con trỏ đi xa hơn';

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

  @override
  String get keyPreviousTrack => 'Bài trước';

  @override
  String get keyPlayPause => 'Phát hoặc tạm dừng';

  @override
  String get keyNextTrack => 'Bài tiếp theo';

  @override
  String get keyMute => 'Tắt tiếng';

  @override
  String get keyVolumeDown => 'Giảm âm lượng';

  @override
  String get keyVolumeUp => 'Tăng âm lượng';

  @override
  String get keyBrightnessDown => 'Giảm độ sáng';

  @override
  String get keyBrightnessUp => 'Tăng độ sáng';

  @override
  String get macros => 'Macro';

  @override
  String get macrosHelp =>
      'Macro gửi nhiều bước chỉ với một lần chạm. Ví dụ: Ctrl + T, rồi “youtube.com”, rồi Enter sẽ mở YouTube trong thẻ trình duyệt mới.';

  @override
  String get newMacro => 'Macro mới';

  @override
  String get editMacro => 'Sửa macro';

  @override
  String editNamed(String name) {
    return 'Sửa $name';
  }

  @override
  String get macroNotSent => 'Macro chưa chạy xong. Hãy kiểm tra kết nối.';

  @override
  String get macroName => 'Tên';

  @override
  String get macroNameMissing => 'Nhập tên';

  @override
  String get macroIcon => 'Chọn biểu tượng';

  @override
  String get macroSteps => 'Các bước';

  @override
  String get macroStepsMissing => 'Thêm ít nhất một bước';

  @override
  String get stepPress => 'Nhấn phím';

  @override
  String get stepText => 'Gõ văn bản';

  @override
  String get stepKey => 'Phím';

  @override
  String get stepOneCharacter => 'Một ký tự';

  @override
  String get stepCharacter => 'Ký tự';

  @override
  String get stepCharacterMissing => 'Nhập một ký tự';

  @override
  String get stepCharacterNoKey =>
      'Không dùng được với Ctrl, Shift, Alt hoặc Win';

  @override
  String get stepTextLabel => 'Văn bản cần gõ';

  @override
  String get stepTextMissing => 'Nhập văn bản';

  @override
  String get stepRemove => 'Xóa bước';

  @override
  String get stepMove => 'Di chuyển bước';

  @override
  String get macroPrivacy =>
      'Macro được lưu trên điện thoại này và không được mã hóa. Đừng đặt mật khẩu trong macro.';

  @override
  String get save => 'Lưu';

  @override
  String get delete => 'Xóa';

  @override
  String get cancel => 'Hủy';

  @override
  String get discard => 'Bỏ';

  @override
  String get macroDeleteQuestion => 'Xóa macro này?';

  @override
  String get macroDiscardQuestion => 'Bỏ các thay đổi?';

  @override
  String get iconSearch => 'Tìm biểu tượng, ví dụ Netflix';

  @override
  String get iconLetter => 'Chữ cái đầu';

  @override
  String get iconGeneral => 'Chung';

  @override
  String get iconBrands => 'Thương hiệu';

  @override
  String get iconNone => 'Không tìm thấy biểu tượng';

  @override
  String get iconCredits =>
      'Biểu tượng thương hiệu từ Simple Icons và Bootstrap Icons. Logo là nhãn hiệu của chủ sở hữu tương ứng.';
}
