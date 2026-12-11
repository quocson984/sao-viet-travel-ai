# LEARNING-ROADMAP — Học qua từng task

**Quy trình áp dụng cho task được giao từ 11/12/2026.** Giao mã task là duyệt phạm vi và Git cho task đó. Agent tự hoàn tất task thường. Với nghiệp vụ AI, tour hoặc cơ chế quan trọng, chủ dự án xác nhận Learning Checkpoint trước khi đóng task. Các bước duyệt từng phần trong kế hoạch ban đầu áp dụng khi chủ dự án yêu cầu. Xem [quy trình hiện hành](../../AGENTS.md#4-mandatory-development-workflow).

Chủ dự án đã duyệt kế hoạch học ngày 10/12/2026. Mục tiêu là bạn có thể viết lại một phần cốt lõi, lần theo dữ liệu qua các module và giải thích lỗi khi một điều kiện nghiệp vụ bị vi phạm.

## Lộ trình từ cơ bản đến nâng cao

1. **S1 · Đọc yêu cầu và mô tả một luồng.** Học thuật ngữ tour, journey, revision, lead, actor, FR và AC. Đọc HTTP/JSON bằng một request mẫu. Có thể bắt đầu bằng sơ đồ giấy.
2. **S2 · Đi từ trình duyệt tới DB.** Git, Node/pnpm, TypeScript, module/import, React component/form, Next.js route, NestJS controller/service/guard, SQL, migration và session. Theo một thao tác đăng nhập qua từng lớp.
3. **S3 · Tự xây luồng nghiệp vụ đầu tiên.** Lập mô hình FK, viết CRUD, SSR, validation, transaction, trạng thái, CAS và idempotency. Tự mô tả ai thấy gì khi có hai revision.
4. **S4 · Làm việc với dịch vụ bên ngoài.** Adapter, schema, prompt, quota, dispatch, timeout, UNKNOWN, diff và kiểm tra chất lượng. Dùng MOCK để học luồng, LIVE đã được duyệt để đánh giá chất lượng.
5. **S5 · Áp dụng lại kiến thức.** Dùng lại publishing cho journey/post, học consent theo mục đích, soạn nội dung dựa trên nguồn, CRUD lead và tổng hợp SQL. Bạn viết phần lớn nghiệp vụ.
6. **S6 · Đo, khôi phục và nghiệm thu.** Đo hiệu năng theo profile, rà quyền, đọc bằng chứng, restore, ký UAT. Đề xuất bạn tự thao tác một lần restore và một luồng UAT trong môi trường đã duyệt để kiểm tra khả năng tự vận hành.

## Quy trình học bắt buộc theo AGENTS.md

Theo [AGENTS.md §4](../../AGENTS.md), phần học gắn trực tiếp với Analyze → Teach → Propose → Implement → Explain → Verify → Learning Checkpoint → Document. Agent giảng khái niệm bằng tiếng Việt và liên hệ với task trước khi đề xuất code. Bạn duyệt phạm vi, tệp và bước triển khai, sau đó người được phân công mới viết phần đã duyệt. Agent dừng sau mỗi bước, giải thích từng tệp và lần theo luồng thực thi.

Mỗi task bên dưới có ba câu hỏi, bài tập áp dụng và bài tập viết mã nhỏ. Khi bước triển khai đã có code, Agent điều chỉnh câu hỏi theo hàm/class/decorator thực tế và có thể hỏi thêm tối đa hai câu. Bài tập nhỏ dùng fixture hoặc môi trường test được duyệt. Với task tài liệu, bài mô tả nghiệp vụ giúp hiểu trước, bài viết mã kiểm tra cách áp dụng quy tắc khi đã được duyệt phạm vi. Đề bài hiện tại là dự kiến và sẽ được cụ thể hóa cùng bước Propose.

Bạn tự trả lời và viết bài tập, Agent review và chỉ rõ hiểu sai, bạn sửa hoặc giải thích lại rồi xác nhận hiểu. Cập nhật [LEARNING-LOG](LEARNING-LOG.md) sau xác nhận này. Cần đủ DoD và quyết định hoàn thành của bạn để đóng task. Task tiếp theo chỉ bắt đầu khi bạn xác nhận hiểu và chọn bước tiếp theo. Kế hoạch dành thời gian cho việc ôn lại ngay trong task hiện tại.

Phân công dưới đây là đề xuất về người viết chính. Agent luôn hỗ trợ phân tích, giảng giải, review và kiểm chứng. Phần Agent triển khai vẫn cần bạn giải thích luồng và làm bài tập. Các prerequisite Git/terminal, JavaScript, TypeScript, HTTP/JSON, React và SQL được kiểm tra ở đầu S2. Kiến thức còn thiếu được bổ sung bằng ví dụ nhỏ trước khi dùng trong task, thời lượng được ghi để dự báo lại tiến độ.

## Sprint 1

<a id="en-01"></a>

### EN-01 · Chốt phạm vi và truy vết

**Phân công** · Bạn. **Kiến thức** · Actor, use case, FR, BR, AC và truy vết.

**Bài tập** · Vẽ luồng một Guest xin tư vấn, gắn từng bước với tác nhân, FR và một test.

**Bài tập viết mã nhỏ** · Viết một assertion trên fixture lead giả, kiểm trạng thái NEW và sự kiện đầu tiên sau thao tác lưu. Trong giai đoạn thiết kế, trình bày mã như bài tập để review, chờ duyệt trước khi đưa vào repo.

**Checkpoint**

1. Ai nhận được giá trị?
2. Điều gì chứng minh lead đã được nhận?
3. Nếu đổi MUST, ai duyệt và tài liệu nào cần cập nhật?

[Bước thực hiện và AC](TASKS.md#en-01)

<a id="en-02"></a>

### EN-02 · Thử nghiệm tính khả thi

**Phân công** · Cặp, Agent dựng phép đo. **Kiến thức** · HTTP, JSON Schema, timeout, quota và cold start.

**Bài tập** · Đọc hai kết quả spike trên cùng fixture và viết quyết định có dùng LIVE hay tiếp tục MOCK.

**Bài tập viết mã nhỏ** · Viết đoạn kiểm JSON output mẫu theo schema được chọn và in tên trường sai khi thiếu một trường bắt buộc.

**Checkpoint**

1. Vì sao JSON hợp lệ vẫn có thể sai lịch?
2. Đo giới hạn runtime ở đâu?
3. Bằng chứng nào đủ cho phép bật LIVE?

[Bước thực hiện và AC](TASKS.md#en-02)

<a id="en-03"></a>

### EN-03 · Nhận diện và dữ liệu demo

**Phân công** · Bạn. **Kiến thức** · Wireframe, fixture, dữ liệu thật và quyền ảnh.

**Bài tập** · Gắn nhãn hai journey demo, vẽ một CTA trên mobile và mô tả trạng thái gửi lỗi.

**Bài tập viết mã nhỏ** · Viết fixture chứa một journey demo và một phép kiểm bắt buộc nhãn demo trước khi hiển thị.

**Checkpoint**

1. Ảnh nào được phép đưa ra public?
2. Một journey demo được giới thiệu thế nào?
3. CTA giữ dữ liệu gì khi gửi lỗi?

[Bước thực hiện và AC](TASKS.md#en-03)

## Sprint 2

<a id="en-04"></a>

### EN-04 · Workspace và staging

**Phân công** · Agent viết cấu hình, bạn tái lập. **Kiến thức** · Git, terminal, Node/pnpm, TypeScript, workspace, migration, CI.

**Bài tập** · Từ sơ đồ workspace, giải thích các scripts rồi tự tái lập health và DB test theo README sau khi được duyệt.

**Bài tập viết mã nhỏ** · Tự thêm một script kiểm tra đã thống nhất vào workspace, giải thích đầu vào, lệnh chạy và điều kiện exit code.

**Checkpoint**

1. Package nào được import Prisma?
2. Vì sao cần migration thứ hai?
3. Readiness nên phản ứng thế nào khi AI tắt?

[Bước thực hiện và AC](TASKS.md#en-04)

<a id="us-01"></a>

### US-01 · Phiên nội bộ

**Phân công** · Cặp, bạn viết luồng đăng xuất. **Kiến thức** · HTTP cookie, xác thực, hash và thu hồi phiên.

**Bài tập** · Vẽ chuỗi logout của một trình duyệt rồi tự viết assertion cho phiên đã thu hồi.

**Bài tập viết mã nhỏ** · Viết test cho logout, gửi lại yêu cầu bằng phiên đã thu hồi và kiểm kết quả từ chối.

**Checkpoint**

1. Access và refresh khác nhau ở đâu?
2. Làm sao khóa tài khoản có hiệu lực ngay?
3. Tại sao reset token chỉ dùng một lần?

[Bước thực hiện và AC](TASKS.md#us-01)

<a id="us-02"></a>

### US-02 · Quyền và quản lý người dùng

**Phân công** · Bạn viết policy, Agent review đồng thời. **Kiến thức** · RBAC, quyền theo đối tượng, guard, transaction.

**Bài tập** · Lập ma trận bốn actor và viết một kiểm tra Marketing đọc lead bị từ chối.

**Bài tập viết mã nhỏ** · Viết một policy hoặc test quyền cho Marketing đọc lead, kiểm kết quả từ chối và dữ liệu trả về.

**Checkpoint**

1. Guest có hàng trong bảng role không?
2. Guard kiểm gì sau khi biết role?
3. Hai Admin cùng hạ quyền nhau được xử lý ở đâu?

[Bước thực hiện và AC](TASKS.md#us-02)

<a id="us-03"></a>

### US-03 · Vỏ ứng dụng và cấu hình public

**Phân công** · Bạn. **Kiến thức** · React component, layout, form có kiểm tra, DTO công khai.

**Bài tập** · Tự làm một trường cấu hình hotline với trạng thái chưa nhập và một giá trị sai.

**Bài tập viết mã nhỏ** · Tự viết validation cho hotline, thử giá trị hợp lệ, rỗng và sai định dạng theo contract.

**Checkpoint**

1. Ai được sửa cấu hình?
2. Public cần những trường nào?
3. Thay đổi menu có bảo vệ API không?

[Bước thực hiện và AC](TASKS.md#us-03)

<a id="us-04"></a>

### US-04 · Thu nhận và cấp quyền ảnh

**Phân công** · Cặp, Agent viết adapter storage. **Kiến thức** · MIME, ticket có hạn, object storage, FK, consent.

**Bài tập** · Theo vòng đời một ảnh từ upload đến thu hồi và viết kỳ vọng với URL ảnh cũ.

**Bài tập viết mã nhỏ** · Viết test finalize một file khai báo JPEG nhưng nội dung sai MIME, kiểm media record chưa được tạo.

**Checkpoint**

1. Khi nào mới lưu media record?
2. MIME khai báo có đủ chưa?
3. Khi thu hồi consent, lần đọc ảnh kế tiếp đi qua đâu?

[Bước thực hiện và AC](TASKS.md#us-04)

## Sprint 3

<a id="us-05"></a>

### US-05 · Phân loại tour

**Phân công** · Bạn. **Kiến thức** · SQL cơ bản, PK/FK, quan hệ nhiều-nhiều, unique.

**Bài tập** · Mô hình một tour có hai điểm đến rồi thiết kế test xóa điểm đến đang được dùng.

**Bài tập viết mã nhỏ** · Tự viết validation hoặc test chặn xóa điểm đến đang được tour tham chiếu.

**Checkpoint**

1. FK bảo vệ liên kết nào?
2. Slug cần unique trong phạm vi nào?
3. Điểm đến inactive ảnh hưởng danh sách public ra sao?

[Bước thực hiện và AC](TASKS.md#us-05)

<a id="us-06"></a>

### US-06 · Vòng đời bản nháp

**Phân công** · Bạn viết luồng nháp, Agent review giao dịch. **Kiến thức** · Entity, revision, transaction, khóa lạc quan.

**Bài tập** · Vẽ r1 live và r2 draft rồi tự soạn hai yêu cầu lưu cùng editVersion.

**Bài tập viết mã nhỏ** · Viết test hai lần cập nhật cùng editVersion, kiểm lần sau conflict và nháp không bị ghi đè.

**Checkpoint**

1. Guest đang thấy revision nào?
2. Nếu version cũ thì UI làm gì?
3. Vì sao ngân sách và giá bán cần hai trường riêng?

[Bước thực hiện và AC](TASKS.md#us-06)

<a id="us-07"></a>

### US-07 · Lịch trình và trình bày tour

**Phân công** · Bạn. **Kiến thức** · React state, form mảng, validation, đồng bộ ghi bảng con.

**Bài tập** · Tự đổi thứ tự hoạt động và tạo ca ngày trùng hoặc số ngày sai.

**Bài tập viết mã nhỏ** · Viết validator hoặc test cho lịch trình bị trùng số ngày, sau đó sửa fixture để ca hợp lệ đạt.

**Checkpoint**

1. Khi nào lịch trình hợp lệ?
2. Version nào bảo vệ thay đổi ở bảng con?
3. Cover và alt thuộc revision nào?

[Bước thực hiện và AC](TASKS.md#us-07)

<a id="us-08"></a>

### US-08 · Kiểm duyệt và phát hành

**Phân công** · Cặp, bạn viết bảng trạng thái. **Kiến thức** · Máy trạng thái, pointer, tính nguyên tử, outbox.

**Bài tập** · Diễn tập r1 live, r2 bị từ chối rồi được duyệt và sau đó archive, ghi điều Guest thấy tại từng bước.

**Bài tập viết mã nhỏ** · Viết test r2 bị reject khi r1 còn live, kiểm public vẫn trả r1 và audit có thao tác từ chối.

**Checkpoint**

1. Ai được đổi pointer?
2. Điều gì xảy ra nếu transaction thất bại?
3. Khi có working revision, quyết định restore nào còn mở?

[Bước thực hiện và AC](TASKS.md#us-08)

<a id="us-09"></a>

### US-09 · Khám phá tour

**Phân công** · Bạn. **Kiến thức** · Next.js App Router, SSR, tham số URL, phân trang, DTO.

**Bài tập** · Làm bộ lọc thử trên dữ liệu demo, xét kết quả trống và slug draft.

**Bài tập viết mã nhỏ** · Tự viết test bộ lọc danh mục kết hợp điểm đến trên fixture có tour live và draft.

**Checkpoint**

1. Bộ lọc đọc từ đâu?
2. Vì sao chỉ lọc status PUBLISHED có thể sai?
3. Vì sao preview không dùng route public?

[Bước thực hiện và AC](TASKS.md#us-09)

<a id="us-10"></a>

### US-10 · Form tư vấn

**Phân công** · Bạn viết form, cặp ở transaction. **Kiến thức** · Validation hai tầng, consent, idempotency, commit.

**Bài tập** · Vẽ kết quả cho ba lần gửi gồm cùng key/cùng body và cùng key/khác body.

**Bài tập viết mã nhỏ** · Viết test gửi lại cùng Idempotency-Key và payload, kiểm có đúng một lead và receipt nhất quán.

**Checkpoint**

1. Lúc nào được báo thành công?
2. Vì sao không dùng số điện thoại làm khóa unique?
3. Gate production nằm ở đâu?

[Bước thực hiện và AC](TASKS.md#us-10)

## Sprint 4

<a id="us-11"></a>

### US-11 · Sinh chương trình tour

**Phân công** · Cặp, bạn viết validator. **Kiến thức** · Hợp đồng provider, prompt có version, JSON Schema và validator nghiệp vụ.

**Bài tập** · Tự bắt lỗi tour đủ cấu trúc JSON nhưng thiếu ngày thứ ba.

**Bài tập viết mã nhỏ** · Viết validator hoặc test bắt output tour 3 ngày nhưng chỉ có 2 itinerary day.

**Checkpoint**

1. Lớp nào nhận input từ người dùng?
2. Quy tắc giờ chồng nhau nằm ở đâu?
3. Khi nào phải gắn cờ xác minh dữ kiện?

[Bước thực hiện và AC](TASKS.md#us-11)

<a id="us-12"></a>

### US-12 · Sự kiện và dịch vụ

**Phân công** · Bạn. **Kiến thức** · Kiểu dữ liệu theo nhánh, cờ lựa chọn và kiểm thử theo tổ hợp.

**Bài tập** · Viết bốn ví dụ có/không team building và gala, xác định phần dịch vụ tương ứng.

**Bài tập viết mã nhỏ** · Viết test có đủ bốn tổ hợp bật/tắt team building và gala, kiểm phần output tương ứng.

**Checkpoint**

1. Khi tắt cả hai cờ trả gì?
2. Kiểm lịch Gala ở đâu?
3. Trường nào chỉ là mục tiêu ngân sách?

[Bước thực hiện và AC](TASKS.md#us-12)

<a id="us-13"></a>

### US-13 · Hiệu chỉnh và lưu AI

**Phân công** · Bạn viết diff, cặp ở apply. **Kiến thức** · So sánh bản nháp, provenance, CAS và unique constraint.

**Bài tập** · Chấp nhận sửa ngày 2 rồi chứng minh ngày 1/3 giữ nguyên sau lưu lặp.

**Bài tập viết mã nhỏ** · Viết test apply riêng ngày 2, kiểm dữ liệu ngày 1 và 3 trước/sau giống nhau.

**Checkpoint**

1. Generation khác tour ở điểm nào?
2. Khi nào apply trả conflict?
3. Nếu key mới nhưng origin cũ thì phần nào đã rõ, phần nào chờ CR?

[Bước thực hiện và AC](TASKS.md#us-13)

<a id="us-14"></a>

### US-14 · Lịch sử và hạn mức

**Phân công** · Cặp, Agent viết phần giữ quota. **Kiến thức** · Giao dịch ngắn, counter bền vững, attempt và phân quyền lịch sử.

**Bài tập** · Mô phỏng hai request tranh slot cuối bằng bảng thời gian và viết kỳ vọng.

**Bài tập viết mã nhỏ** · Viết test hai request tranh slot quota cuối trên DB test, kiểm số attempt được reserve theo giới hạn.

**Checkpoint**

1. Đếm quota theo attempt hay generation?
2. Vì sao bộ đếm RAM không đủ?
3. Chi phí chưa có dữ liệu phải hiển thị gì?

[Bước thực hiện và AC](TASKS.md#us-14)

<a id="us-15"></a>

### US-15 · Chế độ lỗi AI

**Phân công** · Cặp, bạn viết UI lỗi. **Kiến thức** · Timeout, trạng thái UNKNOWN, retry hữu hạn và phục hồi.

**Bài tập** · So sánh lỗi trước dispatch với mất phản hồi sau dispatch rồi viết cách UI lấy trạng thái.

**Bài tập viết mã nhỏ** · Viết test mất phản hồi sau dispatch, kiểm trạng thái UNKNOWN và số lần gọi provider theo contract.

**Checkpoint**

1. Khi nào retry được phép?
2. UNKNOWN khác FAILED thế nào?
3. Người dùng tiếp tục soạn tour bằng cách nào?

[Bước thực hiện và AC](TASKS.md#us-15)

<a id="us-16"></a>

### US-16 · Đánh giá tour sinh ra

**Phân công** · Bạn chấm, Agent tập hợp kết quả. **Kiến thức** · Fixture và output live, rubric, mẫu số và bằng chứng.

**Bài tập** · Chấm một output Đà Lạt, chỉ ra một lỗi làm hỏng case dù văn phong tốt.

**Bài tập viết mã nhỏ** · Viết hàm tính rubric trên scorecard mẫu, kiểm tổng điểm, điểm an toàn và một case bị chặn bởi critical violation.

**Checkpoint**

1. Tiêu chí nào chặn dù tổng ≥8?
2. A11–A16 được kiểm thế nào?
3. Bằng chứng MOCK xác nhận được điều gì?

[Bước thực hiện và AC](TASKS.md#us-16)

## Sprint 5

<a id="us-17"></a>

### US-17 · Hồ sơ chuyến đã tổ chức

**Phân công** · Bạn. **Kiến thức** · Mô hình journey, quan hệ tùy chọn, consent theo mục đích.

**Bài tập** · Tạo hồ sơ demo có tour nguồn và hai ảnh với quyền khác nhau, xác định phần được công bố.

**Bài tập viết mã nhỏ** · Viết test quyền một ảnh hoặc testimonial bị revoke, kiểm trường đó bị loại khỏi public projection theo contract.

**Checkpoint**

1. Tour và journey khác nhau ở dữ liệu nào?
2. Ai xử lý tên đoàn hoặc testimonial?
3. Thu hồi ảnh ảnh hưởng màn hình nào?

[Bước thực hiện và AC](TASKS.md#us-17)

<a id="us-18"></a>

### US-18 · Bài viết và cẩm nang

**Phân công** · Bạn. **Kiến thức** · Rich text, làm sạch HTML, metadata, workflow dùng lại.

**Bài tập** · Tự soạn bài, sửa tiêu đề khi bài còn live và kiểm tra cả preview lẫn URL public.

**Bài tập viết mã nhỏ** · Tự viết test sanitize một đoạn rich text nguy hiểm, kiểm nội dung hợp lệ được giữ theo chính sách đã chọn.

**Checkpoint**

1. Ai viết blog?
2. Khi nào meta title công khai đổi?
3. Vì sao rich text phải được xử lý ở server?

[Bước thực hiện và AC](TASKS.md#us-18)

<a id="us-19"></a>

### US-19 · Nội dung theo kênh

**Phân công** · Bạn. **Kiến thức** · Snapshot nguồn, output theo kênh, provenance.

**Bài tập** · Biến một tour mẫu thành bốn nội dung, đánh dấu CTA hoặc phân cảnh và đối chiếu giá.

**Bài tập viết mã nhỏ** · Viết validator hoặc test phân biệt output SHORT_VIDEO với output FACEBOOK dựa trên schema kênh đã chọn.

**Checkpoint**

1. Mỗi kênh yêu cầu hình dạng gì?
2. Nếu nguồn đổi sau generate thì làm gì?
3. Ai có thể lưu bài website thành nháp?

[Bước thực hiện và AC](TASKS.md#us-19)

<a id="us-20"></a>

### US-20 · Bài viết từ journey

**Phân công** · Bạn. **Kiến thức** · Grounding bằng dữ kiện được phép trong snapshot, kiểm tra quyền đầu vào.

**Bài tập** · Viết một bài từ journey thiếu số khách và phản hồi, đánh dấu rõ chỗ trống.

**Bài tập viết mã nhỏ** · Viết test source journey thiếu testimonial, kiểm output không được bổ sung lời chứng không có nguồn.

**Checkpoint**

1. Dữ kiện nào được gửi?
2. AI làm gì khi thiếu lời chứng?
3. Ai kiểm quyền trước khi công bố?

[Bước thực hiện và AC](TASKS.md#us-20)

<a id="us-21"></a>

### US-21 · Chỉnh văn bản và metadata

**Phân công** · Bạn, Agent review thao tác trên HTML. **Kiến thức** · Chọn text node, giữ dữ kiện, version và slug unique.

**Bài tập** · Thử một đoạn lặp hai lần rồi reject đề xuất, kiểm cả văn bản lẫn SEO.

**Bài tập viết mã nhỏ** · Viết test selectedText xuất hiện hai lần, kiểm apply từ chối vị trí mơ hồ và bản gốc được giữ.

**Checkpoint**

1. Vì sao thay chuỗi toàn bài có thể sai?
2. Số liệu nào phải giữ?
3. Ai kiểm trùng slug sau khi AI gợi ý?

[Bước thực hiện và AC](TASKS.md#us-21)

<a id="us-22"></a>

### US-22 · Tiếp nhận và xử lý nhu cầu riêng

**Phân công** · Bạn. **Kiến thức** · State machine, audit event, phân trang, optimistic locking.

**Bài tập** · Vẽ hành trình lead từ NEW tới CLOSED, rồi thử yêu cầu mở lại dưới hai role.

**Bài tập viết mã nhỏ** · Tự viết test CLOSED sang NEW với Operator rồi Admin có lý do, kiểm quyền, phiên bản và event.

**Checkpoint**

1. Ai có quyền mở lại?
2. CONVERTED đại diện cho sự kiện nào?
3. Hai nhân viên sửa cùng version có thể cùng thành công không?

[Bước thực hiện và AC](TASKS.md#us-22)

<a id="us-23"></a>

### US-23 · Thống kê theo quyền

**Phân công** · Bạn. **Kiến thức** · Aggregate SQL, date range UTC, đếm trùng, DTO theo role.

**Bài tập** · Đếm tay tập fixture gồm nhiều note cho một lead rồi so với dashboard.

**Bài tập viết mã nhỏ** · Viết truy vấn hoặc test đếm lead có nhiều note, kiểm mỗi lead chỉ được đếm một lần.

**Checkpoint**

1. Join nào có thể nhân số lead?
2. Vì sao NULL khác 0?
3. Marketing được thấy số liệu nào theo policy?

[Bước thực hiện và AC](TASKS.md#us-23)

<a id="us-24"></a>

### US-24 · Điều hướng website

**Phân công** · Bạn. **Kiến thức** · Điều hướng, responsive, accessibility và trạng thái UI.

**Bài tập** · Dùng bàn phím đi từ trang chủ tới form tư vấn ở 360 px, mô tả focus khi lỗi.

**Bài tập viết mã nhỏ** · Tự viết test điều hướng bàn phím tới form liên hệ và kiểm nhãn, focus cùng thông báo lỗi.

**Checkpoint**

1. CTA dùng thông tin liên hệ nào?
2. Người dùng nhận biết lỗi form thế nào?
3. Nội dung journey nào đủ điều kiện xuất hiện?

[Bước thực hiện và AC](TASKS.md#us-24)

## Sprint 6

<a id="us-25"></a>

### US-25 · Kiểm soát truy cập và PII

**Phân công** · Cặp, bạn giải thích và xác nhận policy. **Kiến thức** · Ranh giới tin cậy, kiểm soát truy cập, vòng đời PII và log an toàn.

**Bài tập** · Lần theo một lead demo qua DB, notes, audit, dashboard và liệt kê trường phải che khi ẩn dữ liệu.

**Bài tập viết mã nhỏ** · Viết test truy cập trực tiếp API bằng role không được phép, kiểm response và trạng thái DB trước/sau.

**Checkpoint**

1. Ở bước nào kiểm quyền đối tượng?
2. Vì sao làm sạch một bảng chưa đủ?
3. Điều kiện nào cho phép mở lead thật?

[Bước thực hiện và AC](TASKS.md#us-25)

<a id="us-26"></a>

### US-26 · SEO, tốc độ và tiếp cận

**Phân công** · Cặp, Agent dựng đo, bạn diễn giải. **Kiến thức** · LCP, percentile, profile tải, SSR, cache và accessibility.

**Bài tập** · Đọc một báo cáo p95 và LCP, xác định phạm vi kết luận và tái hiện một lần đo.

**Bài tập viết mã nhỏ** · Viết assertion sitemap sau archive, kiểm URL đã gỡ không còn trong danh sách công khai.

**Checkpoint**

1. p95 800 ms mô tả điều gì?
2. Vì sao loại AI/upload khỏi mẫu?
3. Gỡ công bố ảnh hưởng sitemap như thế nào?

[Bước thực hiện và AC](TASKS.md#us-26)

<a id="us-27"></a>

### US-27 · Khôi phục và phát hành

**Phân công** · Cặp, Agent dựng runbook, bạn tự restore. **Kiến thức** · Backup, RPO/RTO, migration tương thích, rollback code.

**Bài tập** · Tự diễn tập khôi phục DB và một ảnh sang staging cô lập từ bản sao được cấp.

**Bài tập viết mã nhỏ** · Viết phép kiểm sau restore cho một tour và media mapping từ fixture, kiểm quan hệ và file ảnh đọc được.

**Checkpoint**

1. Mốc nào đo RPO?
2. Khi nào đã đạt RTO?
3. Rollback ứng dụng khác restore dữ liệu thế nào?

[Bước thực hiện và AC](TASKS.md#us-27)

<a id="us-28"></a>

### US-28 · Nghiệm thu theo vai trò

**Phân công** · Bạn nghiệm thu, Agent đối soát. **Kiến thức** · UAT, hồi quy, release candidate và bằng chứng nghiệm thu.

**Bài tập** · Tự chọn một MUST, lần ngược từ kết quả về yêu cầu, rồi lập biên bản GO hoặc NO-GO có lý do.

**Bài tập viết mã nhỏ** · Viết một test hồi quy nhỏ từ lỗi đã được xác nhận hoặc một MUST trong UAT, nêu assertion chứng minh AC tương ứng.

**Checkpoint**

1. Thiếu một LIVE case thì gate nào còn mở?
2. Ai đóng lỗi sau retest?
3. Điều kiện nào bắt buộc để bạn ký phát hành?

[Bước thực hiện và AC](TASKS.md#us-28)
