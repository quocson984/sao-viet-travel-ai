# EN-03 — Nhận diện và dữ liệu demo

Ngày 11/12/2026, chủ dự án cung cấp PDF logo gốc và duyệt triển khai riêng EN-03.1 theo phạm vi đã đề xuất trong cuộc trò chuyện. Hồ sơ này ghi kết quả kiểm kê của bước EN-03.1 và các đầu vào cho hai bước sau. EN-03 đang In progress. Chủ dự án đã xác nhận hiểu Learning Checkpoint EN-03.1 ngày 11/12/2026. [Task EN-03](TASKS.md#en-03)

## Phạm vi và nguồn đối chiếu

EN-03.1 tiếp nhận logo, kiểm tra PDF, xuất PNG phục vụ bàn giao, lập danh mục dữ liệu và ghi căn cứ sử dụng tài sản. EN-03.2 phụ trách chốt cách áp dụng nhận diện, wireframe và CTA. EN-03.3 phụ trách hoàn thiện fixture, ma trận AI/UAT và phép kiểm dữ liệu demo. Phạm vi được duyệt trong lượt này là EN-03.1.

| Nguồn | Vai trò trong EN-03.1 |
| --- | --- |
| [Product Backlog v1.0](../01-requirements/Sao_Viet_Travel_AI_Product_Backlog_User_Stories_v1.0.docx), EN-03 | AC1–AC3, Sprint 1, P0, 3 SP, phụ thuộc EN-01 |
| [SVTA-UX-001 v1.0](../09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx), Design System và các wireframe | Hình logo tham chiếu, bảng màu đề xuất, cách hiển thị nội dung demo |
| [Workbook kiểm thử](../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx), Test_Cases dòng 288 | RD-EN-03 yêu cầu đối chiếu logo/màu, đủ dữ liệu, nhãn demo, tách production và kiểm bộ AI/UAT |
| [Hồ sơ EN-01](EN-01-BASELINE.md) | Xác nhận dùng UX v1.0 và dữ liệu giả cho Phase 1 |

## Tài sản thương hiệu đã tiếp nhận

Chủ dự án cung cấp hai tệp trong thư mục `logo/`. PDF được lưu vào nhóm tài liệu UI/UX với tên gốc. PNG bàn giao được xuất trực tiếp từ PDF.

| Tài sản | Nguồn và trách nhiệm | Thông số đã kiểm tra |
| --- | --- | --- |
| PDF chủ dự án cung cấp | Tệp `logo/logo sao viet.pdf` trong workspace tiếp nhận | 17.867 byte, 1 trang A3 dọc, 841,8898 × 1.190,5512 pt |
| [PDF lưu trong hồ sơ thương hiệu](../09-ui-ux/brand/logo%20sao%20viet.pdf) | Bản lưu phục vụ truy vết và xuất ảnh | SHA-256 trùng bản chủ dự án cung cấp |
| PNG chủ dự án cung cấp | Tệp tham khảo `logo/logo sao viet.png` trong workspace tiếp nhận | 68.698 byte, 2.339 × 3.308 px, ảnh palette có thông tin alpha và lề trang lớn |
| [PNG dẫn xuất từ PDF](../09-ui-ux/brand/sao-viet-logo.png) | Ảnh bàn giao để bước thiết kế tiếp theo đánh giá cách sử dụng | 97.774 byte, 1.500 × 973 px, RGB, nền trắng, profile sRGB IEC61966-2.1 |

PDF có đường vector, gradient và chữ. Hai font nhúng có tên Times-Bold và UTMHelveBold. Metadata ghi CorelDRAW 2020, Corel PDF Engine 22.1.1.523 và tiêu đề `logo sao viet - ve lai.cdr`. Ngày metadata là 10/06/2026, ngày tiếp nhận trong dự án là 11/12/2026.

SHA-256 dùng để nhận biết nội dung tệp và phát hiện thay đổi khi sao chép. Căn cứ quyền sử dụng được ghi từ xác nhận của chủ dự án.

```text
logo/logo sao viet.pdf
docs/09-ui-ux/brand/logo sao viet.pdf
8853e3f99ce8c2af5efb253ffda0e2739ba90539a1e37f3856ef735a597bd77e

logo/logo sao viet.png
891d1b2de7ae457752768ac240598540b68cd742c746de67b17c878588795899

docs/09-ui-ux/brand/sao-viet-logo.png
d37d3c8ef73e74a72f4ba6cf3b3237699500a3ec6ced5f9bd35b5b0301c12773
```

## Đối chiếu logo với UX v1.0

Đã xem toàn bộ trang PDF, PNG nhận kèm, PNG dẫn xuất và hình logo nhúng trong đặc tả UX. Biểu tượng chữ S/V, ngôi sao, đường cong và máy bay phù hợp về hình thức. Tên hiển thị là SAO VIỆT, dòng phụ là SAOVIETTOURISM, khẩu hiệu là “KẾT NỐI HÀNH TRÌNH - NÂNG TẦM TRẢI NGHIỆM”. Kết luận này dựa trên kiểm tra trực quan.

| Quan sát | Ý nghĩa đối với bước tiếp theo |
| --- | --- |
| PDF dùng profile sRGB IEC61966-2.1 | Có căn cứ ghi hệ màu của tài sản nguồn |
| Màu chữ VIỆT và SAOVIETTOURISM khai báo `#0E5F1C` | Giá trị màu quan sát trong nội dung PDF |
| Các vùng xanh khác khai báo `#0E661C` và `#00631A` | Logo có nhiều sắc xanh |
| Màu khẩu hiệu khai báo `#D39A26`, hai gạch ngang `#D79F2B`, phần biểu tượng và chữ SAO có gradient vàng | Logo có nhiều sắc vàng và chuyển sắc |
| UX đề xuất Primary `#12612D`, Accent `#D9A323` | EN-03.2 cần chốt cách phối màu giao diện với tài sản logo |

Các giá trị PDF trên được đọc từ lệnh tô màu RGB. EN-03.1 ghi nhận chúng làm bằng chứng nguồn. Bảng màu, font, kích thước hiển thị và khoảng thở của giao diện được review tại EN-03.2.

## Cách tạo PNG dẫn xuất

Luồng thực hiện là PDF nguồn → sao chép vào `docs/09-ui-ux/brand/` → Poppler render trang 1 ở 144 DPI → xác định vùng có nét vẽ trên nền trắng → cắt lề trang → lưu PNG có profile sRGB của PDF → mở lại để kiểm tra.

Trang render có kích thước 1.684 × 2.382 px. Vùng có nét vẽ là `(108, 720, 1576, 1661)`, theo tọa độ pixel từ góc trên trái với cạnh phải/dưới loại trừ. Khung cắt là `(92, 704, 1592, 1677)`, tạo lề trắng 16 px quanh nội dung và ảnh 1.500 × 973 px. Việc xuất ảnh giữ tỷ lệ nét vẽ và toàn bộ tên, biểu tượng, dòng phụ, khẩu hiệu. Lề 16 px trong ảnh dẫn xuất là thông số xuất ảnh, quy tắc khoảng thở trên giao diện thuộc EN-03.2.

Lệnh render đã chạy bằng Poppler trong runtime đi kèm Codex. Để tái lập bước render tại gốc repository, dùng lệnh dưới đây. Ảnh trang đầy đủ được ghi vào thư mục tạm của Windows.

```powershell
$popplerPath = 'C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1209-1414-0_26.1209.1414.0_x64__3k8sg7r9htsxt\dependencies\native\poppler\Library\bin\pdftoppm.exe'
& $popplerPath -r 144 -singlefile -png 'docs/09-ui-ux/brand/logo sao viet.pdf' "$env:TEMP\svta-logo-review"
```

## Kiểm kê dữ liệu và căn cứ sử dụng

| Nhóm | Nguồn và hiện trạng | Căn cứ sử dụng, phần cần chuẩn bị |
| --- | --- | --- |
| Logo | PDF và PNG do chủ dự án cung cấp ngày 11/12/2026 | Chủ dự án duyệt lưu, đối chiếu và xuất PNG trong EN-03.1. Tệp bàn giao kèm thông tin hình ảnh và metadata, hồ sơ hiện có căn cứ là xác nhận trong cuộc trò chuyện |
| Tour | [seed_demo.sql](../04-database/sv_db_design/sql/seed_demo.sql) có 3 tour, tiêu đề DEMO tour 1–3, đều `is_demo=true` | Dữ liệu giả theo phạm vi EN-01 đã duyệt. Ba tour đều dùng mẫu Đà Lạt 3N2Đ/40 khách/3 triệu, lịch trình mới có tiêu đề ngày. EN-03.3 bổ sung nội dung đủ để review và đa dạng tình huống theo UX |
| Journey | Cùng seed có 2 journey, `is_demo=true`, tiêu đề có DEMO, activity_facts ghi giả lập | Dữ liệu giả theo phạm vi EN-01. EN-03.3 hoàn thiện nội dung và nhãn tiếng Việt để người xem nhận biết hồ sơ demo |
| Bài viết | Cùng seed có 2 post, `is_demo=true`, nội dung mẫu ngắn | EN-03.3 bổ sung tiêu đề, trích đoạn và thân bài phục vụ review giao diện |
| Ảnh tour/journey/blog | Kiểm kê tệp ảnh rời hiện có tìm thấy logo và sơ đồ ERD. Wireframe trong UX dùng hình minh họa. Seed có 0 INSERT media và 0 INSERT consent_records | Đầu vào hiện có là placeholder minh họa trong UX. Ảnh thật cần nguồn, chủ sở hữu, phạm vi sử dụng và xác nhận quyền tương ứng trước khi đưa vào bộ dữ liệu |
| AI | [ZIP nguồn AI v1.0](../06-ai/Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0_Source.zip) có 20 JSON A01–A20, ID duy nhất | Fixture giả và output tham chiếu theo thiết kế. EN-03.3 đối chiếu request, expected và liên kết UAT |
| UAT | Workbook có UAT-01–06 | Nguồn cho ma trận dữ liệu/expected tại EN-03.3, sau đó thực thi khi chức năng liên quan sẵn sàng |
| Lead và liên hệ | Seed có 0 INSERT leads. Ba tài khoản mẫu dùng email `example.invalid` và password hash vô hiệu | Phạm vi demo đã duyệt dùng liên hệ hư cấu. Hotline/Zalo/địa chỉ doanh nghiệp cần giá trị do chủ dự án xác nhận khi cấu hình thương hiệu |

Seed có điều kiện tên database kết thúc bằng `_dev`, `_test` hoặc `_staging` và cờ `svta.allow_demo_seed=yes`. Cả 7 root tour/journey/post đều có `is_demo=true`. Các public view trong migration integrity lọc bản ghi demo. Đây là căn cứ thiết kế cho việc tách dữ liệu demo và production. [Seed](../04-database/sv_db_design/sql/seed_demo.sql) · [Public views](../04-database/sv_db_design/prisma/migrations/202612070002_integrity/migration.sql)

A01 có request TP. Hồ Chí Minh → Đà Lạt, 3 ngày/2 đêm, 40 khách, `budgetPerPersonVnd="3000000"`, Team Building và Gala Dinner. Ngân sách mục tiêu phục vụ thiết kế lịch trình. Giá tham khảo công khai được kiểm tra theo quy trình nghiệp vụ riêng.

## Kết quả kiểm chứng EN-03.1

Ngày kiểm tra 11/12/2026. Dùng runtime Python và Poppler đi kèm Codex, pypdf/Pillow để đọc metadata và kiểm ảnh, openpyxl để đọc dòng test. Các kiểm tra dưới đây thực hiện trên tệp local.

Đã chạy 19 assertion bằng Python, kết quả 19/19 đạt, bao gồm kiểm tính toàn vẹn tệp, thông số PNG, vùng cắt khớp từng pixel với trang render, kiểm kê seed/fixture/UAT và liên kết tài liệu. Đã kiểm 113 liên kết local trong năm tệp Markdown tạo/sửa, tất cả trỏ đến tệp hiện có. `git diff --check` đạt. Đây là bằng chứng kiểm tra tài sản, dữ liệu thiết kế và tài liệu.

| Phép kiểm | Kết quả và giới hạn |
| --- | --- |
| SHA-256 PDF nguồn và bản lưu | Trùng nhau, cùng 17.867 byte |
| Đọc và render PDF | Đọc được 1 trang, có vector/gradient, hai font nhúng và profile sRGB. Render Poppler thành công |
| PNG dẫn xuất | Mở lại được, RGB, 1.500 × 973 px, có profile sRGB và đủ phần hình/chữ qua review trực quan |
| Đối chiếu hình trong UX | Phù hợp về biểu tượng, tên, dòng phụ và khẩu hiệu qua review trực quan |
| Kiểm kê SQL | Có 3 tour, 2 journey, 2 post, đủ 7 cờ demo và điều kiện môi trường. Đây là kiểm tra tĩnh SQL |
| Kiểm kê AI | Đọc được JSON A01–A20, đủ 20 ID duy nhất và request A01 khớp tình huống baseline |
| RD-EN-03 | Test_Cases dòng 288 đã đối chiếu. Execution dòng 288 hiện `NOT_RUN`, phần kiểm tra đầy đủ của EN-03 còn chờ EN-03.2/03.3 |

Trạng thái AC1 là đã tiếp nhận/lưu logo và có PNG dẫn xuất, phần nhận diện/wireframe/CTA thuộc EN-03.2. AC2 và AC3 đã có danh mục đầu vào, phần chuẩn bị fixture thuộc EN-03.3. Kết quả Learning Checkpoint EN-03.1 được ghi bên dưới.

Để tự kiểm tra, mở PDF trong thư mục brand, sau đó mở PNG ở mức zoom 100% để xem dấu tiếng Việt, dòng phụ và khẩu hiệu. Chạy hai lệnh PowerShell từ gốc repository và so kết quả với SHA-256 đã ghi ở trên.

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath 'docs/09-ui-ux/brand/logo sao viet.pdf'
Get-FileHash -Algorithm SHA256 -LiteralPath 'docs/09-ui-ux/brand/sao-viet-logo.png'
```

## Learning Checkpoint của EN-03.1

1. Hai tệp có cùng SHA-256 giúp xác nhận điều gì trong bước sao chép logo? Căn cứ quyền sử dụng được lấy từ đâu?
2. Vì sao cần ghi cả màu trong PDF và token Primary/Accent của UX?
3. Hai journey giả lập cần được giới thiệu thế nào khi dùng trong bản demo?

Bài tập nhỏ là viết hàm JavaScript `isAssetCopyValid(sourceHash, storedHash)`, trả `true` khi cả hai đầu vào là SHA-256 hợp lệ và bằng nhau, chấp nhận chữ hoa/chữ thường trong chuỗi hex. Hãy đưa ba ví dụ gọi hàm gồm cùng hash, khác hash và hash thiếu ký tự. Chủ dự án gửi bài trong cuộc trò chuyện để Agent review.

### Kết quả Learning Checkpoint · 11/12/2026

Chủ dự án xác nhận “Tôi xác nhận đã hiểu Learning Checkpoint EN-03.1” sau khi trả lời đúng ba câu và hoàn thành bài tập.

1. SHA-256 trùng nhau là bằng chứng bản lưu giữ nguyên nội dung PDF. Căn cứ sử dụng logo trong EN-03.1 là xác nhận của chủ dự án khi cung cấp tệp và duyệt lưu, đối chiếu, xuất PNG.
2. Màu trong PDF dùng để đối chiếu nhận diện gốc. Token Primary và Accent trong UX lần lượt dùng cho thành phần chính và điểm nhấn của giao diện ở EN-03.2.
3. Hai journey giả lập cần nhãn “DEMO – Nội dung mô phỏng” cạnh tiêu đề trên thẻ danh sách và trang chi tiết để người mở từ liên kết trực tiếp cũng nhận biết được.

Bài tập `isAssetCopyValid` đạt sau khi bổ sung kiểm tra kiểu chuỗi trước regex và so sánh hoa thường. Đã chạy lại bằng Node.js. Bốn ca lần lượt trả về `true`, `false`, `false`, `false` cho cùng hash khác cách viết hoa, hai hash khác nhau, hash thiếu ký tự và đầu vào là mảng.

Ghi kết quả tại hồ sơ này theo yêu cầu của chủ dự án về việc bỏ qua Learning Log riêng cho EN-03.1. Chủ dự án đã duyệt commit và push cho phần triển khai EN-03.1 trước đó. Điểm dừng hiện tại là cuối EN-03.1 theo phạm vi đã duyệt.

Commit message đề xuất cho bước này là `docs: inventory EN-03 brand assets and demo sources`.
