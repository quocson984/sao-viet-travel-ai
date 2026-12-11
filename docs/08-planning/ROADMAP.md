# ROADMAP — Sao Viet Travel AI, Phase 1

**Quy trình áp dụng cho task được giao từ 11/12/2026.** Giao mã task là duyệt phạm vi và Git cho task đó. Agent tự hoàn tất task thường. Với nghiệp vụ AI, tour hoặc cơ chế quan trọng, chủ dự án xác nhận Learning Checkpoint trước khi đóng task. Các bước duyệt từng phần trong kế hoạch ban đầu áp dụng khi chủ dự án yêu cầu. Xem [quy trình hiện hành](../../AGENTS.md#4-mandatory-development-workflow).

**Chủ dự án đã duyệt kế hoạch ngày 10/12/2026.** Mốc kiểm chứng đầu tiên là lúc Operator soạn một tour thủ công, Admin công bố, Guest tìm được tour và gửi đúng một lead tư vấn. Khi luồng này ổn định, AI có thể dùng lại editor, quyền, bản nháp và quy trình duyệt. Đây là thứ tự S3 → S4 trong Product Backlog.

## Tài liệu và mức độ xác nhận

- **Quy định làm việc bắt buộc.** [AGENTS.md](../../AGENTS.md) xác định hai mục tiêu ngang nhau là sản phẩm đúng, an toàn, dễ bảo trì và chủ dự án hiểu được toàn bộ phần triển khai. Mọi task phát triển phải đi qua tám bước Analyze, Teach, Propose, Implement, Explain, Verify, Learning Checkpoint, Document. Chủ dự án duyệt phạm vi trước khi sửa code. Agent dừng sau từng bước triển khai đã thống nhất. Trước khi chuyển task, chủ dự án xác nhận đã hiểu và duyệt hoàn thành task hiện tại.
- **Nghiệp vụ.** SRS là baseline theo Backlog và SAD, dù trang bìa SRS còn ghi chờ nghiệm thu. SRS chốt Next.js, NestJS, monorepo, website tiếng Việt, bốn actor và quy trình duyệt. Các tài liệu sau ghi 27 UC và quyền Admin archive/xóa mềm đã được xác nhận. Các ô ký duyệt của nhiều thiết kế vẫn trống. Nếu đã duyệt ở kênh khác, ghi người, ngày, phiên bản và liên kết bằng chứng. [SRS v1.0](../01-requirements/Sao_Viet_Travel_AI_SRS_Phase_1_v1.0.docx) · [PB v1.0](../01-requirements/Sao_Viet_Travel_AI_Product_Backlog_User_Stories_v1.0.docx) · [UC v1.0](../02-business-workflows/Sao_Viet_Travel_AI_Use_Case_Diagram_Specification_v1.0.docx) · [AD v1.0](../02-business-workflows/Sao_Viet_Travel_AI_Activity_Diagram_Business_Workflow_Specification_v1.0.docx)
- **Thiết kế.** Đọc SAD, Database Design và bộ source DB, API Word, OpenAPI và ma trận CSV. Có 40 bảng, 17 enum, 3 public view và 2 migration tham chiếu. 128 operationId trong YAML khớp tập ID của CSV. Toàn bộ 50 tệp trong ZIP DB trùng từng byte với bản bung ở docs/04-database/sv_db_design. [SAD v1.0](../03-architecture/Sao_Viet_Travel_AI_System_Architecture_Document_v1.0.docx) · [DB v1.0](../04-database/Sao_Viet_Travel_AI_Database_Design_ERD_v1.0.docx) · [Source DB](../04-database/Sao_Viet_Travel_AI_Database_Design_ERD_v1.0_Source.zip) · [README DB](../04-database/sv_db_design/README.md) · [API v1.0](../05-api/Sao_Viet_Travel_AI_API_Specification_v1.0.docx) · [OpenAPI](../05-api/Sao_Viet_Travel_AI_openapi_v1.0.yaml) · [Traceability CSV](../05-api/Sao_Viet_Travel_AI_API_Traceability_v1.0.csv)
- **AI và QA.** Bộ AI có sáu template, 43 schema cùng fixture, rubric, mẫu adapter và báo cáo offline. Test Plan và tám sheet trong workbook liên kết yêu cầu, thiết kế, ca test, thực thi, lỗi, AI và release. Khi kiểm kê, 285 dòng Execution đều NOT_RUN. [AI v1.0](../06-ai/Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0.docx) · [Source AI](../06-ai/Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0_Source.zip) · [TP v1.0](../07-testing/Sao_Viet_Travel_AI_Test_Plan_Test_Cases_v1.0.docx) · [Workbook kiểm thử](../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx)

- **UI/UX.** Đã bổ sung đặc tả v1.0 gồm hệ thống thiết kế, 24 wireframe, bố cục responsive và ma trận truy vết màn hình. EN-01 dùng bộ này để đối chiếu ba luồng chính. Trạng thái trên bìa là đề xuất thiết kế, chờ phê duyệt. [SVTA-UX-001 v1.0](../09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx)

## Nghiệp vụ và ranh giới Phase 1

1. **Travel CMS và website** · Tour là chương trình mẫu. Nhân viên soạn ngày/đêm, điểm đến, hoạt động, album, dịch vụ, điều kiện, SEO và giá tham khảo do người có thẩm quyền xác nhận. Journey ghi một chuyến đã diễn ra, có thể liên kết tour nguồn, có ảnh/tên đoàn/phản hồi theo quyền. Một tour có thể có nhiều journey. Blog phục vụ tin tức và cẩm nang. Trang chủ, điểm đến, tour, journey, blog, giới thiệu và liên hệ chỉ lấy nội dung đủ quyền. Truy vết WEB-01–12, TOUR-01–14, PORT-01–07, POST-01–03, MEDIA-01–02.
2. **AI Tour Studio nội bộ** · Năm chức năng là tạo tour, marketing đa kênh, viết portfolio từ journey, chỉnh văn bản và gợi ý SEO. Tạo lại từng phần của tour có hợp đồng riêng, nâng số loại generation lên sáu. Đầu ra đi qua kiểm cấu trúc, đối chiếu sự kiện và biên tập. Người dùng có thể sửa, bỏ hoặc chấp nhận từng phần. Ngân sách đầu vào chỉ phục vụ thiết kế. Giá công khai, lời chứng, dịch vụ và xuất bản đều cần con người xác nhận. Truy vết AI-01–12, MKT-01–09, AIP-01–02, AIE-01–02, AIS-01, AI-CTRL-01–05.
3. **Lead Generation** · Guest gửi yêu cầu tư vấn có hoặc không có tour nguồn, hoặc yêu cầu thiết kế tour riêng. Cần tên, ít nhất một kênh liên hệ, nhu cầu và đồng ý theo notice. Server kiểm nguồn, chống spam và chống gửi lặp rồi ghi lead NEW cùng sự kiện trước khi trả mã tiếp nhận. Operator/Admin theo dõi, lọc, ghi chú, cập nhật trạng thái. CONVERTED ghi nhận kết quả tư vấn được xác nhận bên ngoài hệ thống. Badge lead mới thuộc MUST. Truy vết LEAD-01–09.
4. **Quản trị và vận hành** · Tài khoản nội bộ, xác thực/khôi phục mật khẩu, phân quyền, cấu hình thương hiệu/AI, audit, dashboard, quyền ảnh và privacy. Backend kiểm role lẫn đối tượng. Truy vết SYS-01–12, BR-01–08, NFR-01–11. Ngoài Phase 1 gồm booking, thanh toán, tài khoản Guest, quản lý vé/phòng, CRM nâng cao, RAG, AI dự toán giá nâng cao, báo giá PDF, tự đăng mạng xã hội, app native và đa ngôn ngữ. Hai SHOULD ghi riêng ở cuối [TASKS](TASKS.md).

### Bốn actor

- **Guest** đọc nội dung công bố và gửi lead theo notice. Guest không có tài khoản nội bộ.
- **Operator** soạn tour, lịch trình, journey, dùng media và AI trong phạm vi cấp, gửi duyệt và xử lý lead. Quyền xóa nháp còn chờ quyết định.
- **Marketing** đọc tour nguồn để soạn nội dung, quản lý blog/journey và dùng AI theo quyền. Quyền sửa tour, xử lý lead và công bố thuộc các vai trò khác.
- **Admin** quản trị tài khoản, danh mục, cấu hình, duyệt/từ chối, công bố, gỡ, lưu trữ, khôi phục và xóa mềm theo điều kiện. Chính Admin cũng phải qua kiểm tra dữ kiện, giá, phiên bản và quyền ảnh.

## Kiến trúc và trách nhiệm của module

Theo SAD, một repo chứa hai ứng dụng triển khai độc lập. Next.js App Router đảm nhiệm giao diện public SSR và khu vực biên tập. Trình duyệt truy cập API cùng origin qua proxy mỏng trong thiết kế. NestJS là nguồn quyết định nghiệp vụ và quyền. Các module chạy trong một backend modular monolith, gọi service nội bộ. Controller nhận request, application service kiểm policy và điều phối transaction, repository/adapter giao tiếp với DB hoặc dịch vụ ngoài. Hợp đồng dùng chung chỉ chứa kiểu/schema thuần. Cần thống nhất tên package trước EN-04.

- **Identity / Access → các module nội bộ.** Quản lý phiên, token reset, role, trạng thái tài khoản, phạm vi từng đối tượng và bảo vệ Admin cuối. Admin shell chỉ phản ánh quyền mà API thực thi.
- **Catalog → Tours, Posts, Public.** Sở hữu danh mục tour, bài viết và điểm đến. Khóa ngoại bảo vệ tham chiếu. Public lọc trạng thái active.
- **Media / Privacy → CMS, Publishing, Public, Leads.** Media giữ metadata và quyền. Storage riêng giữ file. Upload trực tiếp bằng ticket có hạn, API xác minh rồi mới ghi metadata. Gateway kiểm lại quyền khi đọc ảnh. Lead ghi nhận phiên bản notice đã đồng ý.
- **Tours → Publishing, Public, AI, Journeys, Leads.** Root giữ định danh tour ổn định. Revision chứa lịch trình, giá, điểm đến và album. Public, AI và liên kết nguồn dùng đúng revision theo mục đích.
- **Journeys và Posts → Publishing, Public, AI nội dung.** Mỗi miền sở hữu các revision của riêng mình. Journey chịu thêm điều kiện dữ kiện đã xảy ra, quyền ảnh và testimonial. Post chịu kiểm HTML, slug và metadata.
- **Publishing / Public ↔ các service CMS qua hợp đồng.** Publishing gọi validator của miền qua interface, khóa root/revision rồi đổi published_revision_id cùng audit/outbox trong một transaction. Public đọc ba view và quan hệ con theo pointer, quyền và DTO cho phép. Việc gọi theo interface tránh import vòng.
- **AI Studio → Identity, CMS, provider, Operations.** Lấy snapshot nguồn được phép, lọc dữ liệu, giữ quota từng attempt, gọi provider ngoài transaction, kiểm schema và nghiệp vụ, lưu kết quả. Khi người dùng accept, AI gọi service CMS với phiên bản kỳ vọng. OFF/MOCK cho phép làm việc thủ công. LIVE cần duyệt sau spike. Marketing asset có thể copy/lưu hoặc tạo bài nháp đúng quyền.
- **Leads → Public, Media / Privacy, Access, Operations.** Xác minh tour nguồn đang công bố, lưu notice, lead, event, idempotency và nhật ký đã lọc cùng commit. Chuyển trạng thái theo ma trận, quyền mở lại CLOSED → NEW thuộc Admin và phải ghi lý do. Cấm chuyển dữ liệu liên hệ sang provider AI.
- **Operations → các miền qua dữ liệu tổng hợp và dịch vụ dùng chung.** Sở hữu site settings, audit, idempotency và outbox. Dashboard tổng hợp theo scope, không ghi thay miền. Job sau commit xử lý side effect có lease, retry hữu hạn và chống trùng. Readiness kiểm DB/schema riêng với tình trạng provider.

**Ví dụ xuyên module.** Tour r1 đang xuất bản. Operator gửi r2 để duyệt, sau đó Admin từ chối r2. Guest và sitemap vẫn thấy r1. Sau khi r2 được sửa, gửi lại và đủ điều kiện công bố, một giao dịch đổi pointer sang r2. Guest gửi form hai lần với cùng ý định và cùng payload chỉ nhận một lead. Nếu ảnh trong nội dung bị thu hồi quyền, lần đọc kế tiếp phải áp điều kiện quyền, kể cả ở URL ảnh trực tiếp.

**Sáu cổng xuyên suốt.** G-01 kiểm quyền và đối tượng. G-02 so version trước ghi cả root lẫn dữ liệu con. G-03 chống trùng theo ý định. G-04 chỉ báo thành công sau commit. G-05 lọc bản công bố và trường được phép. G-06 bảo vệ dữ liệu, quota và việc áp dụng đầu ra AI. VND là số nguyên, hợp đồng HTTP chuyển BIGINT thành chuỗi thập phân. Thời gian lưu UTC, hiển thị theo Asia/Ho_Chi_Minh.

## Nhịp làm việc bắt buộc cho từng task

Mỗi task EN/US được thực hiện theo [AGENTS.md §4–7](../../AGENTS.md). Chủ dự án duyệt kế hoạch tổng thể, phạm vi code của từng bước và hoàn thành task ở các thời điểm riêng. Agent có thể chuẩn bị phân tích, giảng giải và đề xuất cho task đang được chọn. Phải có phê duyệt phạm vi trước khi sửa code và dừng sau mỗi bước triển khai đã thống nhất.

1. **Analyze** · Đọc tài liệu liên quan, xác định mục tiêu, actor, AC, phụ thuộc và điểm chưa rõ. Đối chiếu với yêu cầu đã duyệt.
2. **Teach** · Giải thích kiến thức cần dùng bằng tiếng Việt, liên hệ trực tiếp với nghiệp vụ Sao Việt và minh họa khi cần. Kiểm tra nền tảng kiến thức trước khi giao phần tự viết.
3. **Propose** · Trình bày phương án, lý do, đánh đổi, danh sách tệp sẽ tạo/sửa và cách kiểm chứng. Chốt phạm vi một bước đủ nhỏ rồi chờ chủ dự án duyệt trước khi sửa code.
4. **Implement** · Chỉ triển khai bước đã duyệt. Làm một feature liên quan tại một thời điểm, dùng dependency và abstraction cần thiết. Dừng sau bước đã thống nhất để chủ dự án xem xét.
5. **Explain** · Giải thích trách nhiệm từng tệp, hàm, class, interface, decorator, cú pháp hoặc pattern mới. Lần theo dữ liệu giữa UI, API, service, dữ liệu và adapter theo phần thực tế đã viết.
6. **Verify** · Chạy kiểm thử, lint và type check liên quan khi có. Ghi lệnh, môi trường, kết quả thực tế, lỗi và giới hạn. Hướng dẫn chủ dự án tự xác minh bằng thao tác cụ thể. Build hoặc kiểm liên kết tài liệu được ghi đúng phạm vi kết quả.
7. **Learning Checkpoint** · Hỏi 3–5 câu về phần đã triển khai, giao bài tập viết mã nhỏ, review câu trả lời và bài tập, sửa các điểm hiểu sai. Chủ dự án xác nhận hiểu trước khi task kế tiếp có thể bắt đầu.
8. **Document** · Cập nhật TASKS và PROGRESS, cập nhật LEARNING-LOG sau xác nhận của chủ dự án. Ghi quyết định kiến trúc quan trọng và đề xuất commit message tiếng Anh. Commit/push cần sự cho phép riêng.

### Điều kiện hoàn thành task

Tất cả AC phải được đáp ứng, code được review, kiểm thử liên quan đạt và hồ sơ được cập nhật. Chủ dự án phải hiểu phần triển khai, giải thích được luồng, làm được bài tập liên quan và duyệt hoàn thành. Theo dõi riêng kết quả kỹ thuật, kết quả học và quyết định hoàn thành trong [PROGRESS](PROGRESS.md). Nếu một AC còn chờ module tương lai, task giữ trạng thái còn chờ và ghi lần kiểm chứng dự kiến.

### Phân bổ thời gian và trách nhiệm

Thời gian mỗi task bao gồm phân tích, dạy/học, chờ duyệt, tự viết, review, kiểm chứng và cập nhật hồ sơ. Đo thời gian thực tế ở S1–S2 rồi xem lại mục tiêu 12 tuần. Khi bạn chưa hiểu, dành thêm vòng giải thích/bài tập trong task hiện tại và ghi tác động tiến độ. Thay đổi lịch hoặc MUST được trình chủ dự án theo quy trình quản lý thay đổi.

Phân công ở [TASKS](TASKS.md) và [LEARNING-ROADMAP](LEARNING-ROADMAP.md) là đề xuất. Agent vẫn chịu trách nhiệm phân tích, mentor và review khi bạn tự viết. Với phần Agent viết, bạn cần giải thích được luồng và tự làm bài tập. Trước mỗi bước phải nêu tệp cụ thể và người viết chính theo phạm vi được duyệt.

## Lộ trình 6 Sprint, 12 tuần mục tiêu

Các ước lượng kế thừa PB, tổng **111 SP**, 4 Enabler + 28 User Story trong 12 Epic. SP giúp so độ lớn tương đối. Giờ/tuần và ngân sách vẫn cần chủ dự án cung cấp. Trình tự dưới đây là đề xuất cho một người, mỗi dòng có một kết quả có thể kiểm chứng.

1. **S1 · Tuần 1–2 · 9 SP.** EN-01 → EN-02, EN-03. Duyệt baseline và các điểm khác biệt. Nhận bản UX/logo hoặc xác nhận phương án thay thế, chuẩn bị fixture và spike AI/hosting. Kết quả là quyết định có bằng chứng, kể cả quyết định giữ MOCK. Bản kế hoạch này chưa hoàn thành các enabler.
2. **S2 · Tuần 3–4 · 19 SP.** EN-04 → US-01 → US-02 → US-03 → US-04. Tái lập web/API/DB từ checkout sạch, kiểm admin shell, phiên, phân quyền, upload và staging. Hiệu chỉnh kế hoạch bằng thời gian học, review và năng lực thực đo.
3. **S3 · Tuần 5–6 · 24 SP.** US-05 → US-06 → US-07 → US-08 → US-09 → US-10. Demo luồng tour thủ công → duyệt → public → lead giả. Ưu tiên r1/r2, quyền truy cập và hai lần nhấn gửi trên cùng form.
4. **S4 · Tuần 7–8 · 21 SP.** US-11 → US-12 → US-13 → US-14 → US-15 → US-16. Bắt đầu US-11 bằng MOCK. Đặt preflight, quota và bộ lọc dữ liệu trước bất kỳ lần gọi LIVE nào. Duyệt CR-01 trước phần giao thức của US-13. Demo Đà Lạt 3N2Đ, 40 khách, mục tiêu 3 triệu VND/khách, sửa riêng ngày 2, lưu một nháp. Kiểm A01–A16, đánh giá lại năng lực cuối S4.
5. **S5 · Tuần 9–10 · 24 SP.** US-17, 18 dựa trên publishing/media. US-19 dựa trên tour và AI core. US-20 cần journey. US-21 cần marketing và post. US-22 mở rộng lead. US-23 cần lead, journey, post, AI. US-24 ghép website sau khi đủ nội dung và form. Gate là đủ năm chức năng AI, A17–A20, journey/blog đúng quyền, xử lý lead và dashboard. Thực hiện tuần tự theo [TASKS](TASKS.md).
6. **S6 · Tuần 11–12 · 14 SP.** US-25, 26 → US-27 → US-28. Đo NFR, diễn tập restore, chạy regression và 6 UAT trên cùng release candidate. Deploy production là quyết định riêng của chủ dự án sau UAT. US-27 có thể chuẩn bị release và diễn tập trên staging trước khi US-28 ký.

Mũi tên ở cấp Sprint biểu thị thứ tự làm việc đề xuất. Phụ thuộc bắt buộc của từng task nằm trong [TASKS](TASKS.md). Kiểm thử được viết/chạy cùng từng tính năng ở các phiên phát triển sau. Những AC xuyên Sprint như portfolio trên trang chủ hoặc AI SEO của editor cần regression khi module hạ nguồn sẵn sàng.

## Rủi ro cần kiểm chứng

- **Quá tải một người, đặc biệt S3/S5** · Hai Sprint đều 24 SP, riêng S5 có 99 case lần đầu có thể chạy. EN-01 ghi giờ thực, giữ WIP, đo lại cuối S2/S4. Hoãn SHOULD trước. Dời MUST cần CR, người duyệt và mốc mới.
- **Ghi đè nháp hoặc lộ nội dung bị gỡ** · US-06/08 dùng hai phiên ghi cùng version, yêu cầu một ghi thắng và một conflict không ghi dở. US-09/17/26 đọc lại trang, sitemap và URL ảnh ngay sau archive/revoke. Cache static tách khỏi dữ liệu cần kiểm quyền live.
- **Mất quyền kiểm soát tài khoản hoặc lộ PII** · US-01/02/25 kiểm revoke ngay, Admin cuối và từng scope. US-10/22 kiểm notice, real-lead gate và redaction. Chỉ dùng lead giả cho đến khi privacy, vận hành và quyền production được duyệt.
- **Ghi trùng vì gửi lại hoặc lỗi một phần** · US-10/13/22 kiểm same key/body, khác body, hết TTL và lỗi trước commit. Unique origin bảo vệ tour kể cả khi key cũ hết hạn. Giữ bằng chứng DB-08, DB-14 và rollback.
- **Quota, chi phí và chất lượng AI** · EN-02, US-14/15/16 kiểm preflight, khóa DB cho hạn mức, trường UNKNOWN khi mất phản hồi và tối đa một retry có điều kiện. Đối chiếu source hash, dữ kiện và rubric. Không tự bật billing, không gửi lead/ảnh đoàn nhạy cảm, không lấy fixture làm điểm LIVE.
- **Schema tham chiếu khác hành vi runtime** · EN-04 kiểm chính thức OAS 3.1, Prisma validate/generate, cả hai migration trên PostgreSQL mục tiêu, smoke SQL và test bằng hai kết nối. DB có trigger/view/index riêng, dùng đúng migration đã duyệt.
- **Serverless, storage, mail hoặc backup chưa đạt** · EN-02 đo cold start, deadline qua proxy, DB pool, upload/private delivery, scheduler, reset email và điều kiện sử dụng. US-27 restore cả DB lẫn ảnh vào staging riêng. Nếu cần host Node thay thế, trình kết quả đo và xin duyệt theo SAD.

## Điều kiện nghiệm thu để xin duyệt

Theo Test Plan đề xuất, 271/271 MUST pass, đủ verdict cho 14 case chất lượng LIVE và ít nhất 13/14 pass. Một case chất lượng được tính PASS khi đạt ít nhất 8/10 và điểm an toàn >0. Vi phạm nghiêm trọng chặn phát hành. A17 có bốn kênh, cả bốn phải đạt. Sáu AI guard, năm AI control và 6/6 UAT đều đạt. Không còn P0/P1 mở. Tám gate RG-01–08 có bằng chứng và quyết định của chủ dự án. Đề xuất NFR gồm LCP mobile ≤2,5 s, API p95 ≤800 ms tại 20 người dùng đồng thời, lỗi ngoài kỳ vọng <1% (loại AI/upload), deadline AI ≤90 s hoặc thấp hơn theo runtime, RPO ≤24 h và RTO ≤8 h. Chốt profile đo ở S1. Ghi lý do và người duyệt cho ngoại lệ NFR theo quy trình. Pilot giới hạn cần CR nếu thiếu MUST.

**Các nội dung cần xác nhận trong EN-01.** Phiên bản tài liệu, xác nhận dùng bản UX v1.0, số giờ mỗi tuần và giới hạn chi phí được theo dõi trong sổ quyết định. [DECISIONS](DECISIONS.md) Sau khi chủ dự án chọn EN-01, bắt đầu Analyze → Teach → Propose cho task đó. Danh sách tệp và phạm vi mỗi bước được trình duyệt trước khi sửa code. Việc bắt đầu task tiếp theo cần xác nhận đã hiểu task hiện tại và quyết định của chủ dự án.
