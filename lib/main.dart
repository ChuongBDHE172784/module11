import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/task_provider.dart';
import 'screens/task_screen.dart';

// =============================================================================
// CẤU TRÚC FLUTTER TESTING PYRAMID (để trình bày cho giáo viên)
// =============================================================================
//
// 1. UNIT TEST (đáy tháp - nhiều nhất, chạy nhanh)
//    - Thư mục: test/unit_test.dart
//    - Mục đích: Kiểm tra logic từng phần (TaskProvider: addTask, toggleTask, removeTask).
//    - Chạy: flutter test test/unit_test.dart  hoặc  flutter test
//
// 2. WIDGET TEST (giữa tháp)
//    - Thư mục: test/widget_test.dart
//    - Mục đích: Kiểm tra tương tác UI (render TaskScreen, nhập text, nhấn Add, kiểm tra text).
//    - Chạy: flutter test test/widget_test.dart  hoặc  flutter test
//
// 3. INTEGRATION TEST / E2E (đỉnh tháp - ít nhất, chạy chậm, trên thiết bị)
//    - Thư mục: integration_test/app_test.dart
//    - Mục đích: Kiểm tra luồng hoàn chỉnh trên app thật (nhập task -> Add -> hoàn thành -> vuốt xóa).
//    - Chạy:
//      • flutter test integration_test/app_test.dart -d <device>
//      • hoặc: flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_test.dart
//
// =============================================================================

void main() {
  runApp(const TodoApp());
}

/// Ứng dụng Todo: MultiProvider + theme Light/Dark, màn hình chính là TaskScreen.
class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()),
      ],
      child: MaterialApp(
        title: 'Todo - Module 11',
        debugShowCheckedModeBanner: false,
        theme: _buildLightTheme(),
        darkTheme: _buildDarkTheme(),
        themeMode: ThemeMode.system,
        home: const TaskScreen(),
      ),
    );
  }

  static ThemeData _buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.light),
      appBarTheme: const AppBarTheme(centerTitle: true),
    );
  }

  static ThemeData _buildDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark),
      appBarTheme: const AppBarTheme(centerTitle: true),
    );
  }
}
