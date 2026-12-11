# PROGRESS — Trạng thái Phase 1

**Ảnh chụp kế hoạch ngày 10/12/2026.** Chủ dự án đã duyệt kế hoạch ngày 10/12/2026. Trong repo khảo sát, apps/ và packages/ trống. Source Prisma/SQL và AI fixture nằm trong bộ tài liệu thiết kế. Repo đã được tổ chức theo tám nhóm tài liệu. Lần cập nhật hiện tại đồng bộ kế hoạch với quy trình bắt buộc trong AGENTS.md.

## Trạng thái sản phẩm và căn cứ hiện có

- Backlog có 32 item, gồm **4 Done và 28 To do**, 111 SP dự kiến trong 6 Sprint. Chủ dự án đã xác nhận hiểu Learning Checkpoint EN-03.2. Các tài liệu thiết kế có sẵn có thể dùng làm đầu vào của EN-01/03. Việc có tệp chưa đủ để đánh dấu xong enabler.
- Workbook **Execution** có 285/285 dòng NOT_RUN. Theo Test Plan, 271 MUST và 14 QUALITY. Workbook **Release** có 8/8 cổng PENDING. Chưa có kết quả kiểm thử phần mềm hoặc quyết định phát hành để ghi vào đây. [TP v1.0](../07-testing/Sao_Viet_Travel_AI_Test_Plan_Test_Cases_v1.0.docx) · [Workbook kiểm thử](../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx)
- Đã đối chiếu tĩnh tập 128 operationId của YAML với CSV và bản bung DB với ZIP nguồn. Các kết quả này chỉ xác nhận tính nhất quán của tệp ở phạm vi đã đối chiếu.
- Đã ghi nhận phê duyệt kế hoạch tổng thể trong sổ quyết định. Quy trình mentor tám bước đã có hiệu lực theo AGENTS.md. Chủ dự án đã chọn bắt đầu EN-01. Việc tiếp nhận lead thật, LIVE AI, chọn dịch vụ có phí, commit/push và triển khai production có điều kiện duyệt riêng.

## Cập nhật hồ sơ ngày 10/12/2026

Đã tổ chức docs theo nhóm và sửa sáu tài liệu kế hoạch theo [AGENTS.md](../../AGENTS.md) hiện hành. Đã bỏ mô tả cũ coi mentor tám bước là đề xuất, bổ sung DoD, mã subtask, bài tập viết mã và cách theo dõi điểm chờ. Các số liệu test phía trên được ghi nhận từ lần kiểm kê tài liệu trước, vẫn chờ bằng chứng chạy phần mềm. Việc sửa tài liệu lần này chưa đóng EN/US hoặc ghi nhận một learning checkpoint của chủ dự án.

Đã bổ sung đặc tả UI/UX v1.0 vào docs/09-ui-ux và gắn mã màn hình với ba luồng trong hồ sơ EN-01. Sau khi đối chiếu, chủ dự án xác nhận dùng SVTA-UX-001 v1.0 cho Phase 1. [SVTA-UX-001 v1.0](../09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx)

## Phiếu theo dõi EN-01

EN-01 · Done. Đã tập hợp nguồn, phác thảo ba luồng, kiểm tra mã truy vết và đối chiếu màn hình trong bản UX v1.0. Chủ dự án xác nhận SVTA-UX-001 v1.0 và 20 giờ mỗi tuần. Chủ dự án chốt trần thử nghiệm 500.000 VND cho cả Phase 1. Đã hoàn thành Learning Checkpoint và chủ dự án xác nhận hiểu luồng. Chủ dự án xác nhận phạm vi demo dùng dữ liệu giả theo hồ sơ EN-01. RD-EN-01 đạt qua review hồ sơ. Chủ dự án duyệt hoàn thành EN-01 ngày 10/12/2026. [Hồ sơ EN-01](EN-01-BASELINE.md)

