# LEARNING-LOG — Nhật ký hiểu và tự thực hiện

**Ngày lập bản nháp 10/12/2026.** Chưa có checkpoint được chủ dự án xác nhận. Việc đọc kế hoạch, code chạy được hoặc Agent làm xong bài tập đều chưa đủ để ghi nhận bạn đã thành thạo task.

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

## Phiếu chuẩn bị đầu tiên · EN-01

Dùng [checkpoint EN-01](LEARNING-ROADMAP.md#en-01). Sản phẩm của bài tập là một sơ đồ Guest xin tư vấn, có vai trò, quy tắc ghi nhận lead và ID test liên quan. Khi bạn giải thích được tại sao chỉ báo thành công sau commit và ai có quyền thay đổi một MUST, Agent ghi nhận câu trả lời thực tế. Bài viết mã nhỏ là một assertion trên fixture lead giả kiểm trạng thái NEW và sự kiện đầu tiên sau lưu, sẽ được cụ thể hóa theo phạm vi được duyệt. Mục này hiện là đề bài, phần kết quả để trống.
