// =============================================================================
// INTEGRATION TEST (E2E) — Flutter Testing Pyramid: đỉnh tháp (ít test, chạy chậm, trên thiết bị)
// Chạy:
//   flutter test integration_test/app_test.dart -d windows
//   flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_test.dart
// =============================================================================
//
// Giải thích các hàm thường dùng (giống Widget Test, bổ sung):
//
// • expect(actual, matcher): So sánh kết quả thực tế với kỳ vọng (xem unit_test.dart).
// • find.byType(TextField) / find.text('...') / find.byIcon(...): Tìm widget (xem widget_test.dart).
// • tester.pump(): Chạy thêm một frame.
// • tester.pumpAndSettle(): Chờ mọi animation xong rồi mới kiểm tra — rất quan trọng trong E2E
//   vì sau tap/drag giao diện có thể đang chạy animation, nếu không chờ sẽ assert sai.
// • tester.drag(finder, Offset(dx, dy)): Mô phỏng vuốt (kéo) trên widget theo vector (dx, dy).
//   Ví dụ Offset(-600, 0) = kéo sang trái 600px để kích hoạt Dismissible.
//

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:module11/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('E2E: Luồng Todo đầy đủ', () {
    testWidgets('Mở app -> Nhập task -> Add -> Xác nhận -> Hoàn thành -> Vuốt xóa',
        (WidgetTester tester) async {
      // 1. Mở app thật (main.dart: MultiProvider + TaskScreen) — dùng khi chạy flutter drive
      app.main();
      await tester.pumpAndSettle();

      // 2. Nhập task 'Làm slide nhóm 5'
      await tester.enterText(
        find.byType(TextField),
        'Làm slide nhóm 5',
      );

      // 3. Nhấn Add
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      // 4. Xác nhận task xuất hiện trên màn hình
      expect(find.text('Làm slide nhóm 5'), findsOneWidget);

      // 5. Nhấn vào task để hoàn thành (tap checkbox)
      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();

      // 6. Vuốt để xóa task (swipe trái trên item, đủ dài để Dismissible kích hoạt)
      final tile = find.text('Làm slide nhóm 5');
      await tester.drag(tile, const Offset(-600, 0));
      await tester.pumpAndSettle();

      // Task đã bị xóa, danh sách trống
      expect(find.text('Làm slide nhóm 5'), findsNothing);
      expect(find.text('Chưa có task nào'), findsOneWidget);
    });
  });
}
