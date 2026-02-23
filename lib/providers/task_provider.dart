import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

/// Provider quản lý danh sách task, dùng [ChangeNotifier] để thông báo thay đổi.
class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];
  List<Task> get tasks => List.unmodifiable(_tasks);

  /// Thêm task mới. Không thêm nếu [title] trống hoặc chỉ có khoảng trắng.
  void addTask(String title) {
    if (title.trim().isEmpty) return;
    _tasks.add(Task(title: title.trim()));
    notifyListeners();
  }

  /// Đảo trạng thái hoàn thành của task tại [index].
  /// Ném [RangeError] nếu index không hợp lệ.
  void toggleTask(int index) {
    if (index < 0 || index >= _tasks.length) {
      throw RangeError.index(index, _tasks, 'index');
    }
    _tasks[index].toggleComplete();
    notifyListeners();
  }

  /// Xóa task tại [index].
  /// Ném [RangeError] nếu index không hợp lệ.
  void removeTask(int index) {
    if (index < 0 || index >= _tasks.length) {
      throw RangeError.index(index, _tasks, 'index');
    }
    _tasks.removeAt(index);
    notifyListeners();
  }
}
