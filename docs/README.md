# Mục lục tài liệu

[Về trang dự án](../README.md)

Các thư mục được đánh số theo thứ tự tra cứu. Số thứ tự giúp điều hướng, trạng thái phê duyệt nằm trong tài liệu và [sổ quyết định](08-planning/DECISIONS.md).

## Yêu cầu và backlog

SRS và Product Backlog. Đọc để hiểu phạm vi, actor, quy tắc và tiêu chí nghiệm thu.

- [Sao_Viet_Travel_AI_Product_Backlog_User_Stories_v1.0.docx](01-requirements/Sao_Viet_Travel_AI_Product_Backlog_User_Stories_v1.0.docx)
- [Sao_Viet_Travel_AI_SRS_Phase_1_v1.0.docx](01-requirements/Sao_Viet_Travel_AI_SRS_Phase_1_v1.0.docx)

## Use case và luồng nghiệp vụ

Use Case và Activity Diagram mô tả hành vi, chuyển trạng thái và các cổng kiểm soát.

- [Sao_Viet_Travel_AI_Activity_Diagram_Business_Workflow_Specification_v1.0.docx](02-business-workflows/Sao_Viet_Travel_AI_Activity_Diagram_Business_Workflow_Specification_v1.0.docx)
- [Sao_Viet_Travel_AI_Use_Case_Diagram_Specification_v1.0.docx](02-business-workflows/Sao_Viet_Travel_AI_Use_Case_Diagram_Specification_v1.0.docx)

## Kiến trúc hệ thống

System Architecture Document mô tả ranh giới web/API, module và triển khai.

- [Sao_Viet_Travel_AI_System_Architecture_Document_v1.0.docx](03-architecture/Sao_Viet_Travel_AI_System_Architecture_Document_v1.0.docx)

## Thiết kế dữ liệu

Word, ZIP nguồn và bộ sv_db_design đã bung. Bộ nguồn giữ nguyên cấu trúc tương đối để tra schema, migration, ERD và SQL.

- [Sao_Viet_Travel_AI_Database_Design_ERD_v1.0.docx](04-database/Sao_Viet_Travel_AI_Database_Design_ERD_v1.0.docx)
- [Sao_Viet_Travel_AI_Database_Design_ERD_v1.0_Source.zip](04-database/Sao_Viet_Travel_AI_Database_Design_ERD_v1.0_Source.zip)
- [Bộ nguồn database đã bung](04-database/sv_db_design/README.md)

## Hợp đồng API

Word, OpenAPI YAML và Traceability CSV được đặt cạnh nhau để đối chiếu.

- [Sao_Viet_Travel_AI_API_Specification_v1.0.docx](05-api/Sao_Viet_Travel_AI_API_Specification_v1.0.docx)
- [Sao_Viet_Travel_AI_API_Traceability_v1.0.csv](05-api/Sao_Viet_Travel_AI_API_Traceability_v1.0.csv)
- [Sao_Viet_Travel_AI_openapi_v1.0.yaml](05-api/Sao_Viet_Travel_AI_openapi_v1.0.yaml)

## Tích hợp AI và prompt

Word và ZIP nguồn gồm prompt, schema, fixture và rubric. ZIP giữ nguyên bản nguồn.

- [Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0.docx](06-ai/Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0.docx)
- [Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0_Source.zip](06-ai/Sao_Viet_Travel_AI_AI_Integration_Prompt_Design_v1.0_Source.zip)

## Kiểm thử và nghiệm thu

Test Plan và workbook quản lý ca test, thực thi, AI evaluation, defect và release.

- [Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx](07-testing/Sao_Viet_Travel_AI_Test_Case_Management_v1.0.xlsx)
- [Sao_Viet_Travel_AI_Test_Plan_Test_Cases_v1.0.docx](07-testing/Sao_Viet_Travel_AI_Test_Plan_Test_Cases_v1.0.docx)

## Kế hoạch triển khai và học tập

Chủ dự án đã duyệt kế hoạch ngày 10/12/2026.

- [DECISIONS.md](08-planning/DECISIONS.md)
- [EN-01-BASELINE.md](08-planning/EN-01-BASELINE.md)
- [EN-03-BASELINE.md](08-planning/EN-03-BASELINE.md)
- [LEARNING-LOG.md](08-planning/LEARNING-LOG.md)
- [LEARNING-ROADMAP.md](08-planning/LEARNING-ROADMAP.md)
- [PROGRESS.md](08-planning/PROGRESS.md)
- [ROADMAP.md](08-planning/ROADMAP.md)
- [TASKS.md](08-planning/TASKS.md)

## Thiết kế UI/UX

Đặc tả kiến trúc thông tin, hệ thống thiết kế, 24 wireframe, trạng thái tương tác và truy vết màn hình theo nghiệp vụ. Bìa ghi đề xuất thiết kế, chờ phê duyệt. [SVTA-UX-001 v1.0](09-ui-ux/Sao_Viet_Travel_AI_UI_UX_Design_Specification_v1.0.docx)

Ngày 11/12/2026, chủ dự án cung cấp logo và duyệt triển khai riêng EN-03.1. Bản lưu PDF và PNG dẫn xuất được đặt trong nhóm tài sản thương hiệu. [Logo PDF gốc](09-ui-ux/brand/logo%20sao%20viet.pdf) · [PNG dẫn xuất](09-ui-ux/brand/sao-viet-logo.png) · [Kiểm kê và bằng chứng EN-03.1](08-planning/EN-03-BASELINE.md)

## Lịch sử tổ chức thư mục

Ngày 10/12/2026, tài liệu ở docs được chuyển vào các nhóm phía trên, bộ docs/sv_db_design chuyển nguyên thư mục sang docs/04-database/sv_db_design và phase-1-review chuyển sang docs/08-planning. Tên và nội dung tài liệu gốc được bảo toàn. Liên kết trong sáu bản kế hoạch được cập nhật theo vị trí mới.
