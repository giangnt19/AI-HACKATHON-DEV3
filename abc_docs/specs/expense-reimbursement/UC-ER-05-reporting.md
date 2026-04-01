# UC-ER-05: Báo cáo chi phí

**Traceability:** FR 4.5 — Reporting  
**Tác nhân:** Manager, Accountant, Admin (hoặc role được cấp quyền xem báo cáo — team thống nhất)

## Mục tiêu

Hệ thống cung cấp báo cáo tổng hợp chi phí theo **phòng ban**, theo **tháng**, và theo **loại chi phí**, phục vụ minh bạch và ra quyết định.

## Tiền điều kiện

- Dữ liệu yêu cầu đã tồn tại (các trạng thái khác nhau có thể được bao gồm hoặc loại trừ tùy định nghĩa báo cáo — cần thống nhất, ví dụ chỉ `Paid` hoặc tất cả trừ `Draft`).  
- User có quyền xem báo cáo (RBAC — UC-ER-06).

## Hậu điều kiện

- Người dùng xem được số liệu/khối dữ liệu đúng với filter đã chọn và phạm vi quyền.

## Luồng chính

1. User mở mục **Báo cáo**.  
2. User chọn tiêu chí: **phòng ban**, **tháng**, **loại chi phí** (có thể kết hợp nhiều filter).  
3. Hệ thống truy vấn và hiển thị kết quả (bảng và/hoặc biểu đồ).  
4. (Tùy chọn) Xuất CSV/Excel — **ngoài FR gốc**; chỉ làm nếu team ưu tiên.

## Luồng thay thế / ngoại lệ

- **Không có dữ liệu trong kỳ:** Hiển thị trạng thái rỗng rõ ràng.  
- **User không có quyền xem toàn công ty:** Chỉ thấy phạm vi được phép (ví dụ Manager chỉ phòng mình).  
- **Query chậm:** Tuân thủ NFR thời gian phản hồi (UC-ER-06); cân nhắc cache hoặc index DB.

## Quy tắc nghiệp vụ & dữ liệu

- Định nghĩa thống nhất:  
  - “Theo tháng” = theo **ngày chi** hay theo **ngày tạo / ngày Paid**? (Team chọn một và ghi vào tài liệu triển khai.)  
  - Phòng ban lấy từ user tạo yêu cầu hay từ đơn vị chi phí?  
- Tổng số tiền phải khớp khi đối chiếu với danh sách chi tiết cùng filter (nếu có drill-down).

## Gợi ý API / màn hình

- **FE:** Trang báo cáo với filter; biểu đồ (theo effort gốc: “chart”).  
- **BE:** Endpoint aggregation (query param: `departmentId`, `month`, `year`, `expenseType`) hoặc 3 endpoint riêng nếu đơn giản hơn.

## Tiêu chí chấp nhận (checklist)

- [ ] Có báo cáo theo **phòng ban**.  
- [ ] Có báo cáo theo **tháng**.  
- [ ] Có báo cáo theo **loại chi phí**.  
- [ ] Kết quả tôn trọng RBAC và phạm vi dữ liệu.  
- [ ] Thời gian phản hồi trung bình API phù hợp NFR (< 2s) với dữ liệu demo/hackathon.

## Gợi ý kiểm thử

- Filter tổ hợp (tháng + phòng ban + loại).  
- So sánh tổng aggregation với sum thủ công từ sample data.  
- User không có quyền: không thấy dữ liệu phòng ban khác.  
- Rỗng, một bản ghi, nhiều bản ghi.