- Mã task/subtask và trạng thái công việc · …
- Learning Checkpoint · Đã review bốn câu, sơ đồ và bài JavaScript. Chủ dự án xác nhận đã hiểu ngày 10/12/2026. [Learning Log EN-01](LEARNING-LOG.md#en-01)
- Phạm vi và tệp đã đề xuất · …
- Chủ dự án duyệt sửa code · bằng chứng, ngày, phạm vi …
- Bước triển khai đã thực hiện và điểm dừng để chủ dự án xem xét · …
- Trách nhiệm tệp, cú pháp mới và luồng đã giải thích · …
- Lệnh kiểm tra, môi trường, kết quả thực tế, lỗi/giới hạn, cách tự kiểm tra · …
- Ba đến năm câu hỏi, bài tập, review và phần cần sửa · …
- Xác nhận hiểu của chủ dự án và liên kết Learning Log · …
- AC, review, test, hồ sơ và phê duyệt hoàn thành · AC1–AC3 và RD-EN-01 đạt ở phạm vi review hồ sơ. Chủ dự án đã duyệt hoàn thành.
- Commit message đề xuất · `docs: record EN-01 baseline review and learning checkpoint`.
- Quyết định của chủ dự án về bước hoặc task tiếp theo · Sau khi hoàn thành EN-01, chủ dự án đã chọn bắt đầu phân tích EN-02.

Task có kết quả kỹ thuật đạt vẫn cần checkpoint, hồ sơ và phê duyệt hoàn thành. Nếu đang chờ hiểu bài hoặc quyết định, ghi rõ điểm chờ, phần cần giải thích lại và phạm vi có thể tiếp tục trong task hiện tại. Giữ trạng thái công việc theo PB và ghi riêng bước của quy trình mentor.

## EN-02 · Done

Chủ dự án đã duyệt và mẫu thử local/mock đã chạy 9/9 ca qua Next.js → NestJS. Build và typecheck đạt. Chủ dự án đã duyệt phần local/mock và cho phép thử Gemini LIVE sau khi xác minh Free Tier và quota. Chủ dự án xác nhận project Free Tier và quota. Thử LIVE A01 trả HTTP 400 với schema gốc, HTTP 503 tại lượt dùng projection đã lược giới hạn và HTTP 200 khi thử lại. Kết quả lượt thành công đạt kiểm schema cùng các kiểm tra lịch trình. Chủ dự án đã duyệt kết quả thử Gemini LIVE. Chủ dự án đã duyệt phép thử Render Free và Neon Free. Mã phép đo đã build và kiểm chứng với PostgreSQL thật ở local. Đã triển khai hai dịch vụ Render Free và PostgreSQL Neon Free trên nguồn build nhánh thử. Hosting đọc đúng A01 trong một lượt nguội 32.500 ms và ba lượt ấm 257, 200, 111 ms. Request ID khớp log cả hai dịch vụ. Chủ dự án duyệt kết quả hosting ngày 11/12/2026. Đã đối chiếu RD-EN-02. Chủ dự án đã duyệt adapter Gemini 3.1 Flash-Lite và staging Render Free + Neon Free, giữ LIVE tắt. RD-EN-02 đạt ở phạm vi cổng chuẩn bị. Learning Checkpoint đã đạt. Chủ dự án xác nhận hiểu ngày 11/12/2026. Chủ dự án đã duyệt hoàn thành EN-02 ngày 11/12/2026. [Learning Log EN-02](LEARNING-LOG.md#en-02) [Phương án EN-02](EN-02-SPIKE-PLAN.md)

## EN-03.1 · Đã xác nhận Learning Checkpoint · 11/12/2026

Chủ dự án đã cung cấp `logo/logo sao viet.pdf`, PNG nhận kèm và duyệt triển khai riêng EN-03.1 theo đề xuất trong cuộc trò chuyện. Đã lưu PDF vào `docs/09-ui-ux/brand/` với SHA-256 trùng nguồn, render trang A3 bằng Poppler, xuất PNG nền trắng 1.500 × 973 px và xem lại ảnh. Đã đối chiếu biểu tượng, tên và khẩu hiệu với logo trong UX. PDF có nhiều sắc xanh/vàng và gradient, token UI đề xuất được ghi riêng để review tại EN-03.2. [Tài sản và kết quả kiểm tra](EN-03-BASELINE.md)

Đã kiểm kê tĩnh seed có 3 tour, 2 journey, 2 post, đủ 7 cờ demo và điều kiện môi trường. Seed có 0 INSERT media, consent_records và leads. Bộ nguồn AI đọc được 20 fixture A01–A20 có ID duy nhất, A01 khớp Đà Lạt 3N2Đ/40 khách/3 triệu. Đã ghi nguồn, căn cứ sử dụng và phần ảnh/nội dung còn cần chuẩn bị. Đã chạy 19/19 assertion đạt ở phạm vi kiểm tài sản/kiểm kê tĩnh, 113 liên kết local hợp lệ và `git diff --check` đạt. RD-EN-03 tại Execution dòng 288 hiện NOT_RUN, phần đối chiếu đầy đủ còn chờ EN-03.2/03.3. [Hồ sơ EN-03.1](EN-03-BASELINE.md)

EN-03 đang In progress. Chủ dự án trả lời đúng ba câu, hoàn thành bài tập JavaScript kiểm SHA-256 và xác nhận hiểu Learning Checkpoint EN-03.1 ngày 11/12/2026. Kết quả được ghi tại hồ sơ EN-03.1 theo yêu cầu bỏ qua Learning Log riêng. Chủ dự án đã xác nhận hiểu EN-03.1. [Kết quả checkpoint](EN-03-BASELINE.md#kết-quả-learning-checkpoint--11122026)

## EN-03.2 · Đã duyệt P02–P04 và xác nhận hiểu Learning Checkpoint · 11/12/2026

Đã đối chiếu nhận diện, sáu màn hình public và UI-M01 với ba mốc 360, 768, 1440 px. Kết quả ghi rõ quan sát trên hình, hành vi theo đặc tả và điểm cần kiểm khi có build. RD-EN-03 vẫn NOT_RUN. [Hồ sơ EN-03.2](EN-03-BASELINE.md#en-03-2)

## EN-03.3 · Done · 11/12/2026

Đã kiểm đủ dữ liệu và ma trận AI/UAT. Tổng hợp bằng chứng EN-03.1–03.3, EN-03 hoàn tất ở phạm vi chuẩn bị. [Hồ sơ kết thúc](EN-03-BASELINE.md#en-03-3)

<a id="en-04"></a>

## EN-04 · Workspace và staging · Done · 11/12/2026

- **AC1.** Commit `1c437ca` dựng apps/web, apps/api và packages/shared. Clone riêng từ Git, cài frozen lockfile rồi chạy lint, typecheck, build Next/Nest và 4/4 test đạt. GitHub Actions chạy trên Ubuntu với PostgreSQL 17 thành công. [CI của build](https://github.com/quocson984/sao-viet-travel-ai/actions/runs/48711062732)
- **AC2.** Trên DB test mới, Prisma 7.10.1 validate/generate thành công, migrate deploy đúng hai migration, migrate status cập nhật và migrate diff báo không có khác biệt. Reference seed chạy hai lần, guarded demo seed và smoke đạt. Kiểm SQL local trên PostgreSQL 16.10 xác nhận 40 bảng, 105 FK, 17 enum và 3 public view. Hai phiên DB kiểm rollback và khả năng nhìn thấy thay đổi. Hợp đồng OpenAPI 3.1 hợp lệ.
- **AC3.** Hai Render Free Web Services tại Singapore chạy commit trên. Neon PostgreSQL 17 có DB riêng svta_en04_staging. Đã xác minh cả hai migration hoàn tất. HTTPS trả 200 ở trang chủ, /health/live và /health/ready. Hai response API đúng HealthDto, có request ID và no-store. Test local cũng kiểm 503 khi DB mất kết nối hoặc không thấy catalog migration. [Web staging](https://sao-viet-staging-web.onrender.com/) · [API readiness](https://sao-viet-staging-api.onrender.com/health/ready)
- **Vận hành.** Render đã nhận build command cho các lượt deploy sau chỉ chạy build ứng dụng. API quản trị Render trả 403 khi xóa hoặc thay danh sách biến môi trường. Biến DIRECT_DATABASE_URL tạm có thể còn trong cấu hình của dịch vụ. Đã hủy password và xác minh role migration tạm có rolcanlogin=false trên Neon. Role runtime riêng đọc được các cột migration cần thiết và thiếu quyền đọc leads. Khi cần chỉnh cấu hình Render bằng dashboard, xóa biến cũ này. [Hướng dẫn triển khai và rollback](../../README.md)
- **Phạm vi kết quả.** RD-EN-04 đạt ở phạm vi nền tảng. API-126/127 và DB-25 có bằng chứng nêu trên. API-128 kiểm job outbox/reconciliation thuộc US-27 khi có worker. Docker Compose chưa được chạy ở máy local do Docker daemon chưa sẵn sàng. CI dùng service PostgreSQL 17. Không có phép đo UAT/production trong lượt này.

## Mốc cần theo dõi

1. **S1 | 3/3 item Done.** Chốt baseline/UX, giờ/tuần, ngân sách, spike và fixture. Bằng chứng đầu tiên RD-EN-01…03.
2. **S2 | 1/5 item Done.** Checkout sạch chạy lại được, phiên bị thu hồi đúng lúc, quyền/ngăn mất Admin cuối, upload xác minh được. Đánh giá lại năng lực.
3. **S3 | 0/6 item Done.** Demo xuyên luồng tour thủ công → duyệt → public → lead giả. Kiểm tra rollback và gửi lặp.
4. **S4 | 0/6 item Done.** Đà Lạt → sửa ngày 2 → một nháp có nguồn gốc → kiểm duyệt. Chạy A01–A16 và đánh giá lại năng lực.
5. **S5 | 0/8 item Done.** Kiểm portfolio, blog, AI nội dung, custom lead, dashboard và web hoàn chỉnh. Chạy A17–A20.
6. **S6 | 0/4 item Done.** Đủ bằng chứng test, NFR/restore, 6 UAT và quyết định của chủ dự án trên cùng build.

## Mẫu ghi sau từng bước đã duyệt

- Ngày, Sprint, task/subtask, trạng thái trước/sau và mục tiêu.
- Scope/tệp đã được duyệt, người thực hiện, thay đổi thực tế, build/commit nếu có.
- AC nào đã chứng minh, case ID, môi trường/fixture, kết quả thực tế và đường dẫn evidence đã lọc. Phần chưa chạy giữ NOT_RUN, bị cản trở ghi BLOCKED kèm lý do và người cần quyết định.
- Lỗi phát hiện, severity, fix/retest, phụ thuộc và rủi ro còn mở. Lỗi P0/P1 cần xử lý trước release.
- Chủ dự án giải thích luồng và làm bài tập, Agent review, bản ghi Learning Log, xác nhận hiểu, cập nhật TASKS/PROGRESS và quyết định Done. Ghi rõ nếu còn chờ phê duyệt Git. Đề xuất commit message tiếng Anh theo phạm vi thực tế.

Trạng thái công việc đề xuất theo PB là To do → Ready → In progress → Review/Test → Done. Có thể dùng Blocked kèm nguyên nhân. Workbook tiếp tục quản lý từng run/test, còn sổ này ghi tiến độ và liên kết bằng chứng theo task.
