import 'package:flutter/material.dart';

/// Màn hình demo lỗi Layout (Overflow) để thực hành Debug với Flutter DevTools.
///
/// === HƯỚNG DẪN MỞ FLUTTER DEVTOOLS VÀ FIX LỖI BẰNG LAYOUT EXPLORER ===
///
/// 1. CHẠY APP Ở CHẾ ĐỘ DEBUG
///    - Trong terminal: flutter run (hoặc nhấn F5 / Run trong IDE).
///    - Đảm bảo chạy trên device/emulator hoặc Chrome (không chạy release mode).
///
/// 2. MỞ FLUTTER DEVTOOLS
///    - Cách 1: Khi app chạy, terminal sẽ in dòng "The Flutter DevTools debugger and profiler..."
///      → Nhấn vào link (Ctrl+Click) để mở DevTools trong trình duyệt.
///    - Cách 2: Trong VS Code/Cursor: Command Palette (Ctrl+Shift+P) → "Flutter: Open DevTools".
///    - Cách 3: Chạy lệnh: flutter pub global run devtools
///      rồi mở link hiện ra và paste URI từ terminal khi chạy flutter run.
///
/// 3. PHÁT HIỆN LỖI OVERFLOW
///    - Trên app: bạn sẽ thấy thanh màu vàng/đen với chữ "Right Overflowed by ... px"
///      (hoặc tương tự) ở góc màn hình — đó là lỗi overflow.
///    - Trong DevTools: chọn tab "Debugger" hoặc "Inspector". Bật "Select Widget Mode"
///      (icon con trỏ) rồi click vào widget bị lỗi trên app để xem stack và widget tree.
///    - Tab "Layout" / "Flutter Inspector" giúp xem cấu trúc layout và kích thước.
///
/// 4. DÙNG LAYOUT EXPLORER ĐỂ FIX
///    - Trong DevTools, mở tab "Flutter Inspector" (hoặc "Layout" tùy phiên bản).
///    - Chọn "Layout Explorer" / "Show Layout Explorer" để xem sơ đồ layout.
///    - Tìm Row chứa Text dài: Layout Explorer sẽ cho thấy Row có constraint
///      hữu hạn (ví dụ max width) nhưng con (Text) lại có size vô hạn → overflow.
///    - Cách fix: Bọc Text trong Expanded (hoặc Flexible) để Text chỉ chiếm
///      phần không gian còn lại của Row và tự wrap/ellipsis. Ví dụ:
///        Row(
///          children: [
///            Expanded(
///              child: Text('...', overflow: TextOverflow.ellipsis),
///            ),
///          ],
///        )
///    - Sau khi sửa code, hot reload (r) để kiểm tra.
///
/// 5. XÁC NHẬN ĐÃ FIX
///    - Thanh báo overflow biến mất; Layout Explorer không còn báo lỗi cho Row đó.
///
/// MỞ MÀN HÌNH NÀY: Trong main.dart đổi home thành DebugDemoScreen() (và import
/// file này), hoặc thêm nút/route điều hướng tới DebugDemoScreen().
class DebugDemoScreen extends StatelessWidget {
  const DebugDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Debug Demo - Overflow'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Đoạn Text dưới đây cố ý gây lỗi Overflow (Row không dùng Expanded):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            // CỐ TÌNH GÂY LỖI: Text rất dài trong Row mà không bọc bằng Expanded/Flexible
            // → Row có width giới hạn nhưng con (Text) muốn chiếm vô hạn → overflow.
            Row(
              children: [
                Text(
                  'Đây là một đoạn Text cực kỳ dài được đặt trong Row mà không sử dụng Expanded hay Flexible, nên sẽ gây ra lỗi Right Overflowed by rất nhiều pixel khi màn hình không đủ rộng. Hãy mở DevTools và dùng Layout Explorer để tìm và sửa lỗi này.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
