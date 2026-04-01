# UC-ER-06: Xuyên suốt — Xác thực, phân quyền, upload, hiệu năng, bảo mật & Admin

**Traceability:** §5 Non-Functional Requirements; §6 Technical Suggestions; bảng role Admin (§3)  
**Phạm vi:** Áp dụng cho toàn bộ UC-ER-01 … UC-ER-05

## Mục tiêu

Đảm bảo hệ thống có xác thực, phân quyền theo role, giới hạn upload chứng từ, hiệu năng và bảo mật đúng yêu cầu gốc; đồng thời định nghĩa tối thiểu vai trò **Admin** (quản lý hệ thống và phân quyền) để không bỏ trống trách nhiệm triển khai.

---

## 5.1 Authentication & Authorization (NFR)

### Mục tiêu

Hệ thống hỗ trợ phân quyền theo role: **Employee / Manager / Accountant / Admin**.

### Quy tắc & tiêu chí chấp nhận

- [ ] Mỗi user có một hoặc nhiều role; API và route UI kiểm tra role trước khi thực hiện hành động nhạy cảm.  
- [ ] Employee: tạo/theo dõi yêu cầu của mình (UC-ER-01, UC-ER-04).  
- [ ] Manager: duyệt trong phạm vi được định nghĩa (UC-ER-02).  
- [ ] Accountant: xác nhận Paid (UC-ER-03).  
- [ ] Admin: quản trị hệ thống và phân quyền (mục Admin bên dưới).  

### Gợi ý kiểm thử

- Ma trận role × endpoint chính (CRUD request, approve, pay, report).  
- Truy cập API không kèm token / token hết hạn → 401.

---

## 5.2 File Upload (NFR)

### Mục tiêu

Đính kèm hóa đơn với định dạng và dung lượng được kiểm soát.

### Quy tắc nghiệp vụ & dữ liệu

- **Định dạng:** JPG, PNG, PDF.  
- **Kích thước tối đa:** 10MB / file.  

### Tiêu chí chấp nhận

- [ ] Từ chối file sai định dạng với thông báo rõ.  
- [ ] Từ chối file vượt 10MB.  
- [ ] File hợp lệ được lưu trữ và liên kết với yêu cầu (UC-ER-01).  

### Gợi ý kiểm thử

- MIME/extension spoofing (nếu BE validate content-type/magic bytes).  
- File đúng 10MB vs 10MB+1 byte.

---

## 5.3 Performance (NFR)

### Mục tiêu

- Thời gian phản hồi API **< 2 giây** (trung bình).  
- Hỗ trợ **đồng thời nhiều user** (không có số cụ thể trong tài liệu gốc — hackathon có thể kiểm tra nhẹ bằng load đơn giản).

### Tiêu chí chấp nhận

- [ ] Các API đọc danh sách/báo cáo phản hồi trong ngưỡng chấp nhận được trên tập dữ liệu demo.  
- [ ] Không block toàn hệ thống khi một user upload file lớn (xử lý async nếu cần).  

### Gợi ý kiểm thử

- Đo latency trung bình vài endpoint chính.  
- Hai user thao tác song song (tạo yêu cầu + duyệt).

---

## 5.4 Security (NFR)

### Mục tiêu

- Xác thực người dùng (**JWT** hoặc **Session** — team chọn một và thống nhất).  
- Phân quyền truy cập **dữ liệu** theo role (không chỉ ẩn nút UI).

### Tiêu chí chấp nhận

- [ ] Không đọc/sửa được yêu cầu của user khác nếu không thuộc phạm vi role.  
- [ ] URL trực tiếp tới resource (file, API id) vẫn bị chặn khi không đủ quyền.  

### Gợi ý kiểm thử

- Thử truy cập API với ID đoán được (IDOR).  
- Token giả / sửa payload JWT (nếu dùng JWT).

---

## 6. Gợi ý kỹ thuật triển khai (từ tài liệu gốc)

| Lớp | Gợi ý |
|-----|--------|
| Backend | Java **Spring Boot**, RESTful API |
| Frontend | **React** + **TypeScript** |
| Database | **MySQL** hoặc **PostgreSQL** |
| File storage | **Local storage** hoặc **MinIO** |

Tham chiếu thêm cho FE trong repo: [abc_docs/steering/tech.md](../../steering/tech.md) (React 19, Vite, TypeScript, v.v.). Nếu backend thực tế khác Spring Boot, ghi rõ trong decision log của team để specs vẫn đúng về **hành vi**, không ràng buộc sai công nghệ.

---

## Admin: quản lý hệ thống và phân quyền (stub)

Tài liệu gốc chỉ nêu vai trò, không mô tả chi tiết màn hình. Dưới đây là **use case tối thiểu** để member có input coding/test; chi tiết UI/API bổ sung khi có quyết định sản phẩm.

**Mã:** UC-ER-06-ADMIN (phần mở rộng của UC-ER-06)

### Mục tiêu

Admin cấu hình người dùng/role (hoặc gán role) và các tham số hệ thống cần thiết để các luồng nghiệp vụ chạy được.

### Tiền điều kiện

- User có role **Admin**.

### Luồng chính (gợi ý)

1. Admin đăng nhập.  
2. Admin mở màn hình quản trị (user list / role assignment).  
3. Admin gán hoặc thay đổi role cho user (Employee / Manager / Accountant / Admin).  
4. Hệ thống lưu và áp dụng ngay hoặc sau khi đăng nhập lại (team chọn).

### Tiêu chí chấp nhận (tối thiểu)

- [ ] Chỉ Admin truy cập được chức năng quản trị phân quyền.  
- [ ] Thay đổi role phản ánh đúng trên các API (ví dụ user mới làm Manager thì gọi được approve).  

### Ghi chú

- Có thể đơn giản hóa hackathon: seed user + role trong DB, Admin UI optional.  

---

## Tổng hợp checklist NFR nhanh

- [ ] RBAC đủ 4 role, enforce ở API.  
- [ ] Upload JPG/PNG/PDF, max 10MB/file.  
- [ ] Auth JWT hoặc Session.  
- [ ] API latency mục tiêu < 2s trung bình.  
- [ ] Admin stub hoặc seed role được tài liệu hóa cho team.
