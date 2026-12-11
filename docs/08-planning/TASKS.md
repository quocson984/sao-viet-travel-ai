# TASKS — Backlog triển khai Phase 1

**Quy trình áp dụng cho task được giao từ 11/12/2026.** Giao mã task là duyệt phạm vi và Git cho task đó. Agent tự hoàn tất task thường. Với nghiệp vụ AI, tour hoặc cơ chế quan trọng, chủ dự án xác nhận Learning Checkpoint trước khi đóng task. Các bước duyệt từng phần trong kế hoạch ban đầu áp dụng khi chủ dự án yêu cầu. Xem [quy trình hiện hành](../../AGENTS.md#4-mandatory-development-workflow).

Chủ dự án đã duyệt kế hoạch ngày 10/12/2026. 32 task dưới đây giữ nguyên mã, Sprint, Epic, phụ thuộc và ước lượng trong [PB v1.0](../01-requirements/Sao_Viet_Travel_AI_Product_Backlog_User_Stories_v1.0.docx). Mỗi EN/US là một task để giữ truy vết. Feature mô tả năng lực người dùng nhận được. Ba bước dưới mỗi task là các subtask có thể duyệt riêng. Các mã test lấy từ sheet Traceability trong [Workbook kiểm thử](../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx). Một test có thể phục vụ nhiều task và có thể chỉ chạy trọn vẹn ở Sprint sau.

## Cách chọn việc

- Chủ dự án xác nhận DoR khi có actor, mục tiêu, AC, fixture, phụ thuộc, quyết định còn mở và phạm vi đủ nhỏ. Trước mỗi bước code, Agent giải thích bằng tiếng Việt, nêu chính xác tệp sẽ đổi, phương án và đánh đổi rồi chờ duyệt.
- WIP đề xuất theo PB là một item phát triển và tối đa một item đang kiểm thử. Việc chọn task kế tiếp luôn cần xác nhận đã hiểu task trước. Trình tự theo Sprint trong [ROADMAP](ROADMAP.md). Các quyền chưa chốt mặc định bị từ chối. Các ngưỡng ghi “đề xuất” cần được duyệt và đo.
- AC dưới đây kế thừa PB. Với điểm khác biệt, xem [DECISIONS](DECISIONS.md). Nếu bằng chứng phụ thuộc một module tương lai, ghi phần AC còn chờ và lịch chạy lại. Giữ nguyên mức MUST cho P0 lẫn P1.
- DoD mỗi task cần AC có bằng chứng, review, test liên quan đạt, kiểm lint/type/build khi có, giải thích được luồng, bài tập được review, chủ dự án xác nhận hiểu, cập nhật hồ sơ rồi duyệt hoàn thành. Chuẩn bị commit message tiếng Anh. Commit/merge theo PB cần có phê duyệt Git tương ứng. AGENTS.md yêu cầu phép riêng cho commit/push, dừng sau từng bước triển khai và xác nhận hiểu trước khi chuyển task.

## Theo dõi quy trình và Definition of Done

Áp dụng tám bước bắt buộc trong [ROADMAP](ROADMAP.md) và [AGENTS.md](../../AGENTS.md) cho mọi EN/US. Trạng thái To do/Ready/In progress/Review/Test/Done biểu thị tiến độ công việc. Ghi thêm bước hiện tại trong tám bước để biết đang chờ phân tích, duyệt code, review hay checkpoint.

Trước mỗi subtask, ghi mục tiêu, tài liệu, kiến thức cần giải thích, tệp dự kiến, người viết, phương án/đánh đổi và phép kiểm. Sau khi chủ dự án duyệt phạm vi code, triển khai đúng bước rồi dừng, giải thích và kiểm chứng. Các mã subtask bên dưới phục vụ duyệt từng phạm vi, kế thừa ước lượng của EN/US cha.

Để đánh dấu Done, xác nhận đủ tám điều kiện của AGENTS.md §7.

- AC và yêu cầu được đáp ứng, có bằng chứng.
- Code được review, góp ý cần thiết đã xử lý.
- Kiểm thử liên quan đạt, kết quả và giới hạn được báo đúng thực tế.
- Chủ dự án hiểu phần triển khai.
- Chủ dự án giải thích được luồng thực thi và các module liên quan.
- Chủ dự án tự hoàn thành bài tập liên quan, Agent review và phản hồi.
- TASKS, PROGRESS, LEARNING-LOG được cập nhật đúng thời điểm, quyết định quan trọng có bản ghi.
- Chủ dự án duyệt hoàn thành task.

Mỗi task có ba câu hỏi và một bài tập viết mã trong [LEARNING-ROADMAP](LEARNING-ROADMAP.md). Khi code thực tế đã có, điều chỉnh đề bài cho đúng tệp, fixture và phạm vi đã duyệt, có thể hỏi thêm tối đa hai câu. Những task phân tích/thiết kế có thêm bài tập mô tả nghiệp vụ. Chỉ ghi nhận learning checkpoint sau khi đã review kết quả và nhận xác nhận hiểu. Khi AC còn chờ module tương lai, ghi phụ thuộc và giữ task còn chờ.

## Sprint 1

<a id="en-01"></a>

### EN-01 · Chốt baseline và phạm vi thực hiện

**EP01 · Yêu cầu và thiết kế**. Feature “Chốt phạm vi và truy vết”. P0 · 3 SP · Done. Chủ dự án duyệt hoàn thành ngày 10/12/2026. [Hồ sơ EN-01](EN-01-BASELINE.md).

**Phụ thuộc đầu vào** · Không có task trước. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#en-01).

**Subtask**

1. **EN-01.1** · Lập danh mục nguồn, phiên bản, trạng thái và chủ sở hữu.
2. **EN-01.2** · Đi xuyên ba luồng chính trên wireframe, giải thích từng actor và đối chiếu FR với UC, AD, API và test. [SVTA-UX-001 v1.0](../09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx) · [Hồ sơ EN-01](EN-01-BASELINE.md)
3. **EN-01.3** · Ghi TBD, CR, giờ/tuần và trần chi phí để chủ dự án duyệt.

**Acceptance Criteria**

- **AC1** · SRS v1.0 được ghi nhận đã duyệt; cập nhật nhật ký TBD, người duyệt và CR; không tự bỏ MUST.
- **AC2** · Có sơ đồ luồng, wireframe 3 luồng chính, ERD/API sơ bộ và danh sách test gắn mã SRS.
- **AC3** · Ghi số giờ thực có mỗi tuần, giới hạn chi phí, tiêu chí go/no-go và phạm vi dữ liệu demo.

**Truy vết nghiệp vụ** · BR-01–08; TBD-01–06.  
**Ca kiểm thử liên kết** · RD-EN-01.

<a id="en-02"></a>

### EN-02 · Spike AI và hosting

**EP01 · Yêu cầu và thiết kế**. Feature “Thử nghiệm tính khả thi”. P0 · 3 SP · Done. RD-EN-02 đạt ở phạm vi cổng chuẩn bị, Learning Checkpoint đã xác nhận và chủ dự án duyệt hoàn thành ngày 11/12/2026. [Phương án EN-02](EN-02-SPIKE-PLAN.md).

**Phụ thuộc đầu vào** · EN-01. **Người thực hiện đề xuất** · Cặp, Agent dựng phép đo. [Bài tập và checkpoint](LEARNING-ROADMAP.md#en-02).

**Subtask**

1. **EN-02.1** · Xác định profile và fixture giả cho một yêu cầu tour.
2. **EN-02.2** · Thử structured output, quota, timeout trên hạ tầng ứng viên và đo cả web → API → DB.
3. **EN-02.3** · Ghi kết quả, điều khoản, chi phí, fallback và quyết định bật/tắt.

**Acceptance Criteria**

- **AC1** · Thử một model API có free tier với dữ liệu giả lập, structured JSON, tiếng Việt và lỗi 429/timeout; lưu model ID, quota thực tế và kết quả.
- **AC2** · Deploy thử Next.js + NestJS, kết nối PostgreSQL, đo thời gian AI; xác minh giới hạn runtime, điều khoản thương mại và giải pháp fallback.
- **AC3** · Chốt adapter AI, hạ tầng staging, checklist bí mật và ngân sách; không bật billing tự động nếu chưa duyệt.

**Truy vết nghiệp vụ** · AI-CTRL-01–05; NFR-06; TBD-03/05.  
**Ca kiểm thử liên kết** · RD-EN-02.

<a id="en-03"></a>

### EN-03 · Thiết kế nhận diện và bộ dữ liệu mẫu

**EP01 · Yêu cầu và thiết kế**. Feature “Nhận diện và dữ liệu demo”. P0 · 3 SP · Done. AC1–AC3 đã có bằng chứng review hồ sơ. Chủ dự án duyệt triển khai riêng EN-03.1 ngày 11/12/2026. Đã lưu PDF, xuất PNG và kiểm kê nguồn dữ liệu. Learning Checkpoint EN-03.1 đã đạt và chủ dự án xác nhận hiểu ngày 11/12/2026. [Hồ sơ EN-03](EN-03-BASELINE.md).

**Phụ thuộc đầu vào** · EN-01. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#en-03).

**Subtask**

1. **EN-03.1** · Kiểm kê logo, dữ liệu và quyền sử dụng. Đã thực hiện phạm vi được duyệt và ghi nhận xác nhận hiểu trong hồ sơ EN-03.1.
2. **EN-03.2** · Đã đối chiếu tĩnh nhận diện, UI-P01–P06, UI-M01 và CTA. Chủ dự án đã duyệt cả ba đề xuất P02–P04. Chủ dự án xác nhận hiểu Learning Checkpoint ngày 11/12/2026. [Kết quả EN-03.2](EN-03-BASELINE.md#en-03-2). [SVTA-UX-001 v1.0](../09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx)
3. **EN-03.3** · Done · Đã kiểm bộ dữ liệu mẫu, 20 tình huống AI, sáu ca UAT và nhãn demo. [Bằng chứng EN-03.3](EN-03-BASELINE.md#en-03-3).

**Acceptance Criteria**

- **AC1** · Lưu logo Sao Việt từ PDF; thiết lập màu xanh lá/vàng đề xuất, wireframe desktop/mobile và CTA tư vấn.
- **AC2** · Chuẩn bị tối thiểu 3 tour mẫu, 2 journey giả lập, 2 bài viết, ảnh có quyền dùng hoặc placeholder; đánh dấu rõ dữ liệu demo.
- **AC3** · Tạo bộ 20 tình huống AI/UAT, trong đó có tour Đà Lạt 3N2Đ/40 khách/3 triệu; không dùng lead thật trong free tier.

**Truy vết nghiệp vụ** · WEB-01/02; SYS-06; TBD-04/06.  
**Ca kiểm thử liên kết** · RD-EN-03.

## Sprint 2

<a id="en-04"></a>

### EN-04 · Khởi tạo Monorepo và môi trường

**EP02 · Nền tảng dự án**. Feature “Workspace và staging”. P0 · 5 SP · Done. Checkout sạch, CI PostgreSQL 17 và HTTPS staging đã được kiểm chứng. [Bằng chứng EN-04](PROGRESS.md#en-04)

**Phụ thuộc đầu vào** · EN-01, EN-02. **Người thực hiện đề xuất** · Agent viết cấu hình, bạn tái lập. [Bài tập và checkpoint](LEARNING-ROADMAP.md#en-04).

**Subtask**

1. **EN-04.1** · Chốt phiên bản, ranh giới package và scripts.
2. **EN-04.2** · Thiết lập CI, hai migration theo thứ tự, seed tách môi trường và smoke DB.
3. **EN-04.3** · Kiểm tra health/ready, đường HTTPS và tái lập từ checkout sạch.

**Acceptance Criteria**

- **AC1** · Repo apps/web (Next.js), apps/api (NestJS), packages/shared; TypeScript, lint/test/build CI chạy.
- **AC2** · PostgreSQL + Prisma đề xuất; migration/seed tạo được DB mới, biến môi trường mẫu không chứa secret, health check.
- **AC3** · Staging HTTPS, cấu hình môi trường tách dev/staging/prod; README đủ để tái triển khai.

**Truy vết nghiệp vụ** · NFR-10; NFR-01; BR-06.  
**Ca kiểm thử liên kết** · API-126, API-127, API-128, DB-25, NF-NFR-10, RD-EN-04.

<a id="us-01"></a>

### US-01 · Đăng nhập và quản lý phiên

**EP03 · Xác thực và phân quyền**. Feature “Phiên nội bộ”. P0 · 5 SP · To do.

**Phụ thuộc đầu vào** · EN-04. **Người thực hiện đề xuất** · Cặp, bạn viết luồng đăng xuất. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-01).

**Subtask**

1. **US-01.1** · Vẽ vòng đời login, refresh, logout và reset.
2. **US-01.2** · Nối cookie, CSRF, revoke và email reset dùng một lần.
3. **US-01.3** · Kiểm tra khóa tài khoản, token cũ và lỗi chung qua cả UI/API.

**Acceptance Criteria**

- **AC1** · Đăng nhập đúng cấp phiên; sai trả lỗi chung; giới hạn thử đăng nhập; mật khẩu được băm.
- **AC2** · Đăng xuất thu hồi refresh token/phiên; đổi mật khẩu và khôi phục dùng xác minh an toàn, token một lần, hết hạn bị từ chối.
- **AC3** · Không truy cập admin khi thiếu phiên; phiên tài khoản bị khóa bị vô hiệu; không có token/secret trong log.

**Truy vết nghiệp vụ** · SYS-01–03; NFR-01/03; BR-01.  
**Ca kiểm thử liên kết** · FT-SYS-01, FT-SYS-02, FT-SYS-03, API-013, API-014, API-015, API-016, API-017, API-018, API-019, API-020, DB-21.

<a id="us-02"></a>

### US-02 · Quản lý tài khoản và phân quyền

**EP03 · Xác thực và phân quyền**. Feature “Quyền và quản lý người dùng”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-01. **Người thực hiện đề xuất** · Bạn viết policy, Agent review đồng thời. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-02).

**Subtask**

1. **US-02.1** · Lập ma trận role × hành động × đối tượng.
2. **US-02.2** · Triển khai vòng đời tài khoản, policy và bảo vệ Admin cuối.
3. **US-02.3** · Đối chiếu menu với API trực tiếp, nhật ký và hai thay đổi quyền đồng thời.

**Acceptance Criteria**

- **AC1** · Tạo/sửa/khóa tài khoản, gán role; email duy nhất; không khóa Admin cuối cùng.
- **AC2** · Kiểm tra cả UI và API: Operator không publish, Marketing không sửa tour/đọc lead, Guest chỉ đọc public; 401/403/404 phù hợp.
- **AC3** · Ghi actor, action, entity, timestamp, result cho đổi quyền/khóa; quyền mặc định từ chối.

**Truy vết nghiệp vụ** · SYS-04/05; SYS-10; BR-01; NFR-01/02.  
**Ca kiểm thử liên kết** · FT-SYS-04, FT-SYS-05, FT-SYS-10, API-021, API-022, API-023, API-024, API-025, API-121, DB-20, DB-21, DB-22, UAT-06.

<a id="us-03"></a>

### US-03 · Admin shell và cấu hình thương hiệu

**EP02 · Nền tảng dự án**. Feature “Vỏ ứng dụng và cấu hình public”. P1 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-01, EN-03. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-03).

**Subtask**

1. **US-03.1** · Dựng layout admin, điều hướng theo role và trạng thái UI.
2. **US-03.2** · Tách cấu hình nội bộ khỏi dữ liệu thương hiệu trả public.
3. **US-03.3** · Lưu và kiểm URL, số liên hệ cùng trường hợp thiếu thông tin thật.

**Acceptance Criteria**

- **AC1** · Admin cập nhật logo, thông tin công ty, địa chỉ, hotline, Zalo, SEO mặc định; validate URL/số điện thoại.
- **AC2** · Sidebar theo role, trạng thái tải/lỗi; public about/contact đọc cấu hình đã lưu; không lộ cấu hình bí mật.
- **AC3** · Nếu chưa có thông tin liên hệ thật, hiển thị placeholder nội bộ, không công bố giá trị bịa.

**Truy vết nghiệp vụ** · SYS-06; WEB-02; LEAD-09; WEB-12.  
**Ca kiểm thử liên kết** · FT-WEB-01, FT-WEB-02, FT-WEB-11, FT-LEAD-09, FT-SYS-06, API-001, API-118, API-119.

<a id="us-04"></a>

### US-04 · Thư viện ảnh dùng lại

**EP04 · Quản lý media**. Feature “Thu nhận và cấp quyền ảnh”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-02, EN-04. **Người thực hiện đề xuất** · Cặp, Agent viết adapter storage. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-04).

**Subtask**

1. **US-04.1** · Cấp ticket upload tới storage riêng.
2. **US-04.2** · Xác minh nội dung file, tạo derivative an toàn, lưu alt/quyền sau finalize.
3. **US-04.3** · Kiểm tham chiếu, thu hồi quyền và đường đọc ảnh public.

**Acceptance Criteria**

- **AC1** · Upload JPEG/PNG/WebP bằng signed upload hoặc backend; kiểm tra MIME thực, kích thước; giới hạn đề xuất 5 MB/ảnh, lỗi không tạo bản ghi hỏng.
- **AC2** · Lưu storage key, alt, chú thích, xác nhận quyền; chọn ảnh dùng lại; ảnh đang tham chiếu không được xóa hoặc phải gỡ liên kết.
- **AC3** · Không lộ secret storage; ảnh được tối ưu và có phương án thay thế khi tải lỗi.

**Truy vết nghiệp vụ** · MEDIA-01/02; SYS-07; NFR-03.  
**Ca kiểm thử liên kết** · FT-WEB-04, FT-WEB-08, FT-TOUR-07, FT-PORT-04, FT-PORT-05, FT-MEDIA-01, FT-MEDIA-02, FT-SYS-07, API-010, API-077, API-078, API-079, API-080, API-081, API-082, API-083, API-084, API-085, API-086, API-087, UAT-04.

## Sprint 3

<a id="us-05"></a>

### US-05 · Quản lý danh mục và điểm đến

**EP05 · Quản lý tour**. Feature “Phân loại tour”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-02. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-05).

**Subtask**

1. **US-05.1** · Mô hình hóa danh mục, điểm đến và liên kết nhiều-nhiều.
2. **US-05.2** · Viết luồng tạo/sửa, kiểm slug và chặn xóa còn tham chiếu.
3. **US-05.3** · Truy vấn theo điểm đến active và bản tour công bố.

**Acceptance Criteria**

- **AC1** · Tạo/sửa tên, slug duy nhất, trạng thái; một tour chọn được nhiều điểm đến.
- **AC2** · Không xóa danh mục/điểm đến còn tham chiếu; mục inactive không xuất hiện public; API kiểm tra ID hợp lệ.
- **AC3** · Trang điểm đến liệt kê tour đã công bố liên quan.

**Truy vết nghiệp vụ** · TOUR-05/06; WEB-06; BR-06.  
**Ca kiểm thử liên kết** · FT-WEB-05, FT-WEB-06, FT-WEB-09, FT-TOUR-05, FT-TOUR-06, API-002, API-026, API-027, API-028, API-029.

<a id="us-06"></a>

### US-06 · Tạo và chỉnh sửa tour bản nháp

**EP05 · Quản lý tour**. Feature “Vòng đời bản nháp”. P0 · 5 SP · To do.

**Phụ thuộc đầu vào** · US-05, US-04. **Người thực hiện đề xuất** · Bạn viết luồng nháp, Agent review giao dịch. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-06).

