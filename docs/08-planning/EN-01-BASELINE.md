# EN-01 — Chốt baseline và phạm vi Phase 1

Hồ sơ EN-01 đã được chủ dự án duyệt hoàn thành ngày 10/12/2026. EN-01 có ba tiêu chí nghiệm thu và phép kiểm hồ sơ RD-EN-01. [Task EN-01](TASKS.md#en-01) · [Mục lục tài liệu nguồn](../README.md)

## EN-01.1 · Danh mục nguồn và phê duyệt

- **SRS v1.0 · SVTA-SRS-001.** Product Backlog xác nhận chủ dự án đã duyệt SRS v1.0. Bìa SRS vẫn ghi chờ nghiệm thu. Ghi căn cứ hiện có là Product Backlog và bổ sung biên bản gốc khi tìm được. Chủ dự án xác nhận nội dung nghiệp vụ và phê duyệt mọi thay đổi phạm vi.
- **Product Backlog, Use Case và Activity Diagram v1.0.** Backlog xác định phạm vi và AC. UC/AD diễn giải actor, hành vi, trạng thái và ngoại lệ. Chủ dự án xác nhận các điểm nghiệp vụ còn mở. Agent đối chiếu mã và báo khác biệt.
- **SAD, DB/ERD, API/OpenAPI và AI Design v1.0.** Tài liệu thiết kế dùng để truy vết và làm căn cứ kiểm chứng cho các task sau. Chủ dự án duyệt từng quyết định còn mở. Agent giải thích các đánh đổi và đối chiếu kỹ thuật.
- **Test Plan và Test Case Management v1.0.** Workbook là danh mục kiểm tra theo mã, gồm RD-EN-01 cho hồ sơ baseline. Chủ dự án duyệt kết quả nghiệm thu. Agent ghi bằng chứng kiểm tra thực tế.
- **Thiết kế UI/UX và thương hiệu.** Đã bổ sung SVTA-UX-001 v1.0, gồm 24 wireframe và ma trận truy vết. Chủ dự án xác nhận dùng phiên bản này cho Phase 1 ngày 10/12/2026. Project Development Plan và tệp logo PDF gốc vẫn chưa có trong docs. [SVTA-UX-001 v1.0](../09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx)

Phạm vi kế thừa từ SRS gồm Travel CMS và website công khai, AI Tour Studio nội bộ và lead tư vấn. Next.js phụ trách web, NestJS phụ trách API trong monorepo. Kế hoạch đã được chủ dự án duyệt. CR-01 và cách restore khi đã có working revision tiếp tục được theo dõi theo quyết định riêng. Giữ mã yêu cầu và ghi tác động tới luồng, API, DB, test và lịch khi trình thay đổi một MUST.

## EN-01.2 · Ba luồng để kiểm tra trên wireframe

Ba sơ đồ chữ dưới đây tóm tắt UC-01, UC-02 và UC-05. Xem các mã màn hình tương ứng trong đặc tả UI/UX để đối chiếu bước xử lý, quyền và ngoại lệ. [SVTA-UX-001 v1.0](../09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx)

### 1. Operator tạo tour với AI

**Màn hình đối chiếu** · UI-AI01 nhập yêu cầu, UI-AI02 xem kết quả, UI-AI03 tạo lại từng phần và UI-A04 mở bản nháp trong Tour Editor.

`[Nhập yêu cầu tour → Gợi ý lịch trình theo ngày → So sánh phần tạo lại → Lưu nháp]`

Operator nhập điểm đến, số ngày, số khách và ngân sách mục tiêu. Studio hiện kết quả theo ngày và cảnh báo cần xác minh. Operator chọn tạo lại một phần, kiểm phần thay đổi rồi lưu tour DRAFT. Nếu AI lỗi, màn hình giữ thông tin nhập. Dữ liệu cần đối chiếu gồm lượt sinh và nguồn gốc bản nháp.

- **Truy vết** · AI-01–12, BR-04 → UC-01/15/27, AD-08/09/10 → `generateTour`, `regenerateTourSection`, `createTourFromGeneration` → A01, UAT-01.

### 2. Admin kiểm duyệt và công bố tour

**Màn hình đối chiếu** · UI-A03 quản lý tour, UI-A05 kiểm duyệt và xuất bản, UI-P03 xem chi tiết tour công khai.

`[Operator xem nháp và gửi duyệt → Admin xem snapshot và quyết định → Guest xem tour công khai]`

Admin xem bản gửi duyệt và kiểm dữ kiện, giá, cảnh báo cùng quyền media. Nếu từ chối, Admin ghi lý do, Operator thấy trạng thái và Guest vẫn thấy bản công bố trước đó. Nếu duyệt, giao dịch cập nhật revision được công bố và ghi audit. Guest chỉ thấy bản mới sau commit.

- **Truy vết** · TOUR-02/03/11/13, BR-01/08 → UC-02/08/12/13/26, AD-01/06/07 → `submitTourReview`, `decideTourReview`, `getPublicTour` → FT-TOUR-02, UAT-02.

### 3. Guest gửi yêu cầu tư vấn

**Màn hình đối chiếu** · UI-P03 mở CTA tư vấn, UI-P04 nhập và gửi form. UI-M01 minh họa hai màn hình trên mobile.

`[Chi tiết tour hoặc form tư vấn → Thông tin liên hệ + đồng ý → Mã tiếp nhận]`

Guest chọn kênh liên hệ, nhập nhu cầu và đồng ý theo notice. API kiểm hợp lệ, quyền công bố của tour nguồn nếu có, chống spam và chống gửi lặp. Giao dịch lưu lead NEW cùng sự kiện ban đầu. Màn hình hiển thị mã tiếp nhận sau commit. Nếu đầu vào sai, màn hình giữ dữ liệu để Guest sửa.

- **Truy vết** · WEB-11, LEAD-01/03, BR-05 → UC-05/20, AD-13 → `createLead` → FT-LEAD-01, UAT-05.

Đối chiếu quan hệ tour và revision, nguồn gốc AI, lead và lịch sử trong ERD. Tra payload, mã lỗi và quyền trong API. Mở workbook để xem expected result của từng ca và RD-EN-01. [ERD và nguồn](../04-database/sv_db_design/README.md) · [API Traceability](../05-api/Sao_Viet_Travel_AI_API_Traceability_v1.0.csv) · [Workbook kiểm thử](../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx)

## EN-01.3 · Năng lực, chi phí và điều kiện tiếp tục

- **Nguồn lực · SRS/TBD-01.** Chủ dự án xác nhận 20 giờ mỗi tuần cho phát triển, học và review. Mốc 12 tuần tương ứng 240 giờ theo kế hoạch.
- **Trần chi phí · SRS/TBD-01/03/05.** Chủ dự án chốt tối đa 500.000 VND tổng cộng cho thử nghiệm Phase 1 ngày 10/12/2026, gồm các khoản phí phát sinh và thuế nếu có. Khoản dự phòng áp dụng cho các phép thử đã duyệt trên AI LIVE hoặc dịch vụ dev/staging. Local, mock và hạn mức miễn phí là lựa chọn ban đầu. Ngân sách production theo quyết định riêng. Mỗi khoản chi cần được chủ dự án duyệt trước khi phát sinh.
- **Dữ liệu demo đã duyệt.** Chủ dự án xác nhận ngày 10/12/2026. Dùng tour Đà Lạt và các tình huống giả lập trong bộ tài liệu, tài khoản/địa chỉ liên hệ hư cấu, ảnh được phép hoặc placeholder. Màn hình xác nhận và bằng chứng review dùng dữ liệu demo.
- **GO cho bước tiếp theo.** Có căn cứ SRS v1.0, truy vết ba luồng và wireframe được chủ dự án chấp nhận, quyết định mở có người phụ trách, giờ và trần chi phí có xác nhận, giới hạn dữ liệu demo được duyệt. Các thay đổi MUST có CR được duyệt. Nếu một điều kiện còn thiếu, ghi rõ mục cần bổ sung và bằng chứng tại RD-EN-01.

## Kết quả review RD-EN-01 · 10/12/2026

Đã thực hiện phép kiểm hồ sơ theo sheet Test_Cases, dòng 286. Đối chiếu nguồn, truy vết, backlog và nhật ký xác nhận của chủ dự án. **Kết quả RD-EN-01 đạt ở phạm vi review tài liệu. Đề xuất GO để chủ dự án duyệt hoàn thành EN-01.** [Workbook kiểm thử](../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx)

- **AC1 · Đạt.** Product Backlog v1.0 xác nhận SRS v1.0 đã được chủ dự án duyệt. Repo có 28 story, 4 enabler, nguồn cho 27 use case và 15 workflow cùng bộ ERD/API/UI/AI và kế hoạch kiểm thử. Chủ dự án là người ra quyết định. Agent chuẩn bị bằng chứng kỹ thuật cho lựa chọn AI/hạ tầng trong EN-02, cấu trúc package trong EN-04 và đối chiếu restore/CR-01 trong US-08/US-13. Chủ dự án xác nhận nguồn thương hiệu và các quyết định quyền riêng tư, có Agent hỗ trợ đối chiếu. Các mục vẫn mở được theo dõi theo task trong sổ quyết định. Phạm vi MUST kế thừa SRS v1.0, CR-01 đang ở trạng thái đề xuất. [Sổ quyết định](DECISIONS.md)
- **AC2 · Đạt.** Ba luồng có sơ đồ và wireframe nguồn trong SVTA-UX-001 v1.0 đã được chủ dự án chấp nhận. Đã kiểm tra 9 mã màn hình, 7 operation API và 6 ca tham chiếu A01, UAT-01, FT-TOUR-02, UAT-02, FT-LEAD-01 và UAT-05. Các mã nối yêu cầu, use case, workflow, API/ERD và test.
- **AC3 · Đạt.** Chủ dự án xác nhận 20 giờ mỗi tuần, trần 500.000 VND cho toàn Phase 1 thử nghiệm và dữ liệu demo giả. Tiêu chí GO được ghi trong EN-01.3.
- **Learning Checkpoint · Đạt.** Chủ dự án đã trả lời bốn câu, tự vẽ luồng tư vấn, làm bài JavaScript và xác nhận hiểu. Ba ca của bài tập chạy trên dữ liệu giả cho kết quả đúng kỳ vọng. [Learning Log EN-01](LEARNING-LOG.md#en-01)

Bìa SRS vẫn ghi chờ nghiệm thu. Căn cứ phê duyệt đang dùng là tuyên bố trong Product Backlog v1.0. Các quyết định mở tiếp tục được xử lý ở task tương ứng. Bằng chứng spike và kiểm thử runtime thuộc các task triển khai sau.

**Quyết định hoàn thành EN-01** · Ngày 10/12/2026, chủ dự án xác nhận “Tôi duyệt hoàn thành EN-01.” Trạng thái EN-01 là Done. EN-02 chờ chỉ định bắt đầu. [Trạng thái task](TASKS.md#en-01)
