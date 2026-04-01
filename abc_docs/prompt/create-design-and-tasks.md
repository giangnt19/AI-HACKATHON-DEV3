📄 Expense & Reimbursement Management System
1. Overview
1.1 Background

Trong quy trình hiện tại, nhân viên khi phát sinh chi phí (công tác, mua vật tư, tiếp khách,...) phải gửi hóa đơn qua email và chờ bộ phận kế toán xử lý thủ công.

Quy trình này tồn tại các vấn đề:

Tốn thời gian xử lý và phê duyệt
Dễ thất lạc chứng từ
Khó theo dõi trạng thái hoàn ứng
Thiếu tính minh bạch và báo cáo tổng hợp
1.2 Objective

Xây dựng hệ thống quản lý chi phí và hoàn ứng giúp:

Số hóa quy trình gửi và duyệt chi phí
Tăng tốc độ xử lý và giảm sai sót
Cung cấp khả năng theo dõi trạng thái real-time
Hỗ trợ báo cáo và phân tích chi phí
2. Scope
2.1 In Scope
Quản lý yêu cầu hoàn ứng
Workflow phê duyệt nhiều cấp
Upload và quản lý hóa đơn
Báo cáo chi phí
2.2 Out of Scope
Tích hợp hệ thống thanh toán/banking
Kết nối hệ thống kế toán bên ngoài
3. User Roles
Role	Description
Employee	Tạo và theo dõi yêu cầu hoàn ứng
Manager	Duyệt hoặc từ chối yêu cầu
Accountant	Xác nhận thanh toán
Admin	Quản lý hệ thống và phân quyền
4. Functional Requirements
4.1 Expense Request Management
Nhân viên có thể:
Tạo yêu cầu hoàn ứng mới
Nhập thông tin:
Loại chi phí
Số tiền
Ngày chi
Mô tả
Đính kèm hóa đơn (ảnh/PDF)
Lưu nháp hoặc gửi duyệt
4.2 Approval Workflow
Workflow trạng thái:
Draft → Submitted → Approved → Paid
                      ↘ Rejected
Manager có thể:
Xem danh sách yêu cầu chờ duyệt
Approve / Reject
Thêm comment
4.3 Payment Confirmation
Accountant:
Xem các yêu cầu đã được duyệt
Xác nhận thanh toán (Paid)
4.4 Tracking & History
Người dùng có thể:
Xem trạng thái hiện tại
Xem lịch sử các yêu cầu đã tạo
Xem chi tiết từng yêu cầu
4.5 Reporting
Hệ thống cung cấp báo cáo:
Theo phòng ban
Theo tháng
Theo loại chi phí
5. Non-Functional Requirements
5.1 Authentication & Authorization
Hệ thống hỗ trợ phân quyền theo role:
Employee / Manager / Accountant / Admin
5.2 File Upload
Hỗ trợ định dạng:
JPG, PNG, PDF
Kích thước tối đa:
10MB / file
5.3 Performance
Thời gian phản hồi API < 2s (trung bình)
Hỗ trợ đồng thời nhiều user
5.4 Security
Xác thực người dùng (JWT / Session)
Phân quyền truy cập dữ liệu theo role
6. Technical Suggestions
6.1 Backend
Java (Spring Boot)
RESTful API
6.2 Frontend
ReactJS (TypeScript)
6.3 Database
MySQL hoặc PostgreSQL
6.4 File Storage
Local storage hoặc MinIO
7. Estimated Effort (Manual Implementation)
Task	Estimated Effort
Backend API (CRUD, workflow, report)	4 days
Frontend (form, list, approval, chart)	3.5 days
8. Total Effort
Single developer: ~7.5 days
Team (4 members): ~2–3 days
9. Future Enhancements (Optional - AI)
OCR tự động đọc hóa đơn
Phân loại chi phí bằng AI
Phát hiện gian lận (fraud detection)
Chat query báo cáo

Thông tin đầu vào:
- **@requirements.md **: Chứa các yêu cầu chi tiết về chức năng.
- **@steering/ **: Chứa các file mô tả về tổng quan cấu trúc hệ thống, mô tả chi tiết giải pháp kỹ thuật và định hướng sản phẩm.

Công việc cần thực hiện:
1. Dựa trên @requirements.md  và @steering/, tạo thêm **2 files** trong folder @employees-management/:
- **design.md**:
  - Mô tả chi tiết về các thay đổi sẽ áp dụng vào source code frontend.
  - Cần dựa vào thông tin trong để đảm bảo thiết kế phù hợp với cấu trúc hệ thống, giải pháp kỹ thuật, định hướng sản phẩm.
  - Phân tích cấu trúc components, state management, routing, UI flow.
  - Bắt buộc phải có **diagram mermaid** để visualize các flow UI/UX chính (user journey, navigation flow, data flow giữa các component).
- **tasks.md**:
  - Liệt kê các tasks cụ thể sẽ triển khai, dựa trên @requirements.md  và design.md.
  - Các tasks cần phản ánh rõ: màn hình, component, API integration, validation.
  - Cần phải format các task theo định dạng sau. Ví dụ:
    ### Task 1.1: Cập nhật Schema Prisma

2. Tất cả các file viết theo định dạng **Markdown (.md)**.
3. Sau khi tạo xong các file (design.md, tasks.md), **chờ tôi confirm** rồi mới bắt đầu implement code