**Subtask**

1. **US-06.1** · Tạo root và working revision, input nháp tối thiểu.
2. **US-06.2** · Lưu dịch vụ, chính sách, mode giá và mở lại nháp.
3. **US-06.3** · Fork từ bản live, so version và kiểm xóa mềm theo quyền.

**Acceptance Criteria**

- **AC1** · Tạo DRAFT ID server, tên, danh mục, điểm đi/đến, ngày/đêm; cho lưu nháp thiếu trường công bố; mở lại giữ dữ liệu.
- **AC2** · Nhập included/excluded, lưu ý, giá VND không âm hoặc Liên hệ; sanitize; giá do người nhập, không tính tự động.
- **AC3** · Sửa tour PUBLISHED tạo revision nháp riêng; kiểm tra xung đột; xóa mềm giữ quan hệ lead/journey.

**Truy vết nghiệp vụ** · TOUR-01/02/03/08/09/10; BR-02/06/08.  
**Ca kiểm thử liên kết** · FT-TOUR-01, FT-TOUR-02, FT-TOUR-04, FT-TOUR-06, FT-TOUR-07, FT-TOUR-08, FT-TOUR-09, FT-TOUR-10, FT-TOUR-14, FT-SYS-05, API-030, API-031, API-032, API-033, API-034, API-035, API-036, DB-02, DB-10, DB-15, UAT-02.

