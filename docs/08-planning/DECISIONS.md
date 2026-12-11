# DECISIONS — Sổ quyết định và điểm cần làm rõ

**Cập nhật ngày 10/12/2026.** Các trạng thái dưới đây ghi theo bằng chứng trong repo. Chủ dự án là người duyệt. Ngày lập tài liệu không tự động là ngày ký duyệt. Khi có xác nhận ở kênh khác, bổ sung phiên bản, người duyệt, ngày và bằng chứng trước khi đổi trạng thái.

## Phê duyệt kế hoạch Phase 1

Ngày 10/12/2026, chủ dự án xác nhận duyệt kế hoạch trong cuộc trao đổi về commit và push. Quyết định áp dụng cho kế hoạch tổng thể. Các thiết kế và CR đang mở tiếp tục được theo dõi theo từng mục bên dưới.

## Các quyết định đã có căn cứ

- **Nền tảng và phạm vi.** Next.js cho web/admin, NestJS cho REST API, monorepo, bốn actor, ba trụ cột và kiểm duyệt trước công bố. Website tiếng Việt. Giá tham khảo do người có quyền xác minh. Guest không cần tài khoản. Nguồn SRS §2–3, BR-01/04/07/08 và hướng dẫn repo.
- **Nghiệp vụ phát hành.** Chỉ Admin duyệt/công bố/gỡ và archive/xóa mềm. R1 còn live khi R2 đang soạn, chờ duyệt hoặc bị từ chối. Portfolio cần dữ kiện đã diễn ra và quyền sử dụng. SRS, UC và AD ghi nhận 27 UC, một chủ dự án kiêm Developer/QA/người duyệt. Mốc 6 Sprint/12 tuần là mục tiêu. Backlog quy ước 111 SP sơ bộ.
- **Quy trình làm việc bắt buộc.** [AGENTS.md §4–7](../../AGENTS.md) yêu cầu Analyze → Teach → Propose → chờ chủ dự án duyệt trước khi sửa code → Implement theo từng bước đã thống nhất → Explain → Verify → Learning Checkpoint → Document. Giải thích kỹ thuật bằng tiếng Việt, dùng tiếng Anh cho code, identifier và commit message. Sau mỗi bước triển khai phải dừng. Chủ dự án xác nhận hiểu trước khi chuyển task, duyệt hoàn thành sau khi đủ DoD và cấp phép riêng cho commit/push. Quy định này có hiệu lực hiện tại.

## Thiết kế có sẵn, cần bảo toàn và đối chiếu trạng thái duyệt

- SAD ADR-01 mô tả backend modular monolith, hai ứng dụng cùng repo. Stack/monorepo đã xác nhận. SAD còn mang trạng thái “đề xuất thiết kế”. Kế hoạch dùng ranh giới module này và yêu cầu ghi nhận bằng chứng duyệt chi tiết trước EN-04.
- SAD ADR-02–04 đề xuất PostgreSQL 17 + Prisma 7.x + SQL riêng, proxy cùng origin với cookie/CSRF và SSR theo live pointer. DD-01–09 nêu root/revision, slug, media, quota, outbox. Chốt patch và kiểm hai migration bằng runtime.
- SAD ADR-05–08 đề xuất một adapter AI live và mock, storage riêng với upload ký, thử hai project Vercel với phương án Node host, DB outbox có lease và rate limiter dùng chung. EN-02 thu bằng chứng runtime, quota, quyền sử dụng, chi phí rồi mới chọn nhà cung cấp.
- API dùng OpenAPI 3.1, 106 path, 128 operation, 209 schema. AI design có 6 loại generation và đề xuất OFF/MOCK/LIVE. Có điều kiện riêng cho LIVE, lead thật và production. Test Plan và workbook có cổng phát hành riêng. Giữ nguyên các hợp đồng tham chiếu đến khi chủ dự án quyết định khác.

## Điểm cần quyết định và tác động

