Dựa trên các thông tin sau:
- **@requirements.md **: Yêu cầu chi tiết chức năng
- **@design.md **: Thiết kế chi tiết đã được duyệt (bao gồm diagram, flow, data model, UI/UX flow)
- **@steering/ **: Tổng quan cấu trúc hệ thống, giải pháp kỹ thuật, định hướng sản phẩm
- **@tasks.md **: Danh sách các tasks cần triển khai

Hãy thực hiện code cho các tasks theo thứ tự triển khai dưới đây cho phần frontend trong source @frontend/:
- Phase 1: Thiết lập cơ bản
  - Task 1.1: Tạo cấu trúc thư mục
  - Task 1.2: Định nghĩa types
  - Task 1.3: Tạo service API
  - Task 1.4: Cài đặt routes
  - Task 2.1: Tạo component EmployeeListPage
  - Task 2.2: Tạo component EmployeeList
  - Task 2.3: Tạo component EmployeeListItem
  - Task 2.5: React Query integration
  - Task 3.1: Tạo component EmployeeSearch
  - Task 3.2: Tạo component EmployeeFilter
  - Task 3.3: Search API integration
- Phase 2: Chức năng chính
  - Task 4.1: Tạo component EmployeeForm
  - Task 4.2: Tạo component AddEmployeeDialog
  - Task 4.3: Validation setup
  - Task 4.4: API integration
  - Task 4.5: Form feedback
  - Task 5.1: Tạo component EditEmployeeDialog
  - Task 5.2: Form prefill
  - Task 5.3: Validation rules
  - Task 5.4: API integration
  - Task 6.1: Tạo component DeactivateEmployeeDialog
  - Task 6.2: API integration
  - Task 6.3: UI feedback
- Phase 3: Chi tiết và hoàn thiện
  - Task 7.1: Tạo component EmployeeDetailPage
  - Task 7.2: Tạo component EmployeeInfo
  - Task 7.3: Tạo component WorkHistory
  - Task 7.4: API integration
  - Task 2.4: Tạo component Pagination
  - Task 2.6: Responsive styling
  - Task 3.4: Debounce search
  - Task 8.1: Thiết kế các component UI
  - Task 8.2: Hiệu ứng loading
  - Task 8.3: Error states
  - Task 8.4: Empty states
  - Task 8.5: Responsive design

Yêu cầu:
1. Viết code tuân thủ cấu trúc source code hiện có, nhất quán với mô tả trong @steering/
2. Tuân thủ logic nghiệp vụ và technical design trong @design.md
3. Với mỗi task, commit theo từng bước nhỏ, đảm bảo code dễ review và test
4. Giữ chuẩn clean code, convention nhất quán với project
5. Bắt buộc test lại màn hình vừa tạo, tích hợp với API để đảm bảo màn hình và chức năng chạy success
6. Với mỗi task hoàn thành, update lại trạng thái của task vào file @tasks.md