<a id="us-07"></a>

### US-07 · Soạn lịch trình và album tour

**EP05 · Quản lý tour**. Feature “Lịch trình và trình bày tour”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-06, US-04. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-07).

**Subtask**

1. **US-07.1** · Dựng editor ngày/hoạt động và sắp thứ tự.
2. **US-07.2** · Gắn cover, album, alt và metadata ở revision.
3. **US-07.3** · Kiểm lịch liên tục, slug, quyền ảnh và rollback nếu ghi con lỗi.

**Acceptance Criteria**

- **AC1** · Thêm/sửa/xóa/sắp xếp ngày và hoạt động, số ngày liên tục khớp thời lượng; giờ hợp lệ.
- **AC2** · Chọn cover/album, thứ tự và alt text; ảnh không hợp lệ bị chặn; quyền sử dụng phải được xác nhận trước publish.
- **AC3** · Nhập title, meta description, slug, ảnh chia sẻ; kiểm tra trùng slug; lưu chỉ revision nháp.

**Truy vết nghiệp vụ** · TOUR-04/07/14; BR-02/06.  
**Ca kiểm thử liên kết** · FT-TOUR-01, FT-TOUR-02, FT-TOUR-04, FT-TOUR-06, FT-TOUR-07, FT-TOUR-08, FT-TOUR-09, FT-TOUR-10, FT-TOUR-14, FT-SYS-05, API-030, API-031, API-032, API-033, API-034, API-035, API-036, DB-03, DB-06, DB-08, DB-09, UAT-02.

