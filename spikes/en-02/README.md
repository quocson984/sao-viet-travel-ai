# EN-02 · Spike local/mock

Mẫu thử lấy request và response tham chiếu A01 từ AI Source ZIP. Route thử chỉ nhận mã ca mô phỏng. Next.js chạy ở cổng 3022, NestJS ở cổng 3023. Cả hai lắng nghe trên loopback. [Phương án EN-02](../../docs/08-planning/EN-02-SPIKE-PLAN.md)

## Chạy lại

Mở terminal tại `spikes/en-02` với Node.js 24 và pnpm 11.9.0.

```powershell
pnpm install --frozen-lockfile
pnpm -r build
pnpm -r typecheck
```

Chạy hai tiến trình ở hai terminal riêng, cùng thư mục hiện tại.

```powershell
pnpm --filter @sv-spike/api start
```

```powershell
pnpm --filter @sv-spike/web start
```

Mở [màn hình thử local](http://127.0.0.1:3022) và chọn **Vượt quota (429)**. Sau khi bấm **Chạy ca thử**, kết quả hiển thị HTTP 429 và ca đã chọn vẫn giữ nguyên. Chọn **Hết thời gian sau khi gửi** để xem HTTP 504 và `outcome: UNKNOWN`. Chạy `node check-mock.mjs` trong terminal thứ ba để kiểm tra cả chín ca qua Next.js. Dừng hai tiến trình bằng Ctrl+C.

## Đọc luồng code

- `apps/web/app/page.tsx` giữ ca đang chọn bằng React state. Màn hình gửi mã ca tới route Next.js khi người dùng bấm nút.
- `apps/web/app/api/spike/route.ts` chuyển JSON qua NestJS loopback và trả lại HTTP status cùng nội dung phản hồi.
- `apps/api/src/main.ts` tạo module NestJS và đăng ký controller/service. `spike.controller.ts` dùng `@Get` cho health check và `@Post` cho route thử, rồi truyền ca hợp lệ xuống service.
- `apps/api/src/ai/ai-spike.service.ts` tạo lỗi mô phỏng, parse JSON, kiểm JSON Schema bằng Ajv và kiểm riêng số ngày, thứ tự giờ và hai phần sự kiện trong fixture. `AbortSignal.timeout` áp dụng deadline 300 ms cho ca local. Bộ đếm attempt và slot ở đây biểu diễn riêng một lần chạy thử.
- `apps/api/src/fixtures/A01.json` và `schemas/outputs/TourSuggestion.json` giữ nội dung tham chiếu từ bộ nguồn thiết kế. `check-mock.mjs` gửi chín request thật qua route Next.js và kiểm HTTP status, mã lỗi, số lượt, hình dạng kết quả và trạng thái timeout.

HTTP status và mã chi tiết của ca thử thuộc route spike. Adapter sản phẩm sẽ ánh xạ về hợp đồng OpenAPI đã duyệt. Kết quả lượt gọi và slot ở đây dùng cho mô phỏng. Luồng PostgreSQL có phép thử riêng ở phần dưới. Mẫu MOCK giữ slot trong bộ nhớ của mỗi lượt thử.

## Phép đo PostgreSQL trên hosting

Hai dịch vụ Render dùng cùng source root `spikes/en-02` và hai lệnh start riêng. Chọn Node.js 24, pnpm 11.9.0, region Singapore nếu khả dụng, Free instance và tắt Auto-Deploy. Kiểm tra gói và quota trong dashboard trước khi tạo từng tài nguyên.

- **NestJS** · Build `pnpm install --frozen-lockfile && pnpm --filter @sv-spike/api build`. Start `pnpm --filter @sv-spike/api start`. Health check `/spike/health`. Đặt `SPIKE_HOSTED=1`, `SPIKE_INTERNAL_TOKEN` và `DATABASE_URL` của role đọc riêng. Tiến trình dùng `PORT` do Render cung cấp.
- **Next.js** · Build `pnpm install --frozen-lockfile && pnpm --filter @sv-spike/web build`. Start `pnpm --filter @sv-spike/web start:hosting`. Đặt `SPIKE_HOSTED=1`, `SPIKE_API_ORIGIN` là URL HTTPS của NestJS, cùng `SPIKE_INTERNAL_TOKEN` và một `SPIKE_ACCESS_TOKEN` khác. Mở `/db` để nhập mã truy cập và chạy thử.
- **PostgreSQL** · Trong project Neon thử, chạy `apps/api/src/db/seed-probe.sql` bằng role quản trị qua kết nối direct. Tạo role đăng nhập riêng với mật khẩu ngẫu nhiên, cấp `USAGE` trên schema `en02_probe` và `SELECT` trên `en02_probe.tours`. Cấp connection string pooled của role này cho NestJS. Chỉ NestJS giữ thông tin kết nối DB.

Mỗi phép đọc ghi `requestId`, HTTP status và các số đo `endToEndMs`, `apiMs` và `databaseMs`. Hai số cuối lần lượt là thời gian Next.js chờ NestJS và thời gian NestJS chờ lấy kết nối và đọc PostgreSQL. Thực hiện một lượt sau ít nhất 15 phút không có traffic thử, sau đó ba lượt liên tiếp khi cả hai dịch vụ đáp ứng. Nếu lượt nguội nhận trang chờ, ghi thời gian tới phản hồi đầu và thời gian tới lần đọc DB thành công. Báo riêng lỗi 401, 502, 503 và 504 nếu gặp.

Mã nguồn của phép đo dùng fixture giả và kiểm quyền trước khi query. Gemini key chỉ cần cho bước thử LIVE riêng. Hai dịch vụ hosting dùng biến cấu hình đã nêu, không cần Gemini key.
