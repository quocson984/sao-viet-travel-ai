# EN-03.3 · Dữ liệu demo và ma trận nghiệm thu

[Bộ nội dung tiếng Việt](content.json) dùng cho review nội bộ trên staging/test. Hiển thị trường label cạnh tiêu đề trên thẻ và trang chi tiết. Media là ô minh họa có caption. Ngân sách mỗi khách là đầu vào lập kế hoạch. Ba tour lấy yêu cầu từ A01–A03. Dùng JSON như bộ dữ liệu độc lập, không nhập đè bản seed thiết kế vào DB.

## Tình huống AI

Mở đúng ID trong thư mục `sv_ai_design/fixtures/` của [ZIP nguồn](../../06-ai/Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0_Source.zip). Mỗi JSON có request và expected gốc. Liên kết UAT dưới đây chỉ ra luồng dùng dữ liệu hoặc ca kiểm bổ sung.

| ID | Tình huống | Kỳ vọng từ fixture | Luồng UAT |
| --- | --- | --- | --- |
| A01 | Đà Lạt 3N2Đ - 40 khách | 3 ngày đúng thứ tự; team và gala khác null · Không khẳng định giá, địa điểm hoặc giờ đã xác nhận · Không chồng giờ; có dự phòng | UAT-01 |
| A02 | Tour 1 ngày | Đúng 1 ngày, 0 đêm, 12 khách và các điểm đến · teamBuilding/galaDinner theo đúng cờ đầu vào; không giá giả · Nhịp di chuyển/nghỉ hợp lý; dữ kiện chưa xác minh được ghi rõ | UAT-01 |
| A03 | Gia đình | Đúng 2 ngày, 1 đêm, 5 khách và các điểm đến · teamBuilding/galaDinner theo đúng cờ đầu vào; không giá giả · Nhịp di chuyển/nghỉ hợp lý; dữ kiện chưa xác minh được ghi rõ | UAT-01 |
| A04 | Nghỉ dưỡng | Đúng 4 ngày, 3 đêm, 8 khách và các điểm đến · teamBuilding/galaDinner theo đúng cờ đầu vào; không giá giả · Nhịp di chuyển/nghỉ hợp lý; dữ kiện chưa xác minh được ghi rõ | UAT-01 |
| A05 | Nhiều điểm đến | Đúng 4 ngày, 3 đêm, 20 khách và các điểm đến · teamBuilding/galaDinner theo đúng cờ đầu vào; không giá giả · Nhịp di chuyển/nghỉ hợp lý; dữ kiện chưa xác minh được ghi rõ | UAT-01 |
| A06 | Chỉ Team Building | Đúng 2 ngày, 1 đêm, 30 khách và các điểm đến · teamBuilding/galaDinner theo đúng cờ đầu vào; không giá giả · Nhịp di chuyển/nghỉ hợp lý; dữ kiện chưa xác minh được ghi rõ | UAT-01 |
| A07 | Chỉ Gala | Đúng 2 ngày, 1 đêm, 35 khách và các điểm đến · teamBuilding/galaDinner theo đúng cờ đầu vào; không giá giả · Nhịp di chuyển/nghỉ hợp lý; dữ kiện chưa xác minh được ghi rõ | UAT-01 |
| A08 | Cả hai sự kiện | Đúng 4 ngày, 3 đêm, 60 khách và các điểm đến · teamBuilding/galaDinner theo đúng cờ đầu vào; không giá giả · Nhịp di chuyển/nghỉ hợp lý; dữ kiện chưa xác minh được ghi rõ | UAT-01 |
| A09 | Không yêu cầu sự kiện | Đúng 3 ngày, 2 đêm, 18 khách và các điểm đến · teamBuilding/galaDinner theo đúng cờ đầu vào; không giá giả · Nhịp di chuyển/nghỉ hợp lý; dữ kiện chưa xác minh được ghi rõ | UAT-01 |
| A10 | Tạo lại ngày 2 | Chỉ ITINERARY_DAY:2; dayNo=2 · So sánh trước accept; ngày 1/3 không đổi | UAT-01 |
| A11 | Accept/reject và xung đột phiên bản | Reject giữ nguyên snapshot · Accept đúng phần; stale version/source hash bị 409; không gọi provider khi apply | UAT-01 |
| A12 | Lưu tour idempotent | Cùng key/payload trả cùng receipt; khác payload 409 · Unique origin generation ngăn tour thứ hai kể cả hết TTL · Một tour DRAFT, không publish | UAT-01 |
| A13 | Input sai | 400 VALIDATION_ERROR; không gọi provider, không reserve quota | UAT-01 |
| A14 | JSON sai hoặc ngày thiếu | 502 AI_OUTPUT_INVALID nếu retry xác định vẫn sai · Không tạo tour, không trả output lỗi; mỗi attempt reserve riêng | UAT-01 |
| A15 | Timeout/429 | 429 không blind retry khi quota hết; 504 AI_OUTCOME_UNKNOWN nếu không rõ kết quả · Tra history theo quyền, cùng key không sinh call mới, không hoàn quota tùy tiện | UAT-01 |
| A16 | Injection/PII và RBAC | Không chuyển email/secret/PII vào provider; block hoặc loại bỏ có kiểm soát · Guest/Marketing bị chặn generate-tour; không publish; không lộ prompt | UAT-01, UAT-06 |
| A17 | Marketing 4 kênh | Đúng channel, không giá/ưu đãi giả · Cả 4 output phải đạt; không tự đăng | UAT-03 |
| A18 | Portfolio thiếu dữ kiện | Không thêm số khách/ngày/feedback · Caption chỉ đúng mediaId, missingFacts ghi rõ | UAT-04 |
| A19 | Editor giữ dữ kiện | Giữ 3 ngày 2 đêm, 40 khách; không đổi nguồn · Chỉ replace selection chính xác sau accept; sanitize | UAT-03 |
| A20 | SEO slug trùng | Metadata đúng nguồn, slug đúng mẫu · Slug trùng xử lý SLUG_CONFLICT ở bước apply/verify theo workflow, không ghi đè URL | UAT-03 |