<a id="us-08"></a>

### US-08 · Duyệt, xem trước, xuất bản và gỡ tour

**EP05 · Quản lý tour**. Feature “Kiểm duyệt và phát hành”. P0 · 5 SP · To do.

**Phụ thuộc đầu vào** · US-06, US-07, US-02. **Người thực hiện đề xuất** · Cặp, bạn viết bảng trạng thái. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-08).

**Subtask**

1. **US-08.1** · Lập bảng chuyển trạng thái và điều kiện duyệt.
2. **US-08.2** · Triển khai submit, withdraw, reject có lý do, preview, publish và đánh dấu nổi bật.
3. **US-08.3** · Đổi pointer trong transaction, kiểm archive/restore, sitemap và audit.

**Acceptance Criteria**

- **AC1** · Gửi duyệt khóa snapshot; Admin xem hàng chờ, preview có quyền, từ chối có lý do hoặc publish khi đủ điều kiện; ghi audit.
- **AC2** · Bản public cũ không đổi khi nháp mới/chờ duyệt/bị từ chối; rút duyệt về nháp; archive gỡ public/sitemap; khôi phục về nháp.
- **AC3** · Guest truy cập preview bị chặn; Operator không publish; tour nổi bật chỉ hiển thị khi đã công bố.

**Truy vết nghiệp vụ** · TOUR-11/12/13; SYS-12; SYS-10; BR-01/02/08.  
**Ca kiểm thử liên kết** · FT-TOUR-03, FT-TOUR-04, FT-TOUR-08, FT-TOUR-09, FT-TOUR-10, FT-TOUR-11, FT-TOUR-12, FT-TOUR-13, FT-PORT-01, FT-PORT-03, FT-PORT-04, FT-PORT-05, FT-PORT-07, FT-POST-02, FT-SYS-05, FT-SYS-10, FT-SYS-12, API-037, API-038, API-039, API-040, API-041, API-042, API-043, API-044, API-045, API-053, API-054, API-055, API-056, API-057, API-058, API-059, API-060, API-068, API-069, API-070, API-071, API-072, API-073, API-074, API-075, API-076, API-121, DB-01, DB-02, DB-04, DB-05, DB-06, DB-07, DB-09, UAT-02.

<a id="us-09"></a>

### US-09 · Xem và tìm chương trình tour

**EP06 · Website công khai**. Feature “Khám phá tour”. P0 · 5 SP · To do.

**Phụ thuộc đầu vào** · US-08, US-03. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-09).

**Subtask**

1. **US-09.1** · Tạo query danh sách có phân trang và bộ lọc kết hợp.
2. **US-09.2** · Nối trang chủ, điểm đến, chi tiết slug và CTA với DTO live.
3. **US-09.3** · Kiểm empty/error, 404, metadata và ba kích thước màn hình.

**Acceptance Criteria**

- **AC1** · Trang chủ có thương hiệu, tour nổi bật, CTA; danh sách phân trang, tên, ảnh, thời lượng, giá nếu được phép.
- **AC2** · Tìm từ khóa, kết hợp bộ lọc danh mục/điểm đến/thời lượng; empty/error state; chi tiết slug hiển thị lịch trình, dịch vụ, CTA.
- **AC3** · Draft/archive không hiện, slug sai 404; canonical/metadata, responsive 360/768/1440 px, không trả trường nội bộ.

**Truy vết nghiệp vụ** · WEB-01/03/04/05/06/12; NFR-07/08/11; BR-07.  
**Ca kiểm thử liên kết** · FT-WEB-01, FT-WEB-02, FT-WEB-03, FT-WEB-04, FT-WEB-05, FT-WEB-06, FT-WEB-08, FT-WEB-09, FT-WEB-11, FT-TOUR-02, FT-TOUR-07, FT-TOUR-09, FT-TOUR-12, FT-TOUR-14, FT-PORT-04, FT-LEAD-09, FT-SYS-06, API-001, API-002, API-003, API-004, API-010, API-045, UAT-02.

<a id="us-10"></a>

### US-10 · Gửi yêu cầu tư vấn tour

**EP10 · Lead Generation**. Feature “Form tư vấn”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-09, US-03. **Người thực hiện đề xuất** · Bạn viết form, cặp ở transaction. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-10).

**Subtask**

1. **US-10.1** · Soạn form, notice và kiểm tra liên hệ ở server.
2. **US-10.2** · Nối anti-spam, actor scope, idempotency và nguồn tour đã public.
3. **US-10.3** · Ghi NEW/event/audit cùng commit, trả receipt, kiểm gửi lặp và lỗi DB.

**Acceptance Criteria**

- **AC1** · Form nhận tên, điện thoại hoặc email, nội dung, đồng ý xử lý dữ liệu; validate server và chống spam.
- **AC2** · Gắn tour ID hợp lệ nếu có, URL/nguồn được phép; lead trực tiếp vẫn lưu; idempotency chống gửi trùng.
- **AC3** · Chỉ báo thành công sau commit; lỗi giữ input; Hotline/Zalo đúng cấu hình; không tạo booking hoặc gọi AI công khai.

**Truy vết nghiệp vụ** · LEAD-01/03/09; WEB-11; BR-05; NFR-02/03.  
**Ca kiểm thử liên kết** · FT-WEB-11, FT-LEAD-01, FT-LEAD-02, FT-LEAD-03, FT-LEAD-07, API-011, API-012, API-122, API-123, API-124, API-125, DB-15, DB-16, UAT-05.

## Sprint 4

<a id="us-11"></a>

### US-11 · Nhập yêu cầu và sinh tour có cấu trúc

**EP07 · AI Tour Generator**. Feature “Sinh chương trình tour”. P0 · 5 SP · To do.

**Phụ thuộc đầu vào** · EN-02, US-06, US-07. **Người thực hiện đề xuất** · Cặp, bạn viết validator. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-11).

**Subtask**

1. **US-11.1** · Lập form, schema và giới hạn input.
2. **US-11.2** · Tạo context đã lọc, chọn prompt/version và adapter MOCK.
3. **US-11.3** · Kiểm ngày/giờ, dữ kiện chưa xác minh, cảnh báo và trả gợi ý.

**Acceptance Criteria**

- **AC1** · Form validate điểm đi/đến, ngày/đêm, số khách, ngân sách VND, loại tour, yêu cầu thêm; lỗi giữ input.
- **AC2** · Backend xây prompt có version, schema JSON và validate nghiệp vụ: tên/mô tả, ngày đúng số lượng, hoạt động giờ không chồng lấn, bữa ăn/lưu trú.
- **AC3** · Nguồn điểm đến đã cung cấp hoặc cảnh báo cần xác minh; không khẳng định giá, giờ mở cửa hay đã tổ chức; ngân sách chỉ là mục tiêu.

**Truy vết nghiệp vụ** · AI-01–05; AI-CTRL-01/05; BR-04.  
**Ca kiểm thử liên kết** · FT-AI-01, FT-AI-02, FT-AI-03, FT-AI-04, FT-AI-05, FT-AI-06, FT-AI-07, FT-AI-08, FT-AI-10, FT-AI-11, API-089, API-097, A01, A02, A03, A04, A05, A06, A07, A08, A09, CT-AI-CTRL-01, CT-AI-CTRL-05, UAT-01.

