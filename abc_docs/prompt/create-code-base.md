Tạo một project bao gồm **Frontend** với yêu cầu sau:

### Frontend:
- Framework: React với Typescript
- UI Library: shadcn/ui và Tailwind
- State management: React Query
- Routing: React Router
- Tích hợp sẵn chức năng login/logout/register
- Login bằng email và password
- Sau khi login thành công, hiển thị dashboard với thông tin user
- Tạo sẵn một layout mặc định dạng **trang admin** gồm sidebar, header, content
- Tone màu chủ đạo của layout:
  - Màu nền chính: trắng `#ffffff`
  - Màu nhấn (sidebar, button, link,...): xanh `#0014a8`
- Folder structure rõ ràng: components, pages, hooks, lib, services

### Yêu cầu chung:
- Viết code Typescript chặt chẽ (strict mode)
- Tuân thủ clean code, dễ mở rộng
- Sử dụng vite để cấu hình build & run code cho frontend
- Có file `.env.example` cho cấu hình (JWT_SECRET, API_URL....)
- Viết script `dev`, `build`, `start` trong package.json
- Thêm README hướng dẫn chạy project
- Code đầy đủ, có thể chạy trực tiếp

### Output:
+ Sinh ra toàn bộ source code hoàn chỉnh cho frontend vào folder /frontend
+ Sinh ra toàn bộ source code hoàn chỉnh cho backend vào folder /backend