# UC-ER-01: Quản lý yêu cầu hoàn ứng (tạo, nhập liệu, đính kèm, nháp / gửi duyệt)

**Traceability:** FR 4.1 — Expense Request Management  
**Tác nhân chính:** Employee

## Mục tiêu

Cho phép nhân viên tạo yêu cầu hoàn ứng mới, nhập đủ thông tin bắt buộc, đính kèm hóa đơn (ảnh/PDF), và lưu ở trạng thái nháp hoặc gửi đi để vào luồng duyệt.

## Tiền điều kiện

- User đăng nhập với role **Employee** (hoặc role được phép tạo yêu cầu theo quy ước dự án).  
- Hệ thống upload file đáp ứng NFR định dạng và dung lượng (xem UC-ER-06).

## Hậu điều kiện

- **Lưu nháp:** Yêu cầu tồn tại với trạng thái `Draft`, dữ liệu và file đính kèm (nếu có) được lưu.  
- **Gửi duyệt:** Yêu cầu chuyển sang `Submitted`, sẵn sàng cho Manager xử lý (UC-ER-02).

## Luồng chính

1. Employee mở chức năng tạo yêu cầu hoàn ứng mới.  
2. Nhập thông tin: **loại chi phí**, **số tiền**, **ngày chi**, **mô tả**.  
3. (Tùy chọn theo quy ước) Đính kèm một hoặc nhiều hóa đơn (ảnh/PDF).  
4. Employee chọn **Lưu nháp** hoặc **Gửi duyệt**.  
5. Hệ thống validate theo quy tắc nghiệp vụ; nếu hợp lệ, lưu và phản hồi thành công.

## Luồng thay thế / ngoại lệ

- **Validation thất bại:** Hiển thị lỗi theo từng trường; không đổi trạng thái (nếu đang sửa Draft) hoặc không tạo bản ghi mới.  
- **File không hợp lệ:** Từ chối upload (sai định dạng / vượt 10MB) — chi tiết UC-ER-06.  
- **Gửi duyệt thiếu chứng từ:** Nếu product bắt buộc có ít nhất một file đính kèm khi `Submitted`, từ chối gửi và báo lỗi rõ ràng.  
- **Mất phiên / hết quyền:** Trả 401/403; không lộ dữ liệu người khác.

## Quy tắc nghiệp vụ & dữ liệu

| Trường | Ghi chú |
|--------|---------|
| Loại chi phí | Bắt buộc khi gửi duyệt (khuyến nghị); có thể lỏng hơn khi Draft tùy team |
| Số tiền | Số dương, đơn vị tiền tệ thống nhất |
| Ngày chi | Không vượt quá “hôm nay” nếu có quy tắc nội bộ |
| Mô tả | Độ dài tối đa theo giới hạn DB/API |
| Đính kèm | JPG, PNG, PDF; tối đa 10MB/file |

Trạng thái sau khi tạo:

- **Lưu nháp** → `Draft`  
- **Gửi duyệt** → `Submitted`  

## Gợi ý API / màn hình

- **FE:** Màn hình form tạo/sửa yêu cầu; nút Lưu nháp / Gửi duyệt; upload đa file (nếu cần).  
- **BE:** Endpoint tạo/cập nhật yêu cầu; endpoint upload chứng từ; transition `Draft` ↔ lưu, `Draft` → `Submitted`.

## Tiêu chí chấp nhận (checklist)

- [ ] Employee tạo được yêu cầu mới với đủ trường theo FR 4.1.  
- [ ] Có thể đính kèm hóa đơn dạng ảnh/PDF.  
- [ ] Lưu nháp giữ được dữ liệu và trạng thái `Draft`.  
- [ ] Gửi duyệt chuyển trạng thái sang `Submitted` và yêu cầu xuất hiện trong luồng Manager (UC-ER-02).  
- [ ] Người không phải chủ sở hữu yêu cầu không chỉnh sửa được (trừ Admin theo policy).

## Gợi ý kiểm thử

- Happy path: tạo → nháp → mở lại → gửi duyệt.  
- Gửi duyệt với từng trường thiếu (negative).  
- Upload đúng/sai MIME, file ~10MB, file >10MB.  
- RBAC: Manager/Accountant không “đóng vai” tạo yêu cầu nếu product chỉ cho Employee (hoặc ngược lại nếu mở rộng).