<a id="us-12"></a>

### US-12 · Sinh Team Building, Gala và dịch vụ

**EP07 · AI Tour Generator**. Feature “Sự kiện và dịch vụ”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-11. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-12).

**Subtask**

1. **US-12.1** · Chọn nhánh team building và gala theo input.
2. **US-12.2** · Dựng cấu trúc hoạt động, lịch, phương án dự phòng và dịch vụ.
3. **US-12.3** · Kiểm bốn tổ hợp có/không sự kiện, giữ ngân sách mục tiêu riêng.

**Acceptance Criteria**

- **AC1** · Nếu yêu cầu team building: chủ đề, thời lượng, đội/nhóm, hoạt động phù hợp, dự phòng; không yêu cầu thì không tự chèn.
- **AC2** · Nếu yêu cầu Gala: chủ đề, bố trí, thời lượng, kịch bản theo giờ; cảnh báo địa điểm/giá cần xác minh.
- **AC3** · Included/excluded và lưu ý tách rõ; không cam kết dịch vụ hoặc tính bảng chi phí/lợi nhuận.

**Truy vết nghiệp vụ** · AI-06/07/08; AI-CTRL-05; BR-04.  
**Ca kiểm thử liên kết** · FT-AI-01, FT-AI-02, FT-AI-03, FT-AI-04, FT-AI-05, FT-AI-06, FT-AI-07, FT-AI-08, API-089, A01, A02, A03, A04, A05, A06, A07, A08, A09, UAT-01.

<a id="us-13"></a>

### US-13 · Sửa và tạo lại từng phần rồi lưu tour

**EP07 · AI Tour Generator**. Feature “Hiệu chỉnh và lưu AI”. P0 · 5 SP · To do.

**Phụ thuộc đầu vào** · US-11, US-12, US-08. **Người thực hiện đề xuất** · Bạn viết diff, cặp ở apply. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-13).

**Subtask**

1. **US-13.1** · Hiển thị diff từng section, cho sửa, accept/reject.
2. **US-13.2** · Kiểm phiên bản nguồn và chỉ áp dụng section hợp lệ.
3. **US-13.3** · Lưu nháp đầu tiên với origin duy nhất, kiểm gửi lại và xung đột.

**Acceptance Criteria**

- **AC1** · Hiển thị kết quả dạng editor; có thể sửa hoặc bỏ phần gợi ý; regenerate ngày 2 tạo đề xuất, chỉ thay phần đã chấp nhận, ngày 1/3 giữ nguyên.
- **AC2** · Lưu thành đúng một tour DRAFT, gắn generation ID, dữ liệu đã sửa được giữ nguyên; retry không tạo trùng.
- **AC3** · Không xuất bản tự động; validate trước lưu, phát hiện xung đột revision; dùng quy trình duyệt chung.

**Truy vết nghiệp vụ** · AI-09/10/11; BR-04/08.  
**Ca kiểm thử liên kết** · FT-PORT-06, FT-POST-03, FT-AI-09, FT-AI-10, FT-AI-11, FT-AIP-02, FT-AIE-01, FT-AIE-02, FT-AIS-01, API-090, API-097, API-098, DB-13, DB-14, A10, A11, A12, CT-AI-CTRL-05, UAT-01.

<a id="us-14"></a>

### US-14 · Lịch sử, cấu hình và kiểm soát chi phí AI

**EP07 · AI Tour Generator**. Feature “Lịch sử và hạn mức”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-11, US-02. **Người thực hiện đề xuất** · Cặp, Agent viết phần giữ quota. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-14).

**Subtask**

1. **US-14.1** · Lưu generation, attempt, phiên bản và usage đã lọc.
2. **US-14.2** · Áp quota nguyên tử, giới hạn đồng thời, cấu hình Admin và audit.
3. **US-14.3** · Kiểm lịch sử theo scope và biểu diễn chi phí chưa biết.

**Acceptance Criteria**

- **AC1** · Lưu generation type, actor, provider/model, prompt/schema version, input/output cho phép, status/error, token nếu có; mở lại theo quyền.
- **AC2** · Admin cấu hình model, timeout, quota; API key ở backend secret; ghi audit; thống kê thành công/lỗi, chi phí không giả định khi thiếu.
- **AC3** · Chặn quota trước gọi, không gửi PII/secret/dữ liệu nhạy cảm; coi nội dung nguồn là dữ liệu, không thực thi chỉ dẫn nhúng.

**Truy vết nghiệp vụ** · AI-12; SYS-09/11; AI-CTRL-03/04; NFR-02/06.  
**Ca kiểm thử liên kết** · FT-AI-12, FT-MKT-01, FT-MKT-02, FT-MKT-03, FT-MKT-04, FT-MKT-05, FT-MKT-06, FT-MKT-07, FT-MKT-08, FT-SYS-09, FT-SYS-10, FT-SYS-11, API-088, API-091, API-095, API-096, API-105, API-106, API-107, API-108, API-109, API-110, API-121, CT-AI-CTRL-04.

<a id="us-15"></a>

### US-15 · Xử lý lỗi và an toàn đầu ra AI

**EP07 · AI Tour Generator**. Feature “Chế độ lỗi AI”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-11, US-14. **Người thực hiện đề xuất** · Cặp, bạn viết UI lỗi. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-15).

**Subtask**

1. **US-15.1** · Phân loại lỗi trước/sau dispatch và trạng thái UNKNOWN.
2. **US-15.2** · Giữ input, chặn gửi lặp, tra trạng thái và giới hạn retry.
3. **US-15.3** · Mô phỏng lỗi provider, schema, quota và xác nhận website/CMS thủ công còn dùng được.

**Acceptance Criteria**

- **AC1** · Hiển thị trạng thái xử lý, vô hiệu gửi lặp, hủy chờ nếu khả thi; timeout đề xuất 90 giây hoặc thấp hơn giới hạn hosting.
- **AC2** · Mock 429, timeout, JSON sai, model từ chối và prompt injection; giữ form/bản nháp, lỗi rõ ràng, tối đa 1 retry có kiểm soát.
- **AC3** · Không lưu tour lỗi, không lộ secret, không tự gọi công cụ đặt dịch vụ; CMS/manual và public vẫn hoạt động khi AI tắt.

**Truy vết nghiệp vụ** · AI-CTRL-01–05; NFR-06; NFR-03.  
**Ca kiểm thử liên kết** · FT-AI-01, FT-AI-02, FT-AI-03, FT-AI-04, FT-AI-05, FT-AI-06, FT-AI-07, FT-AI-08, FT-AI-09, FT-AI-12, FT-MKT-01, FT-MKT-02, FT-MKT-03, FT-MKT-04, FT-MKT-05, FT-MKT-06, FT-MKT-07, FT-MKT-08, API-088, API-089, API-090, API-091, API-096, DB-11, DB-12, A13, A14, A15, A16, CT-AI-CTRL-01, CT-AI-CTRL-02, CT-AI-CTRL-03, CT-AI-CTRL-04, CT-AI-CTRL-05, NF-NFR-06.

<a id="us-16"></a>

### US-16 · Đánh giá chất lượng AI Tour Generator

**EP07 · AI Tour Generator**. Feature “Đánh giá tour sinh ra”. P0 · 2 SP · To do.

**Phụ thuộc đầu vào** · US-12, US-13, US-15, EN-03. **Người thực hiện đề xuất** · Bạn chấm, Agent tập hợp kết quả. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-16).

