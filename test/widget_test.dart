// =============================================================================
// WIDGET TEST — Flutter Testing Pyramid: tầng giữa (kiểm tra tương tác UI)
// Chạy: flutter test test/widget_test.dart  hoặc  flutter test
// =============================================================================
//
// Giải thích các hàm thường dùng:
//
// • find.byType(TextField):
//   Tìm widget trong cây widget theo kiểu (type). Ở đây tìm ô nhập (TextField).
//
// • find.byIcon(Icons.add):
//   Tìm widget theo icon (ví dụ nút Add có icon Icons.add).
//
// • find.text('Học Flutter'):
//   Tìm widget Text có nội dung đúng chuỗi 'Học Flutter'.
//
// • tester.pumpWidget(widget):
//   Vẽ (render) widget lên màn hình test. Chỉ vẽ một frame, chưa xử lý animation.
//
// • tester.pump():
//   Cho Flutter chạy thêm một frame (cập nhật giao diện sau khi tap/enterText).
//
// • tester.pumpAndSettle([timeout]):
//   Chạy frame liên tục cho đến khi không còn animation nào (hoặc hết timeout).
//   Dùng khi cần chờ hiệu ứng (ví dụ sau khi nhấn nút) rồi mới kiểm tra.
//
// • expect(find.text('...'), findsOneWidget):
//   Kỳ vọng tìm đúng 1 widget có text đó. findsNothing = không tìm thấy, findsWidgets = tìm thấy ít nhất một.
//

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:module11/providers/task_provider.dart';
import 'package:module11/screens/task_screen.dart';

void main() {
  testWidgets('Thêm task và hiển thị trên màn hình', (WidgetTester tester) async {
    // 1. Render màn hình
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TaskProvider(),
        child: MaterialApp(
          home: const TaskScreen(),
        ),
      ),
    );

    // 2. Tìm TextField và nhập chuỗi 'Học Flutter'
    await tester.enterText(find.byType(TextField), 'Học Flutter');

    // 3. Nhấn nút Add
    await tester.tap(find.byIcon(Icons.add));

    // 4. Cập nhật giao diện và kiểm tra text 'Học Flutter' xuất hiện
    await tester.pump();

    expect(find.text('Học Flutter'), findsOneWidget);
  });
}
