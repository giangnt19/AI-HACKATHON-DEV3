# Flyway migrations

Schema: **trading_journal** (PostgreSQL).

## Quy ước

- Tên file: `V{n}__mô_tả_ngắn.sql` (V viết hoa, 2 gạch dưới, chỉ số tăng dần).
- Mỗi file chạy 1 lần; không sửa nội dung file đã chạy (thêm migration mới nếu cần đổi schema).

## Chạy migration

- **Tự động:** Khi start ứng dụng Spring Boot, Flyway chạy trước JPA.
- **Cấu hình:** `application.properties`:
  - `spring.flyway.schemas=trading_journal`
  - `spring.flyway.baseline-on-migrate=true` (nếu DB đã có bảng nhưng chưa có Flyway thì vẫn bắt đầu được).

## DB đã có sẵn (tạo bảng bằng Hibernate trước đó)

- Lần đầu bật Flyway: bảng `flyway_schema_history` sẽ được tạo trong schema `trading_journal`.
- V1 dùng `CREATE TABLE IF NOT EXISTS` nên không lỗi nếu bảng đã tồn tại.
- Sau này thêm cột/bảng: tạo file mới `V2__add_xxx.sql`, không sửa V1.

## Production

- Nên đặt `spring.jpa.hibernate.ddl-auto=validate` để Hibernate không tự sửa schema; mọi thay đổi schema qua Flyway.