**Subtask**

1. **US-16.1** · Lập scorecard A01–A16 với mode và phiên bản.
2. **US-16.2** · Chấm output thật theo rubric khi được bật LIVE, chạy guard bằng fixture.
3. **US-16.3** · Ghi lỗi, sửa và retest, demo case Đà Lạt cùng bằng chứng.

**Acceptance Criteria**

- **AC1** · Chạy A01–A16 của bộ đánh giá (16 case Tour Generator); log phiên bản, đầu vào, validation, rubric, latency, lỗi; phân biệt case mock và live. A17–A20 chạy sau khi có đủ AI Studio ở S5–S6.
- **AC2** · Case Đà Lạt đúng 3 ngày, 40 khách, ngân sách chỉ là mục tiêu, có team building và gala; cảnh báo nội dung cần xác minh.
- **AC3** · Đạt ngưỡng đề xuất tại mục 7; sửa và chạy lại lỗi P0/P1; lưu bằng chứng trước demo Sprint 4.

**Truy vết nghiệp vụ** · TC-04/05/06; AI-CTRL-01–05; TBD-06.  
**Ca kiểm thử liên kết** · FT-AI-01, FT-AI-02, FT-AI-03, FT-AI-04, FT-AI-05, FT-AI-06, FT-AI-07, FT-AI-08, API-089, A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, NF-NFR-06, UAT-01.

## Sprint 5

<a id="us-17"></a>

### US-17 · Quản lý journey và bài portfolio thực tế

**EP09 · Portfolio hành trình**. Feature “Hồ sơ chuyến đã tổ chức”. P1 · 5 SP · To do.

**Phụ thuộc đầu vào** · US-08, US-04, US-02. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-17).

**Subtask**

1. **US-17.1** · Tạo journey đã diễn ra và liên kết tour tùy chọn.
2. **US-17.2** · Quản lý album, dữ kiện đoàn, testimonial và consent.
3. **US-17.3** · Dùng lại quy trình duyệt, kiểm list/detail và thu hồi quyền ảnh/lời chứng.

**Acceptance Criteria**

- **AC1** · Tạo journey nháp với ngày đã diễn ra, địa điểm, hoạt động, tên đoàn/số khách; liên kết tour mẫu tùy chọn; nhiều journey/tour.
- **AC2** · Album, ảnh/chú thích/quyền sử dụng; tên đoàn, phản hồi chỉ hiển thị khi có xác nhận đồng ý; ảnh demo không gọi là thật.
- **AC3** · Duyệt/preview/publish/archive dùng workflow chung; public list/detail chỉ đọc bản công bố, slug sai 404.

**Truy vết nghiệp vụ** · PORT-01–05/07; WEB-07/08; BR-03/08.  
**Ca kiểm thử liên kết** · FT-WEB-01, FT-WEB-04, FT-WEB-07, FT-WEB-08, FT-TOUR-07, FT-PORT-01, FT-PORT-02, FT-PORT-03, FT-PORT-04, FT-PORT-05, FT-PORT-06, FT-PORT-07, FT-AIP-01, FT-AIP-02, FT-SYS-12, API-005, API-006, API-010, API-046, API-047, API-048, API-049, API-050, API-051, API-052, API-053, API-054, API-055, API-056, API-057, API-058, API-059, API-060, API-076, API-085, API-086, API-087, API-092, DB-19, UAT-04.

<a id="us-18"></a>

### US-18 · Quản lý và công bố bài viết

**EP11 · Blog & SEO**. Feature “Bài viết và cẩm nang”. P1 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-08, US-04. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-18).

**Subtask**

1. **US-18.1** · Tạo editor bài viết, danh mục, cover và rich text sạch.
2. **US-18.2** · Nối revision, preview và duyệt/gỡ bằng workflow chung.
3. **US-18.3** · Kiểm danh sách phân loại, chi tiết theo slug và metadata đã duyệt.

**Acceptance Criteria**

- **AC1** · Tạo/sửa bài nháp, danh mục, slug duy nhất, cover và metadata, rich text đã sanitize; tích hợp AI Editor/SEO do US-21 hoàn tất.
- **AC2** · Gửi duyệt, preview có quyền, Admin publish/gỡ; bản cũ còn hiển thị đến khi duyệt mới.
- **AC3** · Blog phân trang, phân loại, detail theo slug/404; không lộ draft, metadata đúng phiên bản công khai.

**Truy vết nghiệp vụ** · POST-01–03; WEB-09/10; BR-08; NFR-07.  
**Ca kiểm thử liên kết** · FT-WEB-04, FT-WEB-05, FT-WEB-06, FT-WEB-08, FT-WEB-09, FT-WEB-10, FT-TOUR-07, FT-PORT-04, FT-POST-01, FT-POST-02, FT-POST-03, FT-MKT-04, FT-SYS-12, API-002, API-007, API-008, API-010, API-061, API-062, API-063, API-064, API-065, API-066, API-067, API-068, API-069, API-070, API-071, API-072, API-073, API-074, API-075, API-076, API-104, UAT-04.

<a id="us-19"></a>

### US-19 · Tạo nội dung marketing đa kênh

**EP08 · AI Marketing & Content**. Feature “Nội dung theo kênh”. P1 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-14, US-15, US-08. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-19).

**Subtask**

1. **US-19.1** · Chọn revision có quyền, kênh, giọng văn và độ dài.
2. **US-19.2** · Sinh và kiểm bốn định dạng, đối chiếu sự kiện/giá với nguồn.
3. **US-19.3** · Sửa, copy, lưu marketing asset hoặc tạo nháp website đúng quyền.

**Acceptance Criteria**

- **AC1** · Chọn tour nguồn/phiên bản đúng quyền, kênh Facebook, Zalo, website hoặc video ngắn, giọng văn và độ dài.
- **AC2** · Facebook/Zalo có CTA tư vấn; website có title/description; video có phân cảnh/lời thoại/gợi ý hình; giữ dữ kiện, không bịa giá/ưu đãi.
- **AC3** · Cho sửa, regenerate, copy, lưu lịch sử; website chuyển nháp; không tự đăng mạng xã hội; lỗi giữ bản cũ.

**Truy vết nghiệp vụ** · MKT-01–09; AI-CTRL-01–05; BR-04.  
**Ca kiểm thử liên kết** · FT-AI-12, FT-MKT-01, FT-MKT-02, FT-MKT-03, FT-MKT-04, FT-MKT-05, FT-MKT-06, FT-MKT-07, FT-MKT-08, FT-MKT-09, API-091, API-095, API-099, API-100, API-101, API-102, API-103, API-104, A17, UAT-03.

<a id="us-20"></a>

### US-20 · AI viết bài hành trình thực tế

**EP08 · AI Marketing & Content**. Feature “Bài viết từ journey”. P1 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-17, US-14, US-15. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-20).

**Subtask**

1. **US-20.1** · Chọn journey và dữ kiện được phép gửi.
2. **US-20.2** · Sinh bài, chú thích và đánh dấu dữ kiện thiếu.
3. **US-20.3** · So sánh với nguồn, chỉ apply vào đúng journey DRAFT.

**Acceptance Criteria**

- **AC1** · Chọn journey có dữ liệu thật được phép, mô tả ảnh, số khách, phản hồi có nguồn; loại dữ liệu nhạy cảm trước gọi.
- **AC2** · Sinh tiêu đề, mở bài, hoạt động, tổng kết, chú thích; thiếu nguồn phải đánh dấu bổ sung; không tự tạo tên/số lượng/phản hồi.
- **AC3** · Sửa và lưu nháp; quyền công bố, xác nhận sử dụng ảnh và đồng ý công bố vẫn bắt buộc.

