# EN-02 · Phương án thử nghiệm AI và hosting

Chủ dự án đã duyệt bước local/mock ngày 10/12/2026. Chủ dự án đã duyệt kết quả local/mock và cho phép thử Gemini LIVE sau khi xác minh Free Tier và quota của project. Hosting chờ phê duyệt riêng. Đầu vào gồm phạm vi demo giả, 20 giờ/tuần và trần 500.000 VND cho toàn bộ thử nghiệm Phase 1 từ EN-01. Chi dự kiến cho lần thử đầu là 0 VND. Mỗi khoản chi cần được duyệt riêng. [Hồ sơ EN-01](EN-01-BASELINE.md) · [Task EN-02](TASKS.md#en-02)

## Mục tiêu và khái niệm

Spike là một thử nghiệm ngắn để trả lời hai câu hỏi bằng số đo. Gemini có sinh được tour tiếng Việt theo cấu trúc và quy tắc của dự án trong giới hạn quota không? Next.js, NestJS và PostgreSQL có xử lý được một yêu cầu qua hạ tầng ứng viên trước deadline không? Kết quả được dùng để đề xuất adapter, môi trường staging và điều kiện bật LIVE.

- **Schema và quy tắc nghiệp vụ.** Schema kiểm trường và kiểu dữ liệu. Ví dụ mảng lịch trình đúng kiểu vẫn có thể thiếu ngày thứ ba hoặc xếp hai hoạt động trùng giờ. Backend kiểm riêng những quy tắc đó trước khi coi kết quả có thể dùng.
- **Quota và HTTP 429.** Quota giới hạn số lượt hoặc token theo khoảng thời gian. Mã 429 cho biết một giới hạn đã bị chạm. Đọc quota thật theo project và model trong AI Studio. Kiểm xử lý lỗi bằng mock để tái lập được tình huống với dữ liệu giả.
- **Deadline và cold start.** Deadline là thời gian cả luồng được phép dùng. Request đầu sau thời gian nhàn rỗi có thể phải chờ web, API hoặc DB khởi động. Đo từ trình duyệt hoặc HTTP client qua Next.js đến NestJS, đồng thời đo riêng thời gian truy vấn DB và gọi AI.

## EN-02.1 · Fixture và model

Dùng request A01 trong AI Source ZIP. Tour Đà Lạt 3N2Đ, 40 khách, ngân sách thiết kế 3 triệu VND mỗi khách, có Team Building và Gala Dinner. Dùng schema `schemas/provider/TourSuggestion.json` ở provider và `schemas/outputs/TourSuggestion.json` để kiểm lại ở backend theo thiết kế. Ghi model ID, trạng thái vòng đời, region, phiên bản prompt/schema, giới hạn token và quota RPM/TPM/RPD đang áp dụng. Chọn một model text hỗ trợ structured outputs và có Free Tier hiển thị trên project thử. [AI Source ZIP](../06-ai/Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0_Source.zip) · [Structured outputs](https://aistudio.google.com/docs/structured-output) · [Pricing](https://aistudio.google.com/docs/pricing) · [Rate limits](https://aistudio.google.com/docs/rate-limits) · [Model lifecycle](https://aistudio.google.com/docs/deprecations)

## EN-02.2 · Thứ tự chạy thử

1. **Local MOCK.** Chạy mẫu hợp lệ, mẫu sai schema, mẫu đúng schema nhưng sai số ngày hoặc giờ, HTTP 429 và timeout sau khi gửi request. Kiểm lỗi rõ ràng, giữ input và hành vi retry theo thiết kế. Timeout khi chưa biết provider đã xử lý chưa được ghi `UNKNOWN` và giữ quota. Tối đa một retry cho lỗi xác định khi còn deadline và quota.
2. **Local LIVE có điều kiện.** Kiểm tra quyền truy cập Free Tier, billing, điều khoản và quota trực tiếp trên project. Đề xuất tối đa ba lượt đầu cho cùng A01, một request đang chạy tại một thời điểm, và tổng lượt LIVE trong ngày không vượt mức thấp hơn giữa quota đã xác minh và 10 attempt. Dùng dữ liệu giả. Ghi thời gian, token nếu có, kết quả schema và nghiệp vụ, tiếng Việt, cảnh báo, chồng giờ và cam kết giá. Mục tiêu thử là ba phản hồi hoàn chỉnh qua kiểm cấu trúc/nghiệp vụ, tiếng Việt rõ và không có lỗi nghiêm trọng. Kết quả mẫu này dùng để quyết định có đáng tiếp tục đánh giá LIVE.
3. **Hosting ứng viên.** Sau khi xác minh điều khoản và có quyền dùng môi trường thử, triển khai hai ứng dụng tối thiểu từ một workspace thử. Next.js có màn hình hoặc route gửi yêu cầu qua NestJS. NestJS có health check, phép truy vấn PostgreSQL qua pool và route thử `MOCK` hoặc `LIVE` giới hạn truy cập. Dùng PostgreSQL thử nghiệm riêng, ưu tiên Neon nếu project/gói phù hợp. Dùng kết nối pooled cho request và giữ kết nối direct riêng cho migration sau này. Đo một lượt đầu sau thời gian nhàn rỗi và ba lượt liên tiếp với đường web → API → DB, rồi chạy A01 qua đường triển khai nếu LIVE đủ điều kiện. Ghi region, tier, runtime, HTTP status, thời gian đầu/cuối và phần DB/provider. Kiểm cả giới hạn ở route Next.js, NestJS function, proxy và provider. [NestJS on Vercel](https://vercel.com/docs/frameworks/backend/nestjs) · [Function duration](https://vercel.com/docs/functions/configuring-functions/duration) · [Vercel limits](https://vercel.com/docs/limits) · [Neon pooling](https://neon.com/docs/connect/connection-pooling)

**Điều kiện chọn staging.** Ưu tiên thử hai project Vercel theo SAD nếu có quyền sử dụng gói phù hợp. Vercel mô tả Hobby dành cho cá nhân phi thương mại. Việc dùng gói cho dự án công ty cần căn cứ phù hợp. Nếu Vercel không phù hợp về điều khoản, chi phí hoặc thời gian qua proxy, trình phương án Next.js trên Vercel với NestJS chạy trên host Node phù hợp. Local dùng làm đường đo đối chiếu khi hạ tầng triển khai còn chờ. [Vercel Hobby](https://vercel.com/docs/plans/hobby) · [SAD v1.0](../03-architecture/Sao_Viet_Travel_AI_System_Architecture_Document_v1.0.docx)

## EN-02.3 · Bằng chứng và quyết định

- **AC1** · Hồ sơ có model ID, quota thật, fixture, log thời gian, kết quả schema/tiếng Việt và các ca 429/timeout được ghi rõ MOCK hoặc LIVE.
- **AC2** · Hồ sơ có kết quả deploy thực, request web → API → DB và độ trễ AI. Deadline cả luồng tối đa 90 giây, giảm nếu chặng ngắn nhất cần thấp hơn và chừa thời gian cho trả lỗi. Mẫu đo ngắn phục vụ quyết định thử nghiệm, còn kết luận tải và SLA thuộc đợt kiểm tra riêng. Thiếu phép đo triển khai hoặc lượt LIVE theo AC thì ghi phần còn thiếu trong RD-EN-02.
- **AC3** · Trình quyết định adapter, lựa chọn staging, ngân sách và quản lý secret. API key và chuỗi kết nối đi qua biến môi trường phía server. Bằng chứng ghi mã lỗi, thời gian, trạng thái, token và dữ liệu giả cần thiết. Giữ OFF/MOCK nếu quota, điều khoản, chất lượng hoặc deadline chưa đạt.

## Phạm vi xin duyệt trước

Đề xuất làm bước local trước trong `spikes/en-02/`, theo cấu trúc workspace thử riêng gồm `package.json`, `pnpm-workspace.yaml`, lockfile và cấu hình TypeScript thử, `apps/web/app/page.tsx`, `apps/api/src/main.ts`, `apps/api/src/spike.controller.ts`, `apps/api/src/ai/ai-spike.service.ts`, `apps/api/src/db/db-probe.ts`, tệp manifest của hai ứng dụng và `.env.example` chứa tên biến. Trước khi sửa code trình danh sách chính xác theo bước được duyệt. Hồ sơ kết quả sẽ cập nhật trong tài liệu này và ghi quyết định vào DECISIONS, tiến độ vào PROGRESS và TASKS. Agent dựng và chạy phép đo. Chủ dự án đọc hai lượt dùng cùng fixture rồi giải thích quyết định LIVE/MOCK bằng số liệu.

Bước local/mock tạo mẫu thử và kiểm các lỗi tái lập. Sau khi xem kết quả bước này, chủ dự án duyệt phạm vi gọi LIVE và triển khai từ project thử cho các bước sau. Việc chọn gói trả phí hoặc dùng dịch vụ với dữ liệu thật có quyết định riêng.

## Kết quả local/mock · 10/12/2026

Đã build và chạy Next.js 16.5.1 cùng NestJS 11.2.12 trên Node.js 24.18.0, dùng fixture A01 và output schema gốc. `pnpm -r build` và `pnpm -r typecheck` đều đạt. `node check-mock.mjs` chạy **9/9 ca đạt** qua route Next.js đến NestJS.

- **Tour hợp lệ** · HTTP 200, 1 lượt, đủ 3 ngày cùng Team Building và Gala Dinner.
- **JSON bị cắt, thiếu trường, thiếu ngày và trùng giờ** · HTTP 422, 1 lượt mỗi ca. Ba lớp lỗi phân biệt được qua mã chi tiết ở route thử.
- **Quota** · HTTP 429, 1 lượt mô phỏng.
- **Timeout sau khi gửi** · HTTP 504, `UNKNOWN`, 1 lượt và 1 slot mô phỏng được giữ. Deadline đặt 300 ms, số đo tại service trong lần kiểm tra là 312 ms.
- **Lỗi tạm thời** · Thành công ở lượt hai trong ca hồi phục. Ca lỗi lặp trả HTTP 503 sau hai lượt.

Đã thao tác trên Chromium với ca 429 và timeout. Dropdown giữ giá trị đã chọn sau lỗi quota, giao diện hiển thị đúng mã HTTP ở cả hai ca. Trình duyệt có thêm một dòng 404 favicon; các dòng 429 và 504 đến từ các ca lỗi chủ động. Mã HTTP chi tiết và bộ đếm slot là công cụ quan sát riêng của spike. Chưa có bằng chứng về quota bền vững, kết nối PostgreSQL, chất lượng Gemini LIVE hoặc hosting. RD-EN-02 đã có bằng chứng local/mock và còn chờ các phép thử LIVE và triển khai thuộc AC1–AC3. [Cách chạy lại và đọc code](../../spikes/en-02/README.md)

## Kiểm tra điều kiện Gemini LIVE · 10/12/2026

Google công bố Gemini 3.1 Flash-Lite hỗ trợ structured outputs và có Free Tier cho input/output chuẩn. Đây là ứng viên thử. Quota áp dụng theo model và project. Mở trang quota của AI Studio chuyển sang màn hình đăng nhập Google, nên hiện chưa xác minh được tier, trạng thái billing và RPM/TPM/RPD của project thử. [Model và giá Gemini 3.1 Flash-Lite](https://aistudio.google.com/docs/models/gemini-3.1-flash-lite) · [Quota Gemini](https://aistudio.google.com/docs/rate-limits)

Đã chuẩn bị offline yêu cầu A01 tiếng Việt từ context giả đã lọc, dùng prompt tour v1 và schema provider trong bộ nguồn. Đã kiểm rằng payload chỉ gồm yêu cầu, danh mục địa điểm và dữ kiện đã xác minh của fixture. Tại lần kiểm tra ban đầu, bước LIVE còn chờ thông tin project và khóa cục bộ. Các thông tin đã được bổ sung trước lượt gọi bên dưới.

## Kết quả Gemini LIVE A01 · 10/12/2026

Chủ dự án xác nhận project của khóa cục bộ đang ở Free Tier, billing chưa bật. Quota hiển thị cho `gemini-3.1-flash-lite` là 20 RPM, 300.000 TPM và 600 RPD, với 0 lượt đã dùng trước thử nghiệm theo xác nhận của chủ dự án. Đã gửi ba yêu cầu tuần tự tới Gemini Developer API với fixture A01 và prompt tour v1.

1. **Lượt 1 · HTTP 400, 1.381 ms.** Gemini từ chối schema gửi lên do bộ ràng buộc tạo quá nhiều trạng thái. Không có tour trả về.
2. **Lượt 2 · HTTP 503, 1.604 ms.** Giữ fixture, prompt, model và cấu trúc trường. Lược 38 ràng buộc min/max của mảng và số trong schema gửi lên. Provider báo nhu cầu cao và chưa trả tour.
3. **Lượt 3 · HTTP 200, 10.758 ms.** Thử lại một lần sau HTTP 503 với cùng cấu hình lượt 2. Model phản hồi `STOP`, có 748 token đầu vào và 1.912 token đầu ra, tổng 2.660 token theo API.

Ajv kiểm kết quả lượt 3 bằng schema đầu ra đầy đủ trong bộ nguồn, kết quả hợp lệ. Kiểm nghiệp vụ cho thấy có đúng ngày 1–3 theo thứ tự, giờ hoạt động đã khai báo không chồng nhau, Team Building và Gala Dinner có phương án dự phòng và tổng thời lượng hoạt động nằm trong thời lượng sự kiện. Nội dung bằng tiếng Việt, giữ quy mô 40 khách và không báo giá bán. Review thủ công lưu ý ngày 3 chưa có khung giờ về tới TP.HCM. Các giả định về hội trường, đặt chỗ, thực đơn và flycam cần xác minh trước khi dùng trong tour thật.

**Kết luận review.** A01 khả thi với projection đã lược giới hạn và kiểm schema đầy đủ ở local. Có 1/3 lượt sinh được tour, nên chưa đạt mục tiêu ba phản hồi hoàn chỉnh của spike. Các thời gian trên đo request local trực tiếp tới Gemini, chưa có số đo web → API → DB trên hosting. Chủ dự án đã duyệt kết quả thử nghiệm ngày 10/12/2026. Mẫu LIVE cung cấp một kết quả hợp lệ để đánh giá tính khả thi. Billing và hosting chưa được thực hiện.

## Phương án hosting đã duyệt · 10/12/2026

Phương án đã duyệt dùng **hai Render Free Web Services cho Next.js và NestJS, cùng một PostgreSQL thử trên Neon Free**. Chọn Singapore nếu cả hai tài khoản có region này. Phương án nhằm thu số đo cho hai ứng dụng triển khai riêng, luồng HTTP giữa chúng và truy vấn PostgreSQL qua pool. Vercel vẫn là ứng viên trong SAD. Gói Vercel Hobby giới hạn ở sử dụng cá nhân phi thương mại. Render mô tả gói Free dành cho thử công nghệ và có thể tự ngủ sau 15 phút không có request. Dự kiến chi 0 VND khi dashboard xác nhận cả ba tài nguyên dùng Free, còn quota và không yêu cầu phương thức thanh toán. Nếu cần thẻ, nâng gói hoặc phát sinh phí, dừng để trình chủ dự án. [Render Free](https://render.com/docs/free) · [Render regions](https://render.com/docs/regions) · [Neon plans](https://neon.com/docs/introduction/plans) · [Neon regions](https://neon.com/docs/introduction/regions) · [Vercel Hobby](https://vercel.com/docs/plans/hobby)

### Luồng và dữ liệu thử

`Trình duyệt → Next.js POST /api/spike/db → NestJS POST /spike/db → PostgreSQL SELECT → HTTP response`

- Dùng một bảng probe với một bản ghi A01 giả, seed bằng thao tác riêng trên DB thử. Tài khoản runtime chỉ có quyền đọc bảng probe. NestJS dùng một pool nhỏ với kết nối pooled và TLS. Cấu hình kết nối direct giới hạn cho bước tạo bảng/seed. Mỗi request có request ID và phản hồi đúng mã mẫu để đối chiếu đã truy vấn DB thật. [Neon pooling](https://neon.com/docs/connect/connection-pooling)
- Render Free Web Service có địa chỉ HTTPS công khai và không nhận private network ingress. Next.js giữ API origin và khóa nội bộ ở server, NestJS kiểm khóa trước khi truy vấn. Giới hạn màn hình thử bằng mã truy cập tạm thời. Giá trị nhập được gửi qua POST. Secret DB và khóa nội bộ lưu qua biến môi trường của dịch vụ, log chỉ ghi request ID, status và thời gian. Fixture giả phục vụ phép thử, mỗi endpoint sức khỏe chỉ trả trạng thái kỹ thuật. [Giới hạn Render Free](https://render.com/docs/free)
- Đề xuất thay đổi trong `spikes/en-02/` gồm thêm `apps/api/src/db/db-probe.service.ts`, `apps/api/src/db/seed-probe.sql`, `apps/web/app/api/spike/db/route.ts` và `.env.example` chỉ có tên biến. Cập nhật `apps/api/src/main.ts`, `apps/api/src/spike.controller.ts`, `apps/web/app/page.tsx`, manifest API/web, lockfile và README để chạy theo biến `PORT` trên host và giữ đường loopback khi chạy local. Dùng bản thử riêng trong phạm vi spike. Trình phạm vi Git và đích triển khai trước khi dùng Git để chuyển mã lên hosting.

### Phép đo và điều kiện GO

1. **Smoke test và quyền truy cập.** Kiểm tra health của cả hai app, NestJS từ chối request thiếu khóa, request hợp lệ qua Next.js đọc được bản ghi A01 và có request ID khớp. Kiểm cách proxy báo lỗi khi API/DB tạm không sẵn sàng.
2. **Đo khi nguội và khi ấm.** Chờ ít nhất 15 phút không có traffic thử, đo lượt đầu. Sau đó chạy ba lượt tuần tự khi cả hai dịch vụ đang hoạt động. Ghi build hoặc revision, tier, region, trạng thái HTTP, thời gian end-to-end, đoạn Next.js → NestJS và thời gian kết nối/truy vấn DB. Nếu lần gọi đầu trả trang chờ hoặc timeout, ghi kết quả đó và thời gian tới khi đọc DB được. Các mẫu khi ấm được dùng để xem luồng xử lý, mẫu nguội để xem tác động của gói Free. [Render Free](https://render.com/docs/free)
3. **Kết luận.** Chấp nhận bằng chứng kết nối khi ba lượt khi ấm đều đọc đúng fixture, route thử thực thi kiểm quyền, log có đủ thời gian theo chặng và tài khoản xác nhận chi phí 0 VND. Nếu lượt nguội vượt deadline đồng bộ 90 giây, ghi giới hạn của gói hiện tại và giữ quyết định staging chờ hướng xử lý. Phép thử này đo luồng web → API → PostgreSQL, dùng số đo Gemini LIVE local 10,76 giây làm kết quả riêng. Nếu cần bằng chứng Gemini tích hợp trên hosting cho AC2, trình một lượt thử riêng để chủ dự án duyệt. RD-EN-02 chỉ kết luận theo số liệu thực tế thu được.

### Kiểm chứng local trước triển khai · 10/12/2026

Đã chạy mẫu thử build với hai tiến trình Next.js và NestJS cùng PostgreSQL 16.10 trên loopback. DB tạm riêng dùng bản ghi A01 và role có SELECT, thiếu quyền INSERT. Build và typecheck qua cả hai ứng dụng. Hai route lần lượt trả HTTP 401 khi thiếu token tương ứng. Cả ba lượt đọc đúng A01 với HTTP 200. Khi dừng PostgreSQL, Next.js trả HTTP 503 cùng request ID.

- Lượt local 1 · 82 ms end-to-end, 75 ms Next.js → NestJS, 51 ms truy vấn PostgreSQL gồm lấy kết nối.
- Lượt local 2 · 17 ms end-to-end, 10 ms Next.js → NestJS, 2 ms PostgreSQL.
- Lượt local 3 · 30 ms end-to-end, 17 ms Next.js → NestJS, 1 ms PostgreSQL.

Các số đo này là kiểm chứng trước triển khai ở local. Render và Neon đang yêu cầu xác thực. Cần quyền vào workspace/project miễn phí và phê duyệt Git cho nguồn build trên nhánh riêng. Phần kết quả triển khai và số đo hosting được ghi ở mục kế tiếp. [Cấu hình hai dịch vụ và cách đo](../../spikes/en-02/README.md)

### Kết quả triển khai Render Free + Neon Free · 10/12/2026

Next.js và NestJS chạy trên hai Render Web Services với compute Free tại Singapore, commit `99f626b` trên nhánh `spike/en-02-hosting`, auto-deploy tắt. Neon xác nhận tổ chức gói Free. PostgreSQL 17 ở Singapore có một dòng demo A01, với role runtime kiểm chứng có quyền SELECT và thiếu quyền INSERT/CREATE ở schema thử. PostgreSQL được nạp qua SQL HTTPS của Neon sau khi kết nối trực tiếp từ máy kiểm thử không xác minh được chuỗi chứng chỉ. NestJS triển khai dùng pooled PostgreSQL qua TLS với xác minh chứng chỉ. Hai endpoint trả 401 khi thiếu khóa. Lượt smoke có khóa trả 200 trong 330 ms và đọc đúng A01. [Màn hình thử](https://sao-viet-en02-web.onrender.com/db)

- **Nguội · HTTP 200.** Sau 16 phút không gửi request thử, thời gian toàn luồng **32.500 ms**, Next.js → NestJS **18.632 ms**, kết nối và truy vấn PostgreSQL **1.152 ms**. Cả Next.js và NestJS ghi log khởi động mới trong cửa sổ của lượt này.
- **Ấm 1 · HTTP 200.** Toàn luồng **257 ms**, Next.js → NestJS **99 ms**, PostgreSQL **3 ms**.
- **Ấm 2 · HTTP 200.** Toàn luồng **200 ms**, Next.js → NestJS **98 ms**, PostgreSQL **4 ms**.
- **Ấm 3 · HTTP 200.** Toàn luồng **111 ms**, Next.js → NestJS **43 ms**, PostgreSQL **2 ms**.

Cả bốn lượt đọc đúng A01, 3 ngày, 40 khách. Mỗi request ID xuất hiện ở cả hai dịch vụ trong Render logs. Đây là số đo HTTP từ máy kiểm thử. Không có thao tác bật billing hoặc thêm phương thức thanh toán. Phép thử kết nối hosting đạt các điều kiện đã duyệt, gồm lượt nguội dưới 90 giây. Độ trễ Gemini LIVE 10,76 giây là số đo local trực tiếp riêng. Phép đo Gemini tích hợp trên staging là điều kiện trước khi bật LIVE.

## Đối chiếu RD-EN-02 · 11/12/2026

Chủ dự án đã duyệt kết quả hosting ngày 11/12/2026. Đối chiếu các bước và kết quả kỳ vọng tại Test_Cases, dòng 287. [Workbook kiểm thử](../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx)

- **AC1 · Có bằng chứng thử.** A01 dùng dữ liệu giả. Project Gemini Free được xác nhận trước thử với 20 RPM, 300.000 TPM, 600 RPD, 0 lượt đã dùng. Một phản hồi LIVE tiếng Việt đạt kiểm schema đầy đủ và quy tắc lịch trình, hai lượt còn lại trả 400 và 503. MOCK 429 và timeout đạt. Kết quả 1/3 chưa đáp ứng mục tiêu ba phản hồi hoàn chỉnh.
- **AC2 · Có bằng chứng triển khai và hai phép đo riêng.** Commit `99f626b` chạy Next.js → NestJS → Neon PostgreSQL 17 trên Render Free tại Singapore. Bốn lượt đọc A01 đúng, lượt nguội 32,50 giây và ba lượt ấm 257, 200, 111 ms. Số đo AI 10,76 giây là từ máy local tới Gemini. Luồng tích hợp Gemini trên hosting còn chờ phép đo trước khi bật LIVE trên staging. Host Free dùng cho môi trường thử nội bộ. Quyền sử dụng và chi phí vận hành production là quyết định riêng. [Render Free](https://render.com/docs/free) · [Vercel Hobby](https://vercel.com/docs/plans/hobby)
- **AC3 · Quyết định đã duyệt.** Ngày 11/12/2026, chủ dự án chọn Gemini 3.1 Flash-Lite và staging Render Free + Neon Free, giữ LIVE tắt. Hồ sơ quyết định ghi fallback, quản lý secret và giới hạn chi phí. Giữ mặc định MOCK cho thử nghiệm và LIVE OFF trên staging trong lúc chưa đủ điều kiện. Các phép thử dùng gói Free, không có thao tác bật billing hoặc thêm thẻ. Mọi khoản có phí cần duyệt riêng trong trần 500.000 VND của EN-01. [Quyết định trong DECISIONS](DECISIONS.md#en-02-adapter-staging)

**Kết luận.** RD-EN-02 đạt ở phạm vi cổng chuẩn bị. Hồ sơ có bằng chứng AI và kết nối hosting, quyết định adapter/staging đã duyệt và LIVE trên staging vẫn tắt. Mục tiêu ba phản hồi LIVE hoàn chỉnh và phép đo AI tích hợp trên staging còn chờ trước khi bật LIVE. Learning Checkpoint đã đạt và chủ dự án xác nhận hiểu ngày 11/12/2026. [Learning Log EN-02](LEARNING-LOG.md#en-02)

## Phê duyệt hoàn thành · 11/12/2026

Chủ dự án xác nhận “Tôi duyệt hoàn thành EN-02”. Trạng thái EN-02 là **Done** sau khi RD-EN-02 đạt ở phạm vi cổng chuẩn bị và chủ dự án xác nhận Learning Checkpoint. Quyết định staging giữ **LIVE OFF**. [TASKS](TASKS.md#en-02) · [PROGRESS](PROGRESS.md)
