# LEARNING-LOG — Nhật ký hiểu và tự thực hiện

**Cập nhật ngày 10/12/2026.** Chủ dự án đã xác nhận Learning Checkpoint EN-01 và EN-02.

## Cách sử dụng

Mở task tương ứng trong [LEARNING-ROADMAP](LEARNING-ROADMAP.md), dùng ba câu hỏi, bài tập áp dụng và bài tập viết mã nhỏ của task đó làm đề bài ban đầu, điều chỉnh theo phần triển khai thực tế. Khi triển khai có thể thêm tối đa hai câu bám sát code thực tế. Bạn tự trình bày và tự viết bài tập, Agent review câu trả lời lẫn mã, phản hồi chỗ hiểu sai. Theo [AGENTS.md §4 bước 7–8](../../AGENTS.md), cập nhật nhật ký học sau xác nhận của bạn. Một task có thể cần nhiều lượt sửa câu trả lời. Đánh dấu rõ khi nào được bắt đầu task tiếp theo.

## Mẫu một bản ghi sau xác nhận

- **Xác nhận hiểu làm căn cứ ghi log** · Nội dung xác nhận thực tế, thời điểm và liên kết trao đổi …
- **Ngày và người học** · …
- **Sprint, task/subtask, feature, AC** · …
- **Mục tiêu và kiến thức mới** · …
- **Tự lần theo luồng** · Tác nhân → UI/request → controller/guard → service → dữ liệu/adapter → response → trạng thái quan sát được. Với task thiết kế, thay bằng yêu cầu → quyết định → bằng chứng.
- **Tệp và cú pháp đã hiểu** · Tên tệp, hàm/class/interface/decorator quan trọng, trách nhiệm của chúng và lý do thiết kế.
- **Ba đến năm câu hỏi và câu trả lời của tôi** · Q1 … / A1 …, Q2 … / A2 …, Q3 … / A3 …
- **Bài tập viết mã tự làm** · Đề bài, tệp/hàm/test đã viết, cách giải, dữ liệu thử, kết quả thực tế, bằng chứng và phần Agent hỗ trợ. Với task thiết kế, ghi thêm sơ đồ hoặc bài phân tích nghiệp vụ.
- **Review của Agent** · Điểm đúng, chỗ hiểu sai, ví dụ phản chứng, bài sửa và kết quả kiểm tra lại.
- **Xác nhận của chủ dự án** · Ghi nguyên ý xác nhận thực tế về khả năng giải thích luồng và tự làm bài tập, kèm ngày và phần cần ôn. Ghi quyết định về task tiếp theo nếu chủ dự án đã đưa ra. Phê duyệt hoàn thành task được theo dõi riêng tại PROGRESS.

<a id="en-01"></a>

## EN-01 · Learning Checkpoint đã xác nhận

- **Ngày và người học** · 10/12/2026, chủ dự án. Sprint 1, EN-01. Phần thực hành bám sát mục truy vết luồng tư vấn trong EN-01.2.
- **Xác nhận của chủ dự án** · “Tôi xác nhận đã hiểu luồng từ lúc Guest gửi form đến khi API trả mã tiếp nhận.”
- **Sơ đồ tự làm** · Guest điền form và đồng ý → API kiểm tra sự đồng ý → cơ sở dữ liệu lưu lead `NEW` và sự kiện đầu tiên trong cùng giao dịch → commit thành công → API trả mã tiếp nhận. Chủ dự án nối luồng với `FT-LEAD-01`, kỳ vọng lưu đúng một lead và phản hồi giữ kín dữ liệu cá nhân.
- **Góp ý về sơ đồ** · Luồng thành công đạt yêu cầu. Để mô tả nhánh kiểm tra dữ liệu, Agent đề nghị bổ sung trường hợp thiếu sự đồng ý, API báo lỗi, form giữ dữ liệu và giao dịch tạo lead chưa diễn ra.

### Hỏi đáp

1. Guest gửi yêu cầu. Operator và Admin được mở lead để xử lý trong phạm vi được cấp quyền.
2. API lưu lead `NEW` và sự kiện đầu tiên trong một giao dịch. Sau commit, API mới báo đã tiếp nhận. Khi lưu thất bại, form hiển thị lỗi và giữ dữ liệu đã nhập.
3. Gửi lại cùng nội dung và cùng khóa chống gửi lặp trả mã tiếp nhận ban đầu. Cơ sở dữ liệu vẫn có đúng một lead cho yêu cầu đó.
4. Chủ dự án duyệt thay đổi MUST qua CR. Sau phê duyệt, cập nhật SRS, backlog, AC, thiết kế hoặc API liên quan, ma trận truy vết, ca kiểm thử và DECISIONS.md. Agent góp ý ghi kèm mã CR, người duyệt, ngày duyệt và mã yêu cầu hoặc ca test bị ảnh hưởng.