1. **Bằng chứng baseline · EN-01.** Bìa SRS ghi chờ nghiệm thu, PB và SAD ghi SRS đã duyệt. Các bìa PB, UC, AD, DB, SAD, API, AI, TP ghi đề xuất/chờ xác nhận ở những mức khác nhau. Đề nghị gắn bản xác nhận cho từng phiên bản. Tiếp tục dùng SRS làm baseline nghiệp vụ theo tài liệu hạ nguồn. Không bắt buộc ký lại quyết định đã có bằng chứng.
2. **Nguồn UX và tài sản thương hiệu · EN-01/03, US-03/24.** Đã tìm thấy đặc tả mà API, AI và Test Plan viện dẫn. Tệp có 24 wireframe và ma trận truy vết màn hình. Chủ dự án xác nhận dùng SVTA-UX-001 v1.0 cho Phase 1 ngày 10/12/2026. Ngày 11/12/2026, chủ dự án cung cấp PDF logo gốc và duyệt riêng EN-03.1. Đã lưu PDF vào nhóm thương hiệu, xuất PNG và ghi nguồn/quyền trong hồ sơ. Project Development Plan được SRS viện dẫn còn chờ bổ sung. Ảnh tour, giá, Hotline/Zalo và nội dung thật cần xác nhận nguồn và quyền sử dụng. [SVTA-UX-001 v1.0](../09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx) · [Hồ sơ EN-03.1](EN-03-BASELINE.md)
3. **Bố cục package · EN-04.** PB AC1 dùng packages/shared, SAD §6 tách packages/contracts và packages/config. Chọn cách đặt package và đồng bộ PB/SAD sau duyệt. Giữ hợp đồng thuần, Prisma/secret ở backend trong cả hai cách.
4. **CR-01 / DB-14 · US-13, US-28.** Gửi cùng key/cùng payload phải replay receipt. Nếu dùng key mới cho một generation đã tạo tour, DB plan yêu cầu giữ đúng một tour và trả ID cũ, Test Plan mô tả phương án API 409 kèm ID cũ khi có quyền. Cần duyệt mã HTTP, mã lỗi, quyền xem ID và schema receipt/error. Đề xuất theo API là 409 có tham chiếu được phép. Trước quyết định, có thể kiểm tính duy nhất của origin. Phần giao thức DB-14 còn chờ. Sau duyệt cập nhật YAML, CSV/test và DB plan nhất quán.
5. **DB-07 / DD-04 · US-08, US-17/18.** Khi archive rồi restore, DB-07 mô tả clone lịch sử thành DRAFT, API xét dùng/reopen working revision đang tồn tại. Nếu không có bản làm việc thì clone là luồng rõ. Nếu có, đề nghị duyệt cách giữ nội dung đang sửa, xử lý từng trạng thái và mã lỗi. Luôn tối đa một working revision, giữ snapshot cũ và chỉ trở về nháp. Kiểm riêng hai fixture có/không có working revision.
6. **Quyền theo đối tượng và privacy · US-02/04/10/22/25.** Admin archive/xóa mềm đã rõ. Quyền Operator xóa nháp, phạm vi sở hữu/phòng ban, phân công lead, consent theo mục đích, retention, rút quyền và xóa/ẩn PII chưa chốt. Đề nghị mô tả theo actor × hành động × dữ liệu, có từ chối mặc định ở vùng chưa cấp quyền. Chỉ thu lead giả trên staging cho đến khi có quyết định production, notice thật và quy trình vận hành đã kiểm. Không tự chọn thời hạn lưu lead hoặc generation.
7. **Tích hợp AI · EN-02, US-11/14/15/16.** Chốt model ID, điều khoản, payload được phép gửi, quota theo project, cap token, deadline qua proxy, retry xác định và retention history. Mức tối đa 10 attempt/ngày, 1 in-flight, ≤90 s là đề xuất thử nghiệm giới hạn bởi khả năng thực đo. Không tự chuyển sang gói trả phí. MOCK/OFF là lựa chọn nếu chưa đủ điều kiện LIVE. Chỉ quality LIVE mới được dùng cho gate chất lượng.
8. **Năng lực và hạ tầng · EN-01/02, US-26/27.** Chủ dự án xác nhận 20 giờ mỗi tuần. Chủ dự án chốt trần 500.000 VND cho toàn bộ thử nghiệm Phase 1 ngày 10/12/2026, gồm phí và thuế nếu có. Mỗi khoản chi được duyệt trước khi phát sinh. Ngân sách production theo quyết định riêng. Chọn region, plan được dùng thương mại, DB/pool, storage private, mail reset, scheduler, backup và người vận hành. Chốt profile NFR, browser được hỗ trợ và điều kiện đo. Có tên miền theo PB, cần cấu hình thật khi có phê duyệt. Dữ liệu về gói dịch vụ lấy trong tài liệu là giả thiết cho spike.
9. **Trạng thái kiểm chứng · EN-04, US-16/25–28.** Còn thiếu bằng chứng runtime OpenAPI, PostgreSQL/Prisma, concurrent transaction, provider thật, restore, tải và UAT. Báo cáo tĩnh DB và 105 offline checks trong gói AI chỉ có phạm vi ghi trong báo cáo. Kiểm chứng bằng fixture và ghi build/env/result ở đúng Sprint. Workbook là hồ sơ kế hoạch với 285 case đang NOT_RUN.
10. **Mã TBD theo tài liệu · EN-01.** Ví dụ SRS/TBD-01 là nguồn lực/chi phí, TP/TBD-01 là quyền Operator và ownership. Dùng định danh có tiền tố tài liệu (SVTA-SRS-001/TBD-01, SVTA-TP-001/TBD-01) trong biên bản để tránh duyệt nhầm nội dung.
11. **Enum giá · US-06.** Phụ lục enum của Word DB hiển thị “HIĐEN”. Schema Prisma ghi HIDDEN bên cạnh CONTACT và REFERENCE. Đề nghị xác nhận lỗi chính tả hiển thị và thống nhất nhãn tài liệu với contract, không đổi nghĩa “ẩn giá”.
12. **Quan hệ giữa DoD và quyền Git · mọi task.** PB mô tả commit/merge trong DoD, AGENTS.md §5 yêu cầu phép riêng khi commit/push và cần chủ dự án xác nhận đã hiểu. Ghi riêng “đã review/verify”, “đã hiểu”, “chờ quyền Git” và “đã duyệt Done” khi chúng xảy ra ở thời điểm khác nhau.

