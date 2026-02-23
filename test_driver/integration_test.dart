import 'package:integration_test/integration_test_driver.dart';

/// Driver cho Integration Test khi chạy lệnh:
/// flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_test.dart
/// Ứng dụng sẽ được khởi chạy trên thiết bị, sau đó file integration_test/app_test.dart sẽ chạy và tương tác với app.
Future<void> main() => integrationDriver();