### Bài JavaScript tự làm

Chủ dự án viết hàm `isLeadCreated(l, e)` dùng `&&` để kiểm tra hai trạng thái `NEW` và so `e.leadId` với `l.id`. Ba lời gọi thử dùng dữ liệu hợp lệ, lead có trạng thái `CLOSED` và sự kiện thuộc lead khác. Agent chạy lại đoạn mã người học gửi bằng Node.js trên fixture giả, thu được `[true, false, false]`, đúng kỳ vọng của cả ba ca. Agent góp ý dùng tên tham số `lead` và `firstEvent` để thể hiện ý nghĩa. Đây là kết quả kiểm tra bài tập JavaScript.

[Hồ sơ EN-01](EN-01-BASELINE.md) · [Đề bài checkpoint](LEARNING-ROADMAP.md#en-01)

<a id="en-02"></a>

## EN-02 · Learning Checkpoint đã xác nhận

- **Ngày và người học** · 11/12/2026, chủ dự án. Sprint 1, EN-02.
- **Xác nhận của chủ dự án** · “Tôi xác nhận đã hiểu cách phân biệt kiểm tra schema và nghiệp vụ, cách đo thời gian toàn luồng và điều kiện bật LIVE trên staging.”

### Hỏi đáp

1. Schema kiểm cấu trúc và kiểu dữ liệu. Một tour đúng schema vẫn có thể thiếu ngày so với A01 hoặc có hai hoạt động trùng giờ. NestJS đối chiếu số ngày với đầu vào và kiểm các khoảng giờ trong từng ngày.
2. Đo từ lúc trình duyệt gửi request đến khi nhận đủ phản hồi. Số đo 10,76 giây chỉ bao phủ cuộc gọi Gemini từ local. Khi kiểm trên staging, đo cả lượt nguội và lượt ấm cùng thời gian từng chặng Next.js, NestJS, Gemini và PostgreSQL.
3. Trước khi bật LIVE trên staging, cần nhiều đầu ra hợp lệ theo schema và nghiệp vụ, kết quả đo toàn luồng trong ngưỡng 90 giây, quota còn đủ và bằng chứng xử lý 429/timeout. Nếu chưa rõ provider đã xử lý sau timeout, ghi UNKNOWN và tránh tự động gửi lại.

### Bài JavaScript tự làm

Chủ dự án viết `getMissingFields(output, schema)` với `schema.required.filter(field => !Object.hasOwn(output, field))`. Agent chạy lại hai lời gọi bằng Node.js, kết quả lần lượt là `[]` và `['title']`, đúng cả hai kỳ vọng. Review xác nhận hàm kiểm sự hiện diện của trường. Giá trị `null` hoặc sai kiểu cần được kiểm thêm bằng schema đầy đủ.

Chủ dự án chọn Gemini 3.1 Flash-Lite và giữ LIVE tắt trên staging. Bằng chứng hiện có là một kết quả LIVE hợp lệ trong ba lượt và phép đo PostgreSQL trên hosting. Số đo tích hợp Gemini qua staging thuộc bước kiểm chứng trước khi bật LIVE. [Hồ sơ EN-02](EN-02-SPIKE-PLAN.md) · [Quyết định adapter và staging](DECISIONS.md#en-02-adapter-staging)

## EN-03.2 · Learning Checkpoint đã xác nhận

Ngày 11/12/2026, chủ dự án xác nhận hiểu cách bố trí thẻ tour cạnh sidebar, giữ nguồn tour qua CTA và hiển thị tên chương trình trên form mobile. Trả lời đúng 3/3 câu. Bài JavaScript `getConsultationContext` đạt 3/3 ca. [Hỏi đáp và kết quả bài tập](EN-03-BASELINE.md#checkpoint-en-03-2)

## EN-03.3 · Ghi chú của Agent · 11/12/2026

Miễn checkpoint cho bước chuẩn bị dữ liệu theo quy trình task thường. Đã xác minh cấu trúc, nhãn demo, số lượng và truy vết tình huống. Chạy UAT trên build là lượt kiểm riêng. [Kết quả](EN-03-BASELINE.md#en-03-3)

## EN-04 · Ghi chú của Agent · 11/12/2026

Miễn checkpoint cho task dựng workspace, môi trường và kiểm chứng các migration đã duyệt. Liveness xác nhận tiến trình API đang chạy. Readiness kiểm DB và phiên bản schema để hạ tầng biết khi nào có thể chuyển lưu lượng đến API. Checkout sạch, CI và HTTPS staging đã được kiểm độc lập. [Bằng chứng EN-04](PROGRESS.md#en-04)
