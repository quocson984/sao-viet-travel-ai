# PROGRESS — Trạng thái Phase 1

**Ảnh chụp kế hoạch ngày 10/12/2026.** Chủ dự án đã duyệt kế hoạch ngày 10/12/2026. Trong repo khảo sát, apps/ và packages/ trống. Source Prisma/SQL và AI fixture nằm trong bộ tài liệu thiết kế. Repo đã được tổ chức theo tám nhóm tài liệu. Lần cập nhật hiện tại đồng bộ kế hoạch với quy trình bắt buộc trong AGENTS.md.

## Trạng thái sản phẩm và căn cứ hiện có

- Backlog có 32 item, gồm **2 Done và 30 To do**, 111 SP dự kiến trong 6 Sprint. Các tài liệu thiết kế có sẵn có thể dùng làm đầu vào của EN-01/03. Việc có tệp chưa đủ để đánh dấu xong enabler.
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

## Chuẩn bị bàn giao sang EN-03

Chủ dự án chọn EN-03 là task kế tiếp. Đã kiểm tra nguồn dùng khi bắt đầu. `SVTA-UX-001 v1.0` có bảng màu xanh `#12612D`, vàng `#D9A323`, wireframe desktop/mobile và CTA tư vấn. Seed thiết kế có 3 tour, 2 journey và 2 bài viết theo số lệnh INSERT. AI Source ZIP có đủ 20 fixture A01–A20. Cần đối chiếu nhãn DEMO, nguồn và quyền ảnh, liên kết UAT và xin tệp logo PDF gốc khi vào EN-03. EN-02 đã được phê duyệt hoàn thành. EN-03 là task kế tiếp và sẽ bắt đầu ở bước Analyze. [Task EN-03](TASKS.md#en-03)

## Mốc cần theo dõi

1. **S1 | 2/3 item Done.** Chốt baseline/UX, giờ/tuần, ngân sách, spike và fixture. Bằng chứng đầu tiên RD-EN-01…03.
2. **S2 | 0/5 item Done.** Checkout sạch chạy lại được, phiên bị thu hồi đúng lúc, quyền/ngăn mất Admin cuối, upload xác minh được. Đánh giá lại năng lực.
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
