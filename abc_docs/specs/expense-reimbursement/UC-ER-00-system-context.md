# UC-ER-00: Bối cảnh hệ thống & lifecycle yêu cầu hoàn ứng

**Traceability:** FR tổng quan §1–3; lifecycle trạng thái §4.2  
**Domain:** Expense & Reimbursement Management System

## Mục tiêu

Cung cấp bối cảnh nghiệp vụ, phạm vi, vai trò người dùng và mô hình trạng thái chung để mọi use case khác (UC-ER-01 … UC-ER-06) thống nhất ngôn ngữ và luồng xử lý.

## Bối cảnh & vấn đề hiện tại

Nhân viên phát sinh chi phí (công tác, vật tư, tiếp khách, …) thường gửi hóa đơn qua email; kế toán xử lý thủ công → tốn thời gian, dễ mất chứng từ, khó theo dõi hoàn ứng, thiếu minh bạch và báo cáo tổng hợp.

## Mục tiêu sản phẩm

- Số hóa quy trình gửi và duyệt chi phí  
- Tăng tốc độ xử lý, giảm sai sót  
- Theo dõi trạng thái theo thời gian thực (real-time)  
- Hỗ trợ báo cáo và phân tích chi phí  

## Phạm vi (Scope)

### Trong phạm vi (In scope)

- Quản lý yêu cầu hoàn ứng  
- Workflow phê duyệt nhiều cấp (theo mô tả: Manager duyệt/từ chối; Accountant xác nhận thanh toán)  
- Upload và quản lý hóa đơn  
- Báo cáo chi phí  

### Ngoài phạm vi (Out of scope)

- Tích hợp hệ thống thanh toán / banking  
- Kết nối hệ thống kế toán bên ngoài  

## Tác nhân (User roles)

| Role | Mô tả |
|------|--------|
| Employee | Tạo và theo dõi yêu cầu hoàn ứng |
| Manager | Duyệt hoặc từ chối yêu cầu |
| Accountant | Xác nhận thanh toán |
| Admin | Quản lý hệ thống và phân quyền |

Chi tiết quyền kỹ thuật: xem [UC-ER-06-cross-cutting-nfr.md](UC-ER-06-cross-cutting-nfr.md).

## Lifecycle trạng thái yêu cầu (từ FR 4.2)

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Submitted: Employee gui duyet
  Submitted --> Approved: Manager approve
  Submitted --> Rejected: Manager reject
  Approved --> Paid: Accountant xac nhan
  Rejected --> [*]
  Paid --> [*]
```

**Ghi chú:** Từ `Rejected` tài liệu gốc không mô tả chỉnh sửa gửi lại; team có thể quyết định thêm luồng (ví dụ tạo yêu cầu mới hoặc chỉnh sửa → Draft) và cập nhật spec sau.

## Tiền điều kiện / Hậu điều kiện (cấp hệ thống)

- **Tiền điều kiện:** Người dùng đã được xác thực và gán role phù hợp.  
- **Hậu điều kiện:** Mọi thay đổi trạng thái có thể được ghi nhận để phục vụ tracking & báo cáo (chi tiết UC-ER-04, UC-ER-05).

## Tiêu chí chấp nhận (checklist)

- [ ] Toàn team dùng thống nhất các trạng thái: `Draft`, `Submitted`, `Approved`, `Rejected`, `Paid`.  
- [ ] Sơ đồ trạng thái khớp với mô tả FR 4.2 (Submitted → Approved/Rejected; Approved → Paid).  
- [ ] Danh sách role và phạm vi in/out scope được phản ánh trong thiết kế API và phân quyền UI.

## Gợi ý kiểm thử

- Kiểm tra không có transition “lạ” (ví dụ Draft → Paid thẳng) trừ khi product cho phép.  
- Đối chiếu từng màn hình/API với bảng role ở trên.
