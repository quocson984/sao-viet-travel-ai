# Sao Viet Travel AI — Phase 1

Dự án website du lịch, quản lý nội dung, AI Tour Studio nội bộ và tiếp nhận yêu cầu tư vấn. Nền tảng đã chọn gồm Next.js, NestJS và Monorepo.

## Bắt đầu tại đây

- Đọc [AGENTS.md](AGENTS.md) trước khi làm việc trong repo.
- Tra cứu yêu cầu và thiết kế tại [mục lục tài liệu](docs/README.md).
- Xem [lộ trình](docs/08-planning/ROADMAP.md), [công việc](docs/08-planning/TASKS.md) và [tiến độ](docs/08-planning/PROGRESS.md).
- Duyệt các điểm cần làm rõ trong [sổ quyết định](docs/08-planning/DECISIONS.md).
- Học theo [lộ trình học](docs/08-planning/LEARNING-ROADMAP.md) và ghi xác nhận vào [nhật ký học](docs/08-planning/LEARNING-LOG.md).

## Cấu trúc repo

```text
sao-viet-travel-ai/
├── AGENTS.md
├── README.md
├── apps/
├── packages/
└── docs/
    ├── README.md
    ├── 01-requirements/
    ├── 02-business-workflows/
    ├── 03-architecture/
    ├── 04-database/
    ├── 05-api/
    ├── 06-ai/
    ├── 07-testing/
    ├── 08-planning/
    └── 09-ui-ux/
```

### Khởi chạy từ checkout sạch

Dùng Node 24.18.0, pnpm 11.9.0 và PostgreSQL 17. Hai ứng dụng triển khai độc lập. `apps/web` dùng Next.js App Router, `apps/api` dùng NestJS, `packages/shared` chứa hợp đồng TypeScript thuần. Cấu hình Prisma và công cụ migration đặt tại gốc repo. Thông tin kết nối chỉ cấp cho tiến trình cần truy cập DB.

1. Từ thư mục gốc, chạy `corepack enable` nếu cần, rồi `pnpm install --frozen-lockfile`. Xem tên biến trong [.env.example](.env.example). Các lệnh bên dưới đọc biến môi trường của shell. Cấp một mật khẩu ngẫu nhiên chỉ dùng ở local cho `POSTGRES_PASSWORD`, sau đó chạy `docker compose up -d db`. Có thể dùng PostgreSQL đang cài và tạo DB riêng thay cho Docker.
2. Với local, đặt `APP_ENV=dev`. Đặt `DIRECT_DATABASE_URL` và `DATABASE_URL` trỏ đến DB mới, ví dụ mẫu `postgresql://svta:<password-encoded>@127.0.0.1:5432/svta_dev`. URL direct dùng cho Prisma/seed. URL runtime của API dùng pool và role riêng trên staging. PowerShell đặt biến bằng `$env:APP_ENV = 'dev'`.
3. Chạy các lệnh tại gốc repo theo thứ tự.

```sh
pnpm db:validate
pnpm db:generate
pnpm db:migrate
pnpm db:status
pnpm db:drift
pnpm db:reference
pnpm db:smoke
pnpm lint
pnpm typecheck
pnpm build
```

4. Chạy `pnpm --filter @svta/api start` trong một terminal (cổng mặc định 3001) và `pnpm --filter @svta/web start` trong terminal khác (cổng 3000, đặt PORT riêng nếu cần). Mở trang chủ và gọi trực tiếp API tại `/health/live` và `/health/ready`. Cả hai trả `{"status":"ok"}` khi sẵn sàng, với `X-Request-Id` và `Cache-Control: no-store`. Khi DB hoặc phiên bản migration chưa sẵn sàng, readiness trả 503 cùng request ID, liveness vẫn trả 200.
5. Chạy test bằng DB riêng có tên kết thúc `_test` và `APP_ENV=test`. Đặt lại cả hai URL, chạy migrate, reference seed và smoke cho DB này rồi chạy `pnpm test`. Bộ test khởi động API riêng ở 43181–43183. CI làm lại toàn bộ từ checkout mới trên PostgreSQL 17. Seed demo yêu cầu thêm `ALLOW_DEMO_SEED=true` và tên DB kết thúc `_dev`, `_test` hoặc `_staging`. Tắt cờ sau phép thử. Seed reference có thể chạy lại.

### Staging và vận hành

[Render Blueprint](render.yaml) định nghĩa hai dịch vụ Free tại Singapore. Dùng Neon Free PostgreSQL 17, DB riêng `svta_en04_staging`. Trên máy migration đặt `APP_ENV=staging` và direct URL bằng credential ghi riêng. Chạy validate, migrate, status, drift, reference seed và smoke trước khi triển khai API. Cấp role runtime quyền CONNECT vào DB staging, USAGE trên schema và SELECT ba cột `migration_name`, `finished_at`, `rolled_back_at` của `_prisma_migrations`. Trên Render chỉ điền pooled URL của role này vào secret DATABASE_URL của API, dùng TLS xác minh máy chủ. Web chỉ cần PORT do Render cấp. Triển khai cùng commit của master cho hai dịch vụ. Kiểm URL HTTPS của web, live và ready trên API, so request ID với log. LIVE AI và tiếp nhận lead thật vẫn tắt.

Production dùng project/DB, secret và phê duyệt phát hành riêng. Giữ seed demo tắt. Khi deploy lỗi, chọn lại revision ứng dụng đã kiểm chứng trên Render nếu schema tương thích. Nếu migration lỗi, dừng rollout, giữ log đã lọc và khôi phục bản sao vào DB cô lập để xác minh trước khi sửa hoặc phục hồi môi trường đích.

## Cách phối hợp phát triển

Giao mã task theo [AGENTS.md](AGENTS.md). Agent kiểm chứng từng AC và ghi bằng chứng. Task có cơ chế cốt lõi cần Learning Checkpoint theo quy trình đã duyệt.

## Trạng thái tài liệu

Sáu tài liệu trong `docs/08-planning/` đã được chủ dự án duyệt ngày 10/12/2026. Trạng thái phê duyệt của tài liệu gốc được ghi trong từng tài liệu và đối chiếu tại sổ quyết định. Bộ Prisma/SQL trong tài liệu database là nguồn tham chiếu thiết kế. Kết quả kiểm tra tĩnh được ghi riêng với kết quả kiểm thử runtime.

## Quy ước quản lý

- Đặt tài liệu vào nhóm nghiệp vụ/kỹ thuật tương ứng trong `docs/`.
- Giữ tên và phiên bản của tài liệu gốc để đối chiếu nguồn. Bản sửa đổi được phê duyệt cần ghi phiên bản và quyết định liên quan.
- Giữ bộ source đi kèm nguyên cấu trúc nội bộ để các đường dẫn tương đối trong bộ nguồn tiếp tục hoạt động.
- Cập nhật mục lục và liên kết Markdown khi chuyển hoặc đổi tên tệp.
- Cập nhật kế hoạch, tiến độ và nhật ký học tại `docs/08-planning/`.
