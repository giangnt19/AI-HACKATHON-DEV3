# Backend – Trading Journal API

REST API cho ứng dụng Trading Journal: xác thực (JWT, Google OAuth), CRUD trades, import CSV/Excel, analytics, journal, bot trade (MT5), daily review, feedback.

---

## Mục lục

- [Tổng quan logic](#tổng-quan-logic)
- [Cách chạy Backend](#cách-chạy-backend)
- [Docker Compose – Database](#docker-compose--database)
- [Cấu hình & Biến môi trường](#cấu-hình--biến-môi-trường)

---

## Tổng quan logic

- **Stack:** Spring Boot 3.2, Java 17, Spring Security, Spring Data JPA, PostgreSQL, Flyway.
- **Múi giờ:** `Asia/Ho_Chi_Minh` (set trong `TradingJournalApplication` và DB).
- **Schema DB:** `trading_journal` (Flyway migrations trong `src/main/resources/db/migration/`).

### Luồng chính

| Thành phần | Mô tả |
|------------|--------|
| **Auth** | Đăng ký/đăng nhập email + Google OAuth (id_token → JWT). JWT hết hạn 7 ngày. |
| **Trades** | CRUD giao dịch theo user; filter theo account, date range; hỗ trợ tags, notes. |
| **Journal** | Journal entries (notes) gắn với trade hoặc độc lập; CRUD theo user. |
| **Analytics** | Thống kê theo user: P&amp;L, win rate, drawdown, theo symbol/account/period. |
| **Import** | Upload CSV/Excel → parse → map cột → validate → lưu trades (async). WebSocket thông báo tiến trình. |
| **Bot Trade** | CRUD cấu hình bot; start/stop gọi Python (MT5 agent) qua `app.bot-trade.api-url`. **Đồng bộ journal:** `POST /trades/sync/mt5-agent` → `GET /journal-closed-positions`. **Đồng bộ bots_history (P/L theo ticket):** `POST /bots/history/sync-from-agent` → Python `POST /history-batch-resolve-closed`; job mỗi giờ (`app.bot-trade.history-sync-*`). |
| **Daily Review** | CRUD daily review (câu hỏi/trả lời) theo user và ngày. |
| **Feedback** | Gửi feedback (conversation + messages) để hỗ trợ sản phẩm. |
| **Account / Settings** | Thông tin user, currency, cài đặt (bao gồm URL agent bot nếu dùng bot-trade). |

### Bảo mật & hạ tầng

- **Rate limit:** Bucket4j cho login, register, trades, import (tránh lạm dụng).
- **CORS:** Cấu theo profile (dev: `http://localhost:3000`, prod qua env).
- **Lỗi:** Không expose stacktrace/message ra response (bật trong `application.properties`).
- **Health:** Actuator health tại `/health` (chi tiết khi authorized).

### API base

- Base URL: `http://localhost:8080/api/v1` (dev).
- Swagger UI: `http://localhost:8080/swagger-ui.html` (nếu có cấu hình static).
- OpenAPI JSON: `/v3/api-docs`.

---

## Cách chạy Backend

### Yêu cầu

- **Java 17+**
- **Maven 3.6+**
- **PostgreSQL** đang chạy (local Docker hoặc remote), có DB `trading_journal` và user (xem [Docker Compose – Database](#docker-compose--database)).

### Bước 1: Chạy database (PostgreSQL)

Dùng Docker Compose (khuyến nghị cho dev):

```bash
cd backend
docker compose -f docker-compose-db.yml up -d
```

Xem chi tiết [bên dưới](#docker-compose--database).

### Bước 2: Cấu hình (dev)

Profile mặc định là `dev`. Dev dùng:

- `application-dev.properties`: URL DB `jdbc:postgresql://127.0.0.1:5433/trading_journal?currentSchema=trading_journal`, user `admin`, password `admin123`.
- Nếu dùng đúng `docker-compose-db.yml` thì không cần đổi gì.

Override bằng biến môi trường (tuỳ chọn):

- `SPRING_PROFILES_ACTIVE=dev`
- `SPRING_DATASOURCE_URL`, `SPRING_DATASOURCE_USERNAME`, `SPRING_DATASOURCE_PASSWORD` (nếu DB khác cổng/user).

### Bước 3: Build và chạy

```bash
cd backend
mvn clean install
mvn spring-boot:run
```

- API: **http://localhost:8080**
- Health: http://localhost:8080/health
- API base: http://localhost:8080/api/v1

Chạy với profile khác (ví dụ prod):

```bash
mvn spring-boot:run -Dspring-boot.run.profiles=prod
# hoặc
set SPRING_PROFILES_ACTIVE=prod
mvn spring-boot:run
```

---

## Docker Compose – Database

File **`docker-compose-db.yml`** dùng để chạy PostgreSQL cho môi trường dev (và có thể dùng cho test).

### Nội dung chính

| Mục | Giá trị | Ghi chú |
|-----|---------|--------|
| **Image** | `postgres:15` | Container PostgreSQL 15. |
| **Container name** | `my_postgres` | Tên container cố định. |
| **Restart** | `always` | Tự khởi động lại khi bị dừng. |
| **User / Password / DB** | `admin` / `admin123` / `trading_journal` | Khớp với `application-dev.properties`. |
| **Múi giờ** | `TZ: Asia/Ho_Chi_Minh` | Đồng bộ với backend. |
| **Port** | `5433:5432` | Host 5433 → container 5432 (tránh đụng PostgreSQL cài sẵn trên máy). |
| **Volume** | `pgdata:/var/lib/postgresql/data` | Dữ liệu được persist, không mất khi xoá container. |

Schema `trading_journal` do **Flyway** tạo và migrate khi backend khởi động (cấu hình `spring.flyway.schemas=trading_journal`).

### Cách chạy

**Khởi động (chạy nền):**

```bash
cd backend
docker compose -f docker-compose-db.yml up -d
```

**Xem log:**

```bash
docker compose -f docker-compose-db.yml logs -f
```

**Dừng:**

```bash
docker compose -f docker-compose-db.yml down
```

**Dừng và xoá luôn volume (xóa hết dữ liệu DB):**

```bash
docker compose -f docker-compose-db.yml down -v
```

Sau khi `up -d`, chạy backend bằng `mvn spring-boot:run` như [trên](#cách-chạy-backend); backend sẽ kết nối tới `127.0.0.1:5433` và Flyway sẽ chạy migration trong schema `trading_journal`.

---

## Cấu hình & Biến môi trường

| Biến | Ý nghĩa | Mặc định (dev) |
|------|----------|-----------------|
| `SPRING_PROFILES_ACTIVE` | Profile: `dev` \| `prod` | `dev` |
| `SPRING_DATASOURCE_URL` | URL JDBC PostgreSQL | `jdbc:postgresql://127.0.0.1:5433/trading_journal?currentSchema=trading_journal` |
| `SPRING_DATASOURCE_USERNAME` | User DB | `admin` |
| `SPRING_DATASOURCE_PASSWORD` | Mật khẩu DB | `admin123` |
| `JWT_SECRET` | Secret ký JWT | Giá trị mặc định dev (prod **bắt buộc** set env). |
| `CORS_ORIGINS` | CORS allowed origins | `http://localhost:3000` |
| `BOT_TRADE_API_URL` | URL Python bot-trade (start/stop, **và** sync journal `GET /journal-closed-positions`) | `http://localhost:8765` |
| `BOT_TRADE_AGENT_SECRET` | Secret gọi bot (nếu bot yêu cầu) | (trống) |
| `BOT_HISTORY_SYNC_ENABLED` | Bật job đồng bộ `bots_history` từ MT5 mỗi giờ | `true` |
| `BOT_HISTORY_SYNC_INTERVAL_MS` | Chu kỳ job (ms), mặc định 1 giờ | `3600000` |
| `BOT_HISTORY_SYNC_BATCH_SIZE` | Số ticket tối đa mỗi lần sync (manual + job) | `150` |

Thêm chi tiết: xem `application.properties`, `application-dev.properties`, `application-prod.properties` và [README gốc](../README.md) ở thư mục project.