**Truy vết nghiệp vụ** · PORT-06; AIP-01/02; AI-CTRL-03/05; BR-03.  
**Ca kiểm thử liên kết** · FT-PORT-06, FT-POST-03, FT-AI-09, FT-AI-12, FT-MKT-08, FT-AIP-01, FT-AIP-02, FT-AIE-01, FT-AIE-02, FT-AIS-01, API-092, API-095, API-098, A18, CT-AI-CTRL-03, UAT-04.

<a id="us-21"></a>

### US-21 · AI chỉnh văn bản và SEO

**EP08 · AI Marketing & Content**. Feature “Chỉnh văn bản và metadata”. P1 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-19, US-18. **Người thực hiện đề xuất** · Bạn, Agent review thao tác trên HTML. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-21).

**Subtask**

1. **US-21.1** · Xây luồng chọn đoạn và preview đề xuất.
2. **US-21.2** · Apply đúng vùng/phiên bản, giữ số liệu, cho reject.
3. **US-21.3** · Sinh metadata, kiểm trùng slug và giữ quyền công bố ở Admin.

**Acceptance Criteria**

- **AC1** · Tích hợp vào trình soạn thảo tour/bài viết: chọn đoạn, viết lại/rút gọn/mở rộng/sửa chính tả/tối ưu SEO; preview, accept/reject giữ nguyên bản gốc.
- **AC2** · Giữ ngày, giá, địa danh, số lượng, phản hồi; thay đổi dữ kiện phải cảnh báo xác minh trước lưu.
- **AC3** · Tạo meta title, description, slug gợi ý, từ khóa, nội dung chia sẻ; cho sửa, backend chặn trùng slug; không tự publish.

**Truy vết nghiệp vụ** · AIE-01/02; AIS-01; POST-03; TOUR-14; AI-CTRL-01–05.  
**Ca kiểm thử liên kết** · FT-PORT-06, FT-POST-03, FT-AI-09, FT-AI-12, FT-MKT-08, FT-AIP-02, FT-AIE-01, FT-AIE-02, FT-AIS-01, API-093, API-094, API-095, API-098, A19, A20, UAT-03.

<a id="us-22"></a>

### US-22 · Yêu cầu tour riêng và theo dõi lead

**EP10 · Lead Generation**. Feature “Tiếp nhận và xử lý nhu cầu riêng”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-10, US-02. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-22).

**Subtask**

1. **US-22.1** · Lưu nhu cầu tour riêng, không kích hoạt AI.
2. **US-22.2** · Xây danh sách có lọc, chi tiết, ghi chú và badge NEW.
3. **US-22.3** · Kiểm ma trận chuyển trạng thái, lý do mở lại, rowVersion và audit.

**Acceptance Criteria**

- **AC1** · Custom-tour thêm điểm đi/đến, thời lượng, số khách, ngân sách, yêu cầu; lưu lead không tự gọi AI; validate.
- **AC2** · Operator/Admin xem chi tiết, phân trang, tìm kiếm/lọc trạng thái/ngày; cập nhật NEW, CONTACTED, CONSULTING, CONVERTED, CLOSED; đóng bất kỳ bước nào; lưu người xử lý.
- **AC3** · Ghi chú nội bộ có tác giả/thời gian, audit trạng thái, badge/số lead mới trong admin; Guest/Marketing không đọc lead.

**Truy vết nghiệp vụ** · LEAD-02/04/05/06/07; BR-05; NFR-02.  
**Ca kiểm thử liên kết** · FT-WEB-11, FT-LEAD-01, FT-LEAD-02, FT-LEAD-03, FT-LEAD-04, FT-LEAD-05, FT-LEAD-06, FT-LEAD-07, FT-SYS-05, FT-SYS-10, API-011, API-012, API-111, API-112, API-113, API-114, API-115, API-116, API-117, API-121, API-122, API-123, API-124, API-125, DB-17, DB-18, UAT-05.

<a id="us-23"></a>

### US-23 · Dashboard thống kê

**EP10 · Lead Generation**. Feature “Thống kê theo quyền”. P1 · 2 SP · To do.

**Phụ thuộc đầu vào** · US-22, US-17, US-18, US-14. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-23).

**Subtask**

1. **US-23.1** · Định nghĩa khoảng ngày/trạng thái cho từng chỉ số.
2. **US-23.2** · Viết truy vấn tổng hợp theo quyền, xử lý usage thiếu.
3. **US-23.3** · Đối chiếu với fixture đếm tay, phân biệt 0 và chưa biết.

**Acceptance Criteria**

- **AC1** · Thống kê tour, journey, post, lead, AI theo trạng thái/khoảng ngày; số liệu khớp DB, không đếm trùng; hiển thị trống đúng.
- **AC2** · Lead mới hiện sau commit; Operator chỉ xem dữ liệu lead được phép, Marketing không xem thống kê cá nhân nhạy cảm.
- **AC3** · AI usage/error/token nếu có; thiếu chi phí hiển thị chưa có dữ liệu; không cần biểu đồ phức tạp.

**Truy vết nghiệp vụ** · SYS-08; LEAD-08; SYS-11; LEAD-07.  
**Ca kiểm thử liên kết** · FT-LEAD-02, FT-LEAD-04, FT-LEAD-05, FT-LEAD-06, FT-LEAD-07, FT-LEAD-08, FT-SYS-05, FT-SYS-08, FT-SYS-11, API-110, API-111, API-112, API-113, API-114, API-115, API-116, API-120, UAT-05.

<a id="us-24"></a>

### US-24 · Hoàn thiện trang chủ, giới thiệu và liên hệ

**EP06 · Website công khai**. Feature “Điều hướng website”. P1 · 2 SP · To do.

**Phụ thuộc đầu vào** · US-03, US-09, US-17, US-18, US-22. **Người thực hiện đề xuất** · Bạn. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-24).

**Subtask**

1. **US-24.1** · Ghép trang chủ, about/contact, tour/journey/blog và custom-tour.
2. **US-24.2** · Hoàn thiện menu mobile, trạng thái rỗng/lỗi, CTA.
3. **US-24.3** · Kiểm tra keyboard, focus, nhãn, alt, ba viewport và quyền nội dung.

**Acceptance Criteria**

- **AC1** · Trang chủ liên kết tour/journey/blog công khai, giới thiệu, contact, custom-tour; nav/mobile menu hoạt động.
- **AC2** · Chỉ dùng dữ liệu thật được phép hoặc nội dung demo trên staging; CTA đúng form/hotline/Zalo; trạng thái tải/rỗng/lỗi rõ.
- **AC3** · Kiểm thử 360/768/1440 px, điều hướng bàn phím, focus, nhãn form, alt ảnh; không hiển thị phần nội bộ.

**Truy vết nghiệp vụ** · WEB-01/02/07–12; LEAD-09; NFR-08/11.  
**Ca kiểm thử liên kết** · FT-WEB-01, FT-WEB-02, FT-WEB-03, FT-WEB-04, FT-WEB-05, FT-WEB-06, FT-WEB-07, FT-WEB-08, FT-WEB-09, FT-WEB-10, FT-WEB-11, FT-WEB-12, FT-TOUR-02, FT-TOUR-09, FT-TOUR-12, FT-TOUR-14, FT-PORT-03, FT-PORT-05, FT-LEAD-09, FT-SYS-06, API-001, API-003, API-004, API-005, API-006, API-007, API-008, API-009.

