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

`apps/` dành cho các ứng dụng web/API, `packages/` dành cho mã dùng chung theo kiến trúc được duyệt. Cả hai thư mục hiện trống. Khi bắt đầu phát triển, cấu trúc bên trong sẽ theo quyết định của task nền tảng.

## Cách phối hợp phát triển

[AGENTS.md](AGENTS.md) quy định bắt buộc tám bước Analyze → Teach → Propose → Implement → Explain → Verify → Learning Checkpoint → Document. Trước khi sửa code, trình phương án và danh sách tệp để chủ dự án duyệt. Dừng sau từng bước triển khai đã thống nhất. Chủ dự án trả lời 3–5 câu hỏi, tự làm bài tập viết mã và xác nhận hiểu trước khi chuyển task. Chỉ hoàn thành task khi đủ DoD và chủ dự án duyệt. Commit/push cần được cho phép.

## Trạng thái tài liệu

Sáu tài liệu trong `docs/08-planning/` đã được chủ dự án duyệt ngày 10/12/2026. Trạng thái phê duyệt của tài liệu gốc được ghi trong từng tài liệu và đối chiếu tại sổ quyết định. Bộ Prisma/SQL trong tài liệu database là nguồn tham chiếu thiết kế. Kết quả kiểm tra tĩnh được ghi riêng với kết quả kiểm thử runtime.

## Quy ước quản lý

- Đặt tài liệu vào nhóm nghiệp vụ/kỹ thuật tương ứng trong `docs/`.
- Giữ tên và phiên bản của tài liệu gốc để đối chiếu nguồn. Bản sửa đổi được phê duyệt cần ghi phiên bản và quyết định liên quan.
- Giữ bộ source đi kèm nguyên cấu trúc nội bộ để các đường dẫn tương đối trong bộ nguồn tiếp tục hoạt động.
- Cập nhật mục lục và liên kết Markdown khi chuyển hoặc đổi tên tệp.
- Cập nhật kế hoạch, tiến độ và nhật ký học tại `docs/08-planning/`.
