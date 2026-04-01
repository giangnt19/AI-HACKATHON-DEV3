# Expense & Reimbursement — Specs theo use case

Tài liệu này bóc tách từ [abc_docs/prompt/create-design-and-tasks.md](../../prompt/create-design-and-tasks.md) (phần hệ thống hoàn ứng, mục 1–9). Domain: **quản lý chi phí và hoàn ứng**, không trùng với mô tả sản phẩm khác trong [abc_docs/steering/product.md](../../steering/product.md).

Tham chiếu stack FE có thể xem [abc_docs/steering/tech.md](../../steering/tech.md) (React, TypeScript, Vite); phần BE trong spec gốc gợi ý Spring Boot — team thống nhất khi triển khai.

## Mục lục use case

| Mã | File | Nguồn FR | Gợi ý phân công |
|----|------|----------|-----------------|
| UC-ER-00 | [UC-ER-00-system-context.md](UC-ER-00-system-context.md) | §1–3, lifecycle §4.2 | Kiến trúc / PO / toàn team |
| UC-ER-01 | [UC-ER-01-expense-request-management.md](UC-ER-01-expense-request-management.md) | FR 4.1 | BE: CRUD + upload; FE: form, draft/submit |
| UC-ER-02 | [UC-ER-02-approval-workflow.md](UC-ER-02-approval-workflow.md) | FR 4.2 | BE: transition + comment; FE: queue, actions |
| UC-ER-03 | [UC-ER-03-payment-confirmation.md](UC-ER-03-payment-confirmation.md) | FR 4.3 | BE: Paid transition; FE: danh sách + xác nhận |
| UC-ER-04 | [UC-ER-04-tracking-history.md](UC-ER-04-tracking-history.md) | FR 4.4 | BE: list/detail + filter theo user; FE: trạng thái, lịch sử |
| UC-ER-05 | [UC-ER-05-reporting.md](UC-ER-05-reporting.md) | FR 4.5 | BE: aggregation API; FE: báo cáo / biểu đồ |
| UC-ER-06 | [UC-ER-06-cross-cutting-nfr.md](UC-ER-06-cross-cutting-nfr.md) | §5–6, Admin | BE: auth/RBAC/storage; FE: guard route; QA: NFR test |

## Mapping FR §4.x → file

- **4.1** Expense Request Management → UC-ER-01  
- **4.2** Approval Workflow → UC-ER-02 (và lifecycle trong UC-ER-00)  
- **4.3** Payment Confirmation → UC-ER-03  
- **4.4** Tracking & History → UC-ER-04  
- **4.5** Reporting → UC-ER-05  

## Ước lượng effort (từ tài liệu gốc)

| Hạng mục | Effort |
|----------|--------|
| Backend API (CRUD, workflow, report) | ~4 ngày |
| Frontend (form, list, approval, chart) | ~3.5 ngày |
| Single developer | ~7.5 ngày |
| Team ~4 người | ~2–3 ngày |

## Ngoài phạm vi MVP (từ tài liệu gốc)

- Tích hợp thanh toán / banking  
- Kết nối hệ thống kế toán bên ngoài  

## Future enhancements — AI (optional, không thuộc MVP)

Các ý tưởng sau chỉ để roadmap, không yêu cầu implement trong phiên bản đầu:

- OCR tự động đọc hóa đơn  
- Phân loại chi phí bằng AI  
- Phát hiện gian lận (fraud detection)  
- Chat query báo cáo  