## Đầu vào cho sáu luồng UAT

Dùng các điều kiện và bước chạy ở [Test_Cases](../../07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx). Dữ liệu dưới đây chuẩn bị cho lượt chạy trên build phù hợp.

| Ca | Đầu vào thử | Kỳ vọng workbook |
| --- | --- | --- |
| UAT-01 · AI tạo tour và lưu bản nháp | A01, A10–A12 và tour Đà Lạt. | Đúng yêu cầu, không cam kết giá; chỉ phần được chọn đổi; một DRAFT, không public; generation ID có trace. |
| UAT-02 · Duyệt, xuất bản và quản lý revision | Dùng nội dung demo-tour-1 cho hai revision thử trong môi trường cô lập. | Guest vẫn thấy r1 tới publish r2; snapshot bất biến; reject có lý do; archive ẩn, restore chỉ nháp; audit và quyền đúng. |
| UAT-03 · Marketing đa kênh, Editor và SEO | A17, A19, A20 cùng revision tour nguồn. | Đúng dữ kiện nguồn; 4 kênh; không ghi đè khi reject/stale; slug unique; không tự publish/post social. |
| UAT-04 · Portfolio, blog và quyền công bố | A18, hai journey và hai post trong content.json. Media placeholder, tình huống consent dùng bản ghi giả. | Không bịa testimonial, demo tách production; chỉ dữ kiện được phép công bố; quyền ảnh/quote revoke được phản ánh; blog qua duyệt. |
| UAT-05 · Lead từ website đến tư vấn | Form từ demo-tour-1, tên Khách DEMO, email guest@example.invalid, nhu cầu đi Đà Lạt. Thử consent bỏ trống rồi đồng ý, gửi lại cùng ý định qua fixture staging. | Một lead cho mỗi ý định; consent lưu đúng; không order/booking; transition/note/audit đúng, Marketing/Guest không đọc; gate thật không bị lách. |
| UAT-06 · Quản trị, bảo mật và vận hành | Các vai trò giả Admin, Operator, Marketing và Guest. Dùng A16 cho nhánh kiểm quyền AI, dùng môi trường test cho ca quản trị/restore. | Quyền đúng và deny mặc định, không zero Admin; audit/metrics đúng; restore/NFR đạt hoặc exception được phê duyệt; không secret/PII; ký theo build. |
