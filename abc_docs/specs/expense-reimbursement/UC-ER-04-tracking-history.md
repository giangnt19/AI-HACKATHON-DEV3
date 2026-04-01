# UC-ER-04: Theo dõi trạng thái & lịch sử yêu cầu

**Traceability:** FR 4.4 — Tracking & History  
**Tác nhân:** Employee (chính); các role khác theo quyền xem

## Mục tiêu

Người dùng xem được trạng thái hiện tại của yêu cầu, danh sách các yêu cầu đã tạo (lịch sử), và chi tiết từng yêu cầu kèm lịch sử thay đổi / comment liên quan.

## Tiền điều kiện

- User đã đăng nhập.  
- Dữ liệu yêu cầu tồn tại trên hệ thống.

## Hậu điều kiện

- Người dùng thấy thông tin đúng với quyền truy cập (chỉ yêu cầu của mình hoặc theo phạm vi role).

## Luồng chính

1. User mở màn hình **danh sách yêu cầu** (lọc theo ngữ cảnh: “của tôi” đối với Employee).  
2. User xem **trạng thái hiện tại** trên từng dòng (Draft / Submitted / Approved / Rejected / Paid).  
3. User mở **chi tiết** một yêu cầu: thông tin đã nhập, file đính kèm, comment duyệt, lịch sử trạng thái (nếu có).  

## Luồng thay thế / ngoại lệ

- **Truy cập yêu cầu người khác:** 403 hoặc ẩn khỏi danh sách (Employee chỉ thấy của mình).  
- **Manager/Accountant:** Danh sách có thể mở rộng theo phạm vi nghiệp vụ (trùng một phần với queue UC-ER-02/03 nhưng mục đích khác: tra cứu).  
- **Yêu cầu đã xóa (soft delete):** Hiển thị theo policy dự án hoặc ẩn.

## Quy tắc nghiệp vụ & dữ liệu

- Trạng thái hiển thị phải khớp nguồn dữ liệu backend (single source of truth).  
- Lịch sử nên gồm tối thiểu: thời điểm, trạng thái trước/sau (hoặc hành động), actor (user/role), nội dung comment nếu có.  
- File đính kèm: cho phép tải/xem trong giới hạn quyền.

## Gợi ý API / màn hình

- **FE:** Trang “Yêu cầu của tôi”; trang chi tiết; badge trạng thái; timeline lịch sử.  
- **BE:** API list theo `requesterId` hoặc filter; API detail; API history (hoặc embed trong detail).

## Tiêu chí chấp nhận (checklist)

- [ ] User xem được trạng thái hiện tại của từng yêu cầu.  
- [ ] User xem được lịch sử các yêu cầu đã tạo (theo định nghĩa “của user”).  
- [ ] Chi tiết hiển thị đủ thông tin FR 4.1 + chứng từ + kết quả duyệt/thanh toán.  
- [ ] Không lộ dữ liệu yêu cầu ngoài phạm vi quyền.

## Gợi ý kiểm thử

- Employee A không đọc được chi tiết yêu cầu của Employee B.  
- Sau khi Manager Reject / Accountant Paid, trạng thái và lịch sử cập nhật đúng.  
- Real-time (nếu có WebSocket/polling): kiểm tra độ trễ chấp nhận được theo NFR.
