# Integration Test (E2E)

## Thiết lập

1. **Thêm dependency** trong `pubspec.yaml` (đã có):

```yaml
dev_dependencies:
  integration_test:
    sdk: flutter
```

2. **Chạy** `flutter pub get`.

3. **Thư mục** `integration_test/` đặt ở thư mục gốc project; file test đặt tại `integration_test/app_test.dart`.

## Chạy test

**Cách 1 — Khuyến nghị (flutter test):**

```bash
flutter test integration_test/app_test.dart -d windows
# hoặc -d android, -d chrome, v.v.
```

**Cách 2 — Dùng driver (flutter drive):**

```bash
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_test.dart -d windows
```

- **Chọn device**: chạy `flutter devices` để xem danh sách, sau đó dùng `-d <device_id>`.
- App chạy trong integration test là app thật từ `main.dart` (MultiProvider + TaskScreen).

## Luồng test trong `app_test.dart`

1. Mở app (render `TaskScreen` với `TaskProvider`).
2. Nhập task `'Làm slide nhóm 5'` vào `TextField`.
3. Nhấn nút Add.
4. Dùng `pumpAndSettle()` rồi xác nhận task xuất hiện trên màn hình.
5. Nhấn vào checkbox để đánh dấu hoàn thành.
6. Vuốt trái (drag) trên task để xóa qua `Dismissible`.
7. Xác nhận task đã biến mất và màn hình hiển thị "Chưa có task nào".

Test dùng `pumpAndSettle()` để chờ mọi animation kết thúc trước khi kiểm tra.