<a id="en-02-adapter-staging"></a>

## Quyết định adapter AI và staging · EN-02 · 11/12/2026

- **Adapter đã duyệt.** Dùng Gemini Developer API với `gemini-3.1-flash-lite` qua adapter phía server NestJS. Gửi schema đã lược giới hạn min/max cho provider. Kiểm lại bằng schema đầy đủ và quy tắc nghiệp vụ trong NestJS trước bước lưu nháp. Profile MOCK dùng fixture giả để phát triển và test. Khi LIVE lỗi, giữ input và cho người dùng quay lại editor thủ công. Timeout với kết quả chưa rõ dùng `UNKNOWN`, giữ quota và dừng retry. [Model Gemini](https://aistudio.google.com/docs/models/gemini-3.1-flash-lite) · [Hồ sơ EN-02](EN-02-SPIKE-PLAN.md)
- **Điều kiện bật LIVE trên staging.** Mặc định tắt LIVE. Trước khi bật, xác minh lại project, quota và điều khoản, review kết quả chất lượng với thêm đầu ra hợp lệ, đo AI tích hợp qua staging theo deadline end-to-end tối đa 90 giây và kiểm xử lý 429/timeout. Phép thử chỉ dùng fixture giả. Mức thử nội bộ tối đa 10 attempt/ngày, một request đang chạy và thấp hơn quota còn lại. [Giới hạn Gemini](https://aistudio.google.com/docs/rate-limits)
- **Staging đã duyệt.** Dùng hai Render Free Web Services và Neon Free PostgreSQL 17 tại Singapore cho staging nội bộ dùng dữ liệu demo. Phép thử qua nhánh riêng đã kiểm chứng kết nối, quyền đọc và cold start. Giữ URL nội bộ có kiểm quyền ở route thử. Đánh giá lại host khi nhu cầu staging vượt quota, cold start hoặc điều kiện Free. Production cần đánh giá và phê duyệt riêng. [Render Free](https://render.com/docs/free) · [Neon plans](https://neon.com/docs/introduction/plans)
- **Secret và chi phí.** Tách credential theo môi trường. Gemini key và URL DB chỉ ở backend, role PostgreSQL thử chỉ đọc, log lưu request ID, trạng thái, thời gian và dùng token nếu có. Gói thử Free, mọi khoản có phí cần duyệt riêng theo trần 500.000 VND.
- **Trạng thái** · Chủ dự án đã duyệt Gemini 3.1 Flash-Lite và Render Free + Neon Free ngày 11/12/2026, đồng thời xác nhận giữ LIVE tắt trên staging.

## Phê duyệt phạm vi EN-03.1 · 11/12/2026

Chủ dự án xác nhận đã đính kèm PDF logo gốc và duyệt triển khai riêng EN-03.1 theo phạm vi đã đề xuất. Bằng chứng là xác nhận trong cuộc trò chuyện ngày 11/12/2026 và hai tệp nhận trong `logo/`. Phạm vi bao gồm tiếp nhận/lưu PDF, kiểm tra trực quan, xuất PNG và kiểm kê nguồn dữ liệu/quyền sử dụng. [Hồ sơ EN-03.1](EN-03-BASELINE.md)

PDF nguồn được lưu với tên gốc và kiểm SHA-256. PNG dẫn xuất dùng nền trắng, cắt lề trang, có profile sRGB. Đây là lựa chọn xuất ảnh trong phạm vi được duyệt. Logo có các sắc màu và gradient được ghi nhận để EN-03.2 chốt cách áp dụng với token Primary `#12612D` và Accent `#D9A323` của UX. EN-03.1 dừng ở bước review và Learning Checkpoint. RD-EN-03 còn chờ các bước của task cha.

## Căn cứ cập nhật kế hoạch ngày 10/12/2026

Chủ dự án yêu cầu rà lại AGENTS.md và viết lại kế hoạch liên quan. Bản hiện hành yêu cầu mentor tám bước, cổng phê duyệt trước sửa code, dừng theo bước và DoD bao gồm việc hiểu, bài tập cùng phê duyệt hoàn thành. ROADMAP, TASKS, PROGRESS, LEARNING-ROADMAP và LEARNING-LOG được đồng bộ theo quy định này. Các mô tả cũ cho rằng quy trình mentor chỉ là đề xuất đã được sửa. Bản cập nhật này ghi nhận quy định làm việc hiện hành. Trạng thái duyệt từng thiết kế và CR nghiệp vụ cần bằng chứng tương ứng.

## Cách ghi quyết định mới

Mỗi bản ghi gồm mã gốc ADR/DD/CR hoặc mã mới được PO chấp thuận, vấn đề, nguồn/phiên bản, phương án, đánh đổi, lựa chọn và lý do, task/test bị ảnh hưởng, trạng thái, người/ngày duyệt và bằng chứng. Dùng trạng thái “đề xuất”, “đã duyệt”, “từ chối” hoặc “được thay thế”. Mọi thay đổi breaking hay ảnh hưởng MUST cần CR có SRS, backlog, API/DB, test, ước lượng và lịch liên quan. Ví dụ CR-01 hiện ở trạng thái **đề xuất**. Người duyệt, ngày duyệt và bằng chứng ký còn để trống.

**Nguồn đối chiếu** · [SRS v1.0](../01-requirements/Sao_Viet_Travel_AI_SRS_Phase_1_v1.0.docx) · [PB v1.0](../01-requirements/Sao_Viet_Travel_AI_Product_Backlog_User_Stories_v1.0.docx) · [UC v1.0](../02-business-workflows/Sao_Viet_Travel_AI_Use_Case_Diagram_Specification_v1.0.docx) · [AD v1.0](../02-business-workflows/Sao_Viet_Travel_AI_Activity_Diagram_Business_Workflow_Specification_v1.0.docx) · [DB v1.0](../04-database/Sao_Viet_Travel_AI_Database_Design_ERD_v1.0.docx) · [SAD v1.0](../03-architecture/Sao_Viet_Travel_AI_System_Architecture_Document_v1.0.docx) · [API v1.0](../05-api/Sao_Viet_Travel_AI_API_Specification_v1.0.docx) · [AI v1.0](../06-ai/Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0.docx) · [TP v1.0](../07-testing/Sao_Viet_Travel_AI_Test_Plan_Test_Cases_v1.0.docx) · [Workbook kiểm thử](../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx)

## Nền tảng EN-04 · 11/12/2026

Dùng packages/shared cho contract TypeScript thuần theo AC1. Cấu hình và Prisma nằm ở gốc workspace, NestJS giữ kết nối DB. Khóa Node 24.18.0, pnpm 11.9.0, Next 16.5.1, Nest 11.2.12 và Prisma 7.10.1. Hai SQL migration lấy từ nguồn SVTA-DB-001. Prisma 7 yêu cầu ba quan hệ ngược từ revision về tour, journey và post biểu diễn dưới dạng danh sách vì cặp khóa tham chiếu bên nguồn dùng index thường. Khóa chính của bản ghi cha và FK ghép tiếp tục ràng buộc chủ sở hữu revision. Khai báo thêm unique của leadId/resultVersion đã có trong migration để migrate diff khớp DB. Đây là chỉnh biểu diễn ORM ở bản runtime.
