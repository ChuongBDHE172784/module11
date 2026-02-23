// =============================================================================
// UNIT TEST — Flutter Testing Pyramid: tầng đáy (nhiều test nhất, chạy nhanh)
// Chạy: flutter test test/unit_test.dart  hoặc  flutter test
// =============================================================================
//
// Giải thích các hàm thường dùng:
//
// • expect(giá_trị_thực_tế, matcher):
//   So sánh kết quả thực tế với kỳ vọng. Nếu không khớp thì test fail.
//   Ví dụ: expect(provider.tasks.length, 1) — kỳ vọng danh sách có đúng 1 phần tử.
//
// • expect(() => hàm_có_thể_ném_lỗi(), throwsRangeError):
//   Kiểm tra rằng khi gọi hàm đó sẽ ném ngoại lệ (ví dụ RangeError).
//
// • group('Tên nhóm', () { ... }):
//   Nhóm nhiều test lại, giúp báo cáo và cấu trúc rõ ràng.
//
// • setUp(() { ... }):
//   Chạy trước mỗi test trong group, dùng để tạo dữ liệu/đối tượng dùng chung (ví dụ provider mới).
//

import 'package:flutter_test/flutter_test.dart';
import 'package:module11/providers/task_provider.dart';

void main() {
  group('TaskProvider', () {
    late TaskProvider provider;

    setUp(() {
      provider = TaskProvider();
    });

    group('addTask', () {
      test('thêm task thành công khi truyền tiêu đề hợp lệ', () {
        provider.addTask('Học Flutter');

        expect(provider.tasks.length, 1);
        expect(provider.tasks[0].title, 'Học Flutter');
        expect(provider.tasks[0].isCompleted, false);
      });

      test('không thêm task khi tiêu đề rỗng', () {
        provider.addTask('');

        expect(provider.tasks.length, 0);
      });

      test('không thêm task khi tiêu đề chỉ có khoảng trắng', () {
        provider.addTask('   ');
        provider.addTask('\t\n');

        expect(provider.tasks.length, 0);
      });

      test('trim khoảng trắng hai đầu khi thêm task', () {
        provider.addTask('  Viết unit test  ');

        expect(provider.tasks.length, 1);
        expect(provider.tasks[0].title, 'Viết unit test');
      });
    });

    group('toggleTask', () {
      test('toggle chuyển isCompleted từ false sang true', () {
        provider.addTask('Task một');
        expect(provider.tasks[0].isCompleted, false);

        provider.toggleTask(0);
        expect(provider.tasks[0].isCompleted, true);
      });

      test('toggle chuyển isCompleted từ true sang false', () {
        provider.addTask('Task hai');
        provider.toggleTask(0);
        expect(provider.tasks[0].isCompleted, true);

        provider.toggleTask(0);
        expect(provider.tasks[0].isCompleted, false);
      });

      test('toggle đúng task khi có nhiều task', () {
        provider.addTask('A');
        provider.addTask('B');
        provider.addTask('C');
        provider.toggleTask(1);

        expect(provider.tasks[0].isCompleted, false);
        expect(provider.tasks[1].isCompleted, true);
        expect(provider.tasks[2].isCompleted, false);
      });

      test('toggle với index không hợp lệ ném RangeError', () {
        provider.addTask('Một task');
        expect(() => provider.toggleTask(1), throwsRangeError);
        expect(() => provider.toggleTask(-1), throwsRangeError);
      });
    });

    group('removeTask', () {
      test('xóa task tại index chỉ định', () {
        provider.addTask('Xóa task này');
        provider.addTask('Giữ task này');
        provider.removeTask(0);

        expect(provider.tasks.length, 1);
        expect(provider.tasks[0].title, 'Giữ task này');
      });

      test('remove với index không hợp lệ ném RangeError', () {
        provider.addTask('Một task');
        expect(() => provider.removeTask(1), throwsRangeError);
      });
    });
  });
}
