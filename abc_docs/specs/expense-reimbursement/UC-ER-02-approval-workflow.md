# UC-ER-02: Workflow phê duyệt (Manager)

**Traceability:** FR 4.2 — Approval Workflow  
**Tác nhân chính:** Manager

## Mục tiêu

Manager xem danh sách yêu cầu chờ duyệt, phê duyệt hoặc từ chối, và có thể thêm ghi chú (comment) để minh bạch quyết định.

## Tiền điều kiện

- Yêu cầu đang ở trạng thái `Submitted`.  
- User đăng nhập với role **Manager** (và theo quy tắc phân quyền: chỉ các yêu cầu thuộc phạm vi Manager được phép duyệt — team định nghĩa: theo phòng ban, báo cáo trực tiếp, v.v.).

## Hậu điều kiện

- **Approve:** Trạng thái `Approved`; yêu cầu xuất hiện trong luồng Accountant (UC-ER-03).  
- **Reject:** Trạng thái `Rejected`; Employee có thể xem qua tracking (UC-ER-04).

## Luồng chính

1. Manager mở danh sách yêu cầu **chờ duyệt** (`Submitted`).  
2. Manager mở chi tiết một yêu cầu (thông tin, chứng từ đính kèm).  
3. Manager nhập **comment** (khuyến nghị bắt buộc khi Reject; tùy chọn khi Approve).  
4. Manager chọn **Approve** hoặc **Reject**.  
5. Hệ thống cập nhật trạng thái, lưu comment và timestamp/người thực hiện.

## Luồng thay thế / ngoại lệ

- **Yêu cầu không còn `Submitted`:** Hiển thị lỗi “đã xử lý” / conflict; không ghi đè.  
- **Manager không có quyền trên yêu cầu này:** 403.  
- **Reject không có comment:** Nếu product bắt buộc comment khi từ chối, trả lỗi validation.

## Quy tắc nghiệp vụ & dữ liệu

- Chỉ transition hợp lệ từ `Submitted`: → `Approved` hoặc → `Rejected`.  
- Lưu lịch sử hành động (ai, khi nào, approve/reject, nội dung comment) để phục vụ UC-ER-04.  
- Không cho phép Employee tự duyệt yêu cầu của chính mình nếu cùng lúc là Manager (tránh conflict — team quyết policy).

## Gợi ý API / màn hình

- **FE:** Trang queue “Chờ duyệt”; màn chi tiết; modal/xác nhận Approve & Reject; ô comment.  
- **BE:** API list filter `status=Submitted`; API action approve/reject với idempotency hoặc version nếu cần.

## Tiêu chí chấp nhận (checklist)

- [ ] Manager xem được danh sách yêu cầu `Submitted` trong phạm vi được phân.  
- [ ] Approve chuyển trạng thái sang `Approved`.  
- [ ] Reject chuyển trạng thái sang `Rejected`.  
- [ ] Comment được lưu và hiển thị trong chi tiết / lịch sử.  
- [ ] Employee không thể approve thay Manager (RBAC).

## Gợi ý kiểm thử

- Hai Manager cùng xử lý một yêu cầu (race condition).  
- Approve/Reject khi đã Rejected hoặc Approved.  
- Danh sách rỗng, phân trang, filter theo phòng ban (nếu có).  
- RBAC: Employee, Accountant thử gọi API duyệt → từ chối.
