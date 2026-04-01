# Frontend (Next.js)

Ứng dụng web Trading Journal — Next.js 16, React 19.

- Chạy local: `npm ci` → `npm run dev` (chi tiết: [README gốc repo](../README.md) mục *Cài đặt & Chạy local*).
- Biến môi trường: [.env.example](.env.example) → copy thành `.env.local`.

---

## OAuth & env (đã review — giảm deploy thử-sai)

| Vấn đề | Cách xử lý trong repo |
|--------|------------------------|
| `NEXT_PUBLIC_APP_URL` bị **embed lúc `next build`** | Route OAuth đọc **`APP_PUBLIC_URL` lúc chạy** (compose gán từ `NEXT_PUBLIC_APP_URL` khi `docker compose up`). Code: [`lib/server-public-url.ts`](lib/server-public-url.ts). |
| `POST /api/v1/auth/google` trả **404 HTML Next** | Production **bắt buộc** `BACKEND_INTERNAL_URL` trỏ Java (vd `http://trading-backend:8080`), **không** fallback `NEXT_PUBLIC_*`. Code: [`lib/server-backend-internal.ts`](lib/server-backend-internal.ts). |
| Stack monorepo `docker compose` thiếu env frontend | [../docker-compose.yml](../docker-compose.yml) đã thêm `BACKEND_INTERNAL_URL` mặc định `http://backend:8080`, `APP_PUBLIC_URL`, `GOOGLE_*`. |

Mẫu file server: [.env.production.example](.env.production.example).

**Trước khi `docker compose up` trên server** (chỉ cần khi tự sửa tay, không dùng `.bat`):

```bash
cd /path/to/frontend
docker compose --env-file .env.production config | grep -E 'APP_PUBLIC_URL|BACKEND_INTERNAL_URL|NEXT_PUBLIC_APP'
```

Giá trị in ra phải đúng domain public và hostname backend nội bộ. Sau khi container chạy: `docker exec trading-frontend printenv | grep -E 'APP_PUBLIC|BACKEND_INTERNAL'`.

---

## Deploy Docker: build local (Windows) → server (Linux)

Luồng chuẩn: **build image trên máy Windows**, **đóng gói tar**, **scp lên server**, **docker load + compose up** (server **không** cần build Node).

### Điều kiện

| Thành phần | Ghi chú |
|------------|--------|
| Máy local | Docker Desktop, `ssh` / `scp` (OpenSSH Client trong Windows Optional Features). |
| File `frontend/.env.local` | **Bắt buộc** — script đọc `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET` từ đây (đã `.gitignore`). |
| Server | Docker + Docker Compose plugin, thư mục chứa [docker-compose.yml](docker-compose.yml) (ví dụ clone repo vào `/opt/trading/TRADING_JOURNAL/frontend`). |
| Mạng Docker | Tên **`tj-proxy-net`** phải tồn tại (script deploy tự `docker network create` nếu chưa có). Backend + Nginx nên cùng mạng này — xem [../deploy/docker-compose.nginx.yml](../deploy/docker-compose.nginx.yml). |

### Bước 1 — Chuẩn bị local

1. `copy .env.example .env.local` (nếu chưa có).
2. Điền `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET` trong `.env.local`.
3. Mở [deploy_frontend_to_server.bat](deploy_frontend_to_server.bat) và chỉnh **CONFIG** (sau block load `.env.local`):
   - `SERVER_USER`, `SERVER_HOST`, `SERVER_SSH_PORT`
   - `REMOTE_TMP_DIR`, `REMOTE_FRONTEND_DIR` — đúng đường dẫn trên server tới thư mục có `docker-compose.yml`
   - `NEXT_PUBLIC_API_URL` — URL công khai API (vd `https://yourdomain.com/api/v1`)
   - `NEXT_PUBLIC_APP_URL` — URL công khai frontend (vd `https://yourdomain.com`)
   - `BACKEND_INTERNAL_URL` — hostname **container Java** trong Docker (vd `http://trading-backend:8080` nếu dùng [../backend/docker-compose.yml](../backend/docker-compose.yml); stack monorepo [../docker-compose.yml](../docker-compose.yml) dùng service `backend` → `http://backend:8080`)

**Lưu ý:** URL `NEXT_PUBLIC_*` dùng cho **trình duyệt**; `BACKEND_INTERNAL_URL` dùng **trong container** khi Route Handler OAuth gọi `POST /api/v1/auth/google` — không trỏ cổng Next (3000).

### Bước 2 — Chạy script

```bat
cd frontend
deploy_frontend_to_server.bat
```

Script sẽ: `docker build` → `docker save` tar → `scp` tar + `.env.production` tạm → SSH: tạo mạng nếu cần → `docker load` → `docker compose --env-file .env.production up -d --no-build --force-recreate`.

### Bước 3 — Trên server (một lần / khi đổi stack)

- Đặt [docker-compose.yml](docker-compose.yml) cùng thư mục với `.env.production` mà script upload (hoặc chỉnh `REMOTE_FRONTEND_DIR` cho khớp).
- `tj-proxy-net` là **external** — backend và nginx phải attach cùng tên mạng.
- Nginx proxy `/` → `trading-frontend:3000`, `/api/` → backend — xem [../deploy/nginx-tradequarkai.docker.conf](../deploy/nginx-tradequarkai.docker.conf).

### Build thất bại: `rpc ... EOF` hoặc Docker treo

Thường do **ổ C: đầy** hoặc **RAM Docker thấp**. Tăng memory Docker Desktop, dọn cache (`npm`, Docker prune), hoặc thử:

```powershell
$env:DOCKER_BUILDKIT=0
docker build -t trading-frontend:latest --build-arg NEXT_PUBLIC_API_URL=... --build-arg NEXT_PUBLIC_APP_URL=... -f Dockerfile .
```

Dockerfile đã set `NODE_OPTIONS=--max-old-space-size=4096` cho bước `npm run build` trong image.

### OAuth Google: vẫn 404 HTML Next

Xem mục [OAuth & env](#oauth--env-đã-review--giảm-deploy-thử-sai). Nhanh: `docker logs trading-frontend` tìm `[Google OAuth] POST …` — URL đó phải là `http://<tên-backend>:8080/...`, không phải domain public hay `:3000`.

### Deploy không dùng .bat (thủ công)

```bash
# Local
docker build -t trading-frontend:latest --build-arg NEXT_PUBLIC_API_URL=https://... --build-arg NEXT_PUBLIC_APP_URL=https://... -f Dockerfile .
docker save -o trading-frontend_latest.tar trading-frontend:latest
scp trading-frontend_latest.tar user@server:/opt/

# Server — .env.production: xem .env.production.example (có APP_PUBLIC_URL nếu cần tách khỏi NEXT_PUBLIC)
docker network create tj-proxy-net 2>/dev/null || true
docker load -i /opt/trading-frontend_latest.tar
cd /path/to/frontend && docker compose --env-file .env.production up -d --no-build --force-recreate
```

---

## Tài liệu liên quan

| Nội dung | File |
|----------|------|
| UI Bot Trade (`/bot-trade`) | [bot-trade/README.md](bot-trade/README.md) |
| Agent Python + MT5 | [../bot-trade/README.md](../bot-trade/README.md) |
| Nginx + TLS | [../deploy/](../deploy/) |
