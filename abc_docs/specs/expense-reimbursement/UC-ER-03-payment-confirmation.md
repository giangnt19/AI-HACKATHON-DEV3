# UC-ER-03: Xác nhận thanh toán (Accountant)

**Traceability:** FR 4.3 — Payment Confirmation  
**Tác nhân chính:** Accountant

## Mục tiêu

Kế toán xem các yêu cầu đã được Manager phê duyệt và xác nhận đã thanh toán, chuyển trạng thái sang `Paid`.

## Tiền điều kiện

- Yêu cầu ở trạng thái `Approved`.  
- User đăng nhập với role **Accountant**.

## Hậu điều kiện

- Yêu cầu chuyển sang `Paid`.  
- Có thể ghi nhận thời gian và người xác nhận thanh toán (khuyến nghị cho audit và báo cáo).

## Luồng chính

1. Accountant mở danh sách yêu cầu **đã duyệt** (`Approved`).  
2. Accountant mở chi tiết (đối chiếu số tiền, chứng từ).  
3. Accountant thực hiện **Xác nhận thanh toán** (Paid).  
4. Hệ thống cập nhật trạng thái `Paid` và ghi nhận metadata xác nhận.

## Luồng thay thế / ngoại lệ

- **Yêu cầu không còn `Approved`:** Từ chối với thông báo trạng thái hiện tại.  
- **Không phải Accountant:** 403.  
- **Thanh toán thực tế ngoài hệ thống:** Trong scope MVP không tích hợp banking; chỉ ghi nhận “đã xác nhận” trong app.

## Quy tắc nghiệp vụ & dữ liệu

- Chỉ transition `Approved` → `Paid` (trừ khi product bổ sung hoàn tác có kiểm soát).  
- Không cho phép `Paid` từ trạng thái khác nếu không có quy trình đặc biệt.

## Gợi ý API / màn hình

- **FE:** Danh sách `Approved`; nút “Xác nhận thanh toán”; có thể yêu cầu xác nhận hai bước.  
- **BE:** API list `status=Approved`; API `confirm-payment` hoặc PATCH status kèm validation.

## Tiêu chí chấp nhận (checklist)

- [ ] Accountant xem được danh sách yêu cầu `Approved`.  
- [ ] Sau xác nhận, trạng thái là `Paid`.  
- [ ] Employee (và các role có quyền xem) thấy trạng thái cập nhật trong tracking (UC-ER-04).  
- [ ] Manager không thể đánh dấu Paid thay Accountant (RBAC), trừ policy đặc biệt.

## Gợi ý kiểm thử

- Xác nhận Paid hai lần (idempotency / lỗi hợp lý).  
- Employee thử gọi API Paid → 403.  
- Báo cáo (UC-ER-05) phản ánh số liệu sau khi Paid.