## Sprint 6

<a id="us-25"></a>

### US-25 · Bảo mật và dữ liệu trước phát hành

**EP12 · Kiểm thử và phát hành**. Feature “Kiểm soát truy cập và PII”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-02, US-10, US-15, US-22. **Người thực hiện đề xuất** · Cặp, bạn giải thích và xác nhận policy. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-25).

**Subtask**

1. **US-25.1** · Rà policy từng role/đối tượng, phiên, CSRF và audit.
2. **US-25.2** · Kiểm tra phòng vệ đầu vào, upload và giới hạn tần suất bằng fixture.
3. **US-25.3** · Rà vòng đời PII, log, ẩn/xóa và quyết định có được mở lead thật.

**Acceptance Criteria**

- **AC1** · Test RBAC API/đối tượng, guest không đọc nháp/lead/generation raw; xác minh khóa Admin cuối, revoke token, HTTPS, CSRF nếu cookie.
- **AC2** · Test XSS/SQL injection, upload MIME giả, spam/rate limit; secret scan; log không chứa PII hoặc khóa.
- **AC3** · Có thông báo đồng ý, hạn chế truy cập, quy trình xóa/ẩn dữ liệu và retention được duyệt hoặc chặn lead thật; dữ liệu demo không dùng PII thật.

**Truy vết nghiệp vụ** · NFR-01/02/03; BR-01/06/07; SYS-10.  
**Ca kiểm thử liên kết** · FT-PORT-05, FT-SYS-10, API-087, API-117, API-121, API-122, API-123, API-124, API-125, DB-20, DB-24, CT-AI-CTRL-03, NF-NFR-01, NF-NFR-02, NF-NFR-03, UAT-06.

<a id="us-26"></a>

### US-26 · SEO, hiệu năng và khả dụng

**EP12 · Kiểm thử và phát hành**. Feature “SEO, tốc độ và tiếp cận”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · US-24, US-08, US-17, US-18. **Người thực hiện đề xuất** · Cặp, Agent dựng đo, bạn diễn giải. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-26).

**Subtask**

1. **US-26.1** · Đối chiếu HTML SSR, canonical, robots và sitemap sau publish/archive.
2. **US-26.2** · Đo LCP và tải API trên profile đã duyệt.
3. **US-26.3** · Kiểm bằng bàn phím và trình duyệt thật theo ma trận, lưu số đo.

**Acceptance Criteria**

- **AC1** · Sitemap/robots/canonical: chỉ URL published, admin/preview noindex; publish/unpublish cập nhật; SEO HTML đúng.
- **AC2** · Đo LCP mục tiêu ≤2,5s và API p95 ≤800ms, 20 người dùng đồng thời, lỗi <1% (không AI/upload); lưu cấu hình, kết quả, ngoại lệ.
- **AC3** · Kiểm tra keyboard/focus/contrast/alt, Chrome/Edge/Safari/Firefox nếu có môi trường kiểm thử; responsive 360/768/1440 px.

**Truy vết nghiệp vụ** · NFR-04/05/07/08/11; WEB-12.  
**Ca kiểm thử liên kết** · FT-TOUR-14, API-009, DB-26, NF-NFR-04, NF-NFR-05, NF-NFR-07, NF-NFR-08, NF-NFR-11, UAT-06.

<a id="us-27"></a>

### US-27 · Sao lưu, khôi phục và triển khai

**EP12 · Kiểm thử và phát hành**. Feature “Khôi phục và phát hành”. P0 · 3 SP · To do.

**Phụ thuộc đầu vào** · EN-04, US-25, US-26. **Người thực hiện đề xuất** · Cặp, Agent dựng runbook, bạn tự restore. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-27).

**Subtask**

1. **US-27.1** · Xác nhận CI, migration tương thích, plan thương mại và rollback.
2. **US-27.2** · Backup DB cùng ảnh/manifest rồi restore sang staging cô lập.
3. **US-27.3** · Đo RPO/RTO, chạy smoke và chờ quyết định triển khai.

**Acceptance Criteria**

- **AC1** · CI lint/test/build pass, migration và rollback plan, tách secret, HTTPS; chốt tên miền và điều khoản gói hosting thương mại.
- **AC2** · Backup CSDL hằng ngày, lưu 7 ngày đề xuất; ảnh có bản lưu/khôi phục; diễn tập restore staging, RPO ≤24h/RTO ≤8h mục tiêu.
- **AC3** · Smoke test sau deploy; nếu không đáp ứng chi phí/điều khoản hoặc chưa đủ dữ liệu thật, chỉ giữ staging/demo và ghi blocker.

**Truy vết nghiệp vụ** · NFR-09/10; TBD-05.  
**Ca kiểm thử liên kết** · API-126, API-127, API-128, DB-23, DB-25, DB-26, NF-NFR-09, NF-NFR-10, UAT-06.

<a id="us-28"></a>

### US-28 · Kiểm thử UAT và nghiệm thu

**EP12 · Kiểm thử và phát hành**. Feature “Nghiệm thu theo vai trò”. P0 · 5 SP · To do.

**Phụ thuộc đầu vào** · US-16, US-19, US-20, US-21, US-23, US-24, US-25, US-26, US-27. **Người thực hiện đề xuất** · Bạn nghiệm thu, Agent đối soát. [Bài tập và checkpoint](LEARNING-ROADMAP.md#us-28).

**Subtask**

1. **US-28.1** · Chốt release candidate, chạy 6 UAT bằng các tài khoản riêng.
2. **US-28.2** · Đối soát MUST, QUALITY, NFR, defect, retest và evidence.
3. **US-28.3** · Chủ dự án ký GO/NO-GO, ghi CR/ngoại lệ, bàn giao runbook.

**Acceptance Criteria**

- **AC1** · Chạy test theo từng ID SRS, luồng UC-01–06 dưới từng vai trò test; lưu ảnh/log, kết quả, lỗi và retest; chạy thêm 20 case AI.
- **AC2** · 100% MUST pass, không còn lỗi P0/P1, NFR đạt hoặc ngoại lệ được duyệt; nếu thiếu MUST thì release chỉ pilot có CR, không gọi MVP hoàn chỉnh.
- **AC3** · Chủ dự án ký UAT một mình, ghi ngày/build/CR/rủi ro; hướng dẫn vận hành, backup, rollback, bàn giao danh sách việc sau MVP.

**Truy vết nghiệp vụ** · TC-01–11; UC-01–06; TBD-06; NFR-01–11.  
**Ca kiểm thử liên kết** · UAT-01, UAT-02, UAT-03, UAT-04, UAT-05, UAT-06.

## Hai mục SHOULD ngoài 111 SP

- **OPT-01 · Email báo lead mới, 2 SP dự kiến.** Sau US-22 và cấu hình mail. AC đề xuất là gửi khi adapter đã cấu hình, thử lỗi mail vẫn còn đúng một lead đã commit. Badge nội bộ và email khôi phục mật khẩu thuộc phạm vi bắt buộc.
- **OPT-02 · Video journey qua URL đã xác minh, 1 SP dự kiến.** Sau US-17. AC đề xuất là chỉ hiển thị URL hợp lệ có quyền, kiểm tra khi quyền được rút. Nội dung là liên kết video.

Hai mục này chỉ đưa vào kế hoạch học và giao việc nếu bạn duyệt kéo vào Sprint.
