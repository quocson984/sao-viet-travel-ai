# Sao Viet Travel AI - Data Dictionary v1.0

480 cột, 40 bảng. Bổ sung cho SVTA-DB-001; yêu cầu kiểm thử runtime trước production.

## users
Tài khoản nội bộ; không tạo user cho Guest.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| email | varchar(254) | False |  | Email chuẩn hóa lowercase. ; UQ(email) |
| username | varchar(80) | False |  | Tên đăng nhập lowercase. ; UQ(username) |
| display_name | varchar(160) | False |  | Tên hiển thị nội bộ. |
| password_hash | text | False |  | Hash mật khẩu, không lưu plaintext. |
| status | user_status | False | 'DISABLED' | Mặc định chưa kích hoạt. |
| auth_version | integer | False | 1 | Tăng khi đổi quyền/khóa/reset để revoke phiên. |
| last_login_at | timestamptz(3) | True |  | Mốc đăng nhập thành công gần nhất. |
| deleted_at | timestamptz(3) | True |  | Thời điểm xóa mềm. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: email; username
CHECK: `email = lower(email)`
CHECK: `username = lower(username)`
CHECK: `auth_version >= 1`

## roles
Ba vai trò nội bộ cố định.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| code | role_code | False |  | OPERATOR / MARKETING / ADMIN. ; UQ(code) |
| name | varchar(80) | False |  | Tên hiển thị. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: code

## user_roles
Gán vai trò; không thêm actor trừu tượng vào roles.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| user_id | uuid | False |  | Tài khoản nội bộ liên quan. ; PK; FK users(id) |
| role_id | uuid | False |  | Vai trò nội bộ được gán. ; PK; FK roles(id) |
| assigned_by | uuid | True |  | Admin gán vai trò. ; FK users(id) |
| assigned_at | timestamptz(3) | False | now() | Thời điểm gán vai trò. |

PK: user_id,role_id
UNIQUE: 
FK user_id -> users(id); ON DELETE RESTRICT
FK role_id -> roles(id); ON DELETE RESTRICT
FK assigned_by -> users(id); ON DELETE RESTRICT
INDEX: role_id
INDEX: assigned_by

## refresh_tokens
Phiên refresh-token có rotation và thu hồi.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| user_id | uuid | False |  | Tài khoản nội bộ liên quan. ; FK users(id) |
| token_hash | char(64) | False |  | HMAC/SHA-256 token ngẫu nhiên; không lưu token gốc. ; UQ(token_hash) |
| family_id | uuid | False |  | Nhóm refresh token qua các lần rotation. |
| replaced_by_id | uuid | True |  | Refresh token kế tiếp trong rotation. ; FK refresh_tokens(id) |
| auth_version | integer | False |  | Phiên bản quyền lúc cấp token. |
| expires_at | timestamptz(3) | False |  | Thời điểm hết hạn. |
| revoked_at | timestamptz(3) | True |  | Thời điểm thu hồi. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: token_hash
FK user_id -> users(id); ON DELETE RESTRICT
FK replaced_by_id -> refresh_tokens(id); ON DELETE RESTRICT
CHECK: `expires_at > created_at`
CHECK: `auth_version >= 1`
INDEX: user_id,expires_at
INDEX: family_id
INDEX: replaced_by_id

## password_reset_tokens
Token khôi phục dùng một lần.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| user_id | uuid | False |  | Tài khoản nội bộ liên quan. ; FK users(id) |
| token_hash | char(64) | False |  | Hash/HMAC của token, không token gốc. ; UQ(token_hash) |
| expires_at | timestamptz(3) | False |  | Thời điểm hết hạn. |
| used_at | timestamptz(3) | True |  | Mốc token đã được dùng một lần. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: token_hash
FK user_id -> users(id); ON DELETE RESTRICT
CHECK: `expires_at > created_at`
INDEX: user_id,expires_at

## tour_categories
Danh mục tour.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| name | varchar(160) | False |  | Tên hiển thị. |
| slug | varchar(180) | False |  | Định danh URL, unique theo quy tắc loại. ; UQ(slug) |
| description | text | True |  | Nội dung mô tả. |
| is_active | boolean | False | true | Trạng thái được phép sử dụng. |
| deleted_at | timestamptz(3) | True |  | Thời điểm xóa mềm. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: slug
CHECK: `slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'`

## destinations
Điểm đến dùng lại.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| name | varchar(160) | False |  | Tên hiển thị. |
| slug | varchar(180) | False |  | Định danh URL, unique theo quy tắc loại. ; UQ(slug) |
| description | text | True |  | Nội dung mô tả. |
| is_active | boolean | False | true | Trạng thái được phép sử dụng. |
| deleted_at | timestamptz(3) | True |  | Thời điểm xóa mềm. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: slug
CHECK: `slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'`

## post_categories
Danh mục bài viết.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| name | varchar(160) | False |  | Tên hiển thị. |
| slug | varchar(180) | False |  | Định danh URL, unique theo quy tắc loại. ; UQ(slug) |
| description | text | True |  | Nội dung mô tả. |
| is_active | boolean | False | true | Trạng thái được phép sử dụng. |
| deleted_at | timestamptz(3) | True |  | Thời điểm xóa mềm. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: slug
CHECK: `slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'`

## consent_records
Bằng chứng đồng ý công bố; không thay thế chính sách pháp lý.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| purpose | consent_purpose | False |  | Mục đích đồng ý công bố. |
| status | consent_status | False | 'GRANTED' | Trạng thái theo enum của bảng. |
| evidence_ref | text | False |  | Mã bằng chứng hạn chế truy cập; không public URL. |
| recorded_by | uuid | False |  | Người ghi nhận bằng chứng. ; FK users(id) |
| granted_at | timestamptz(3) | False |  | Mốc đồng ý công bố. |
| expires_at | timestamptz(3) | True |  | Thời điểm hết hạn. |
| revoked_at | timestamptz(3) | True |  | Thời điểm thu hồi. |
| revoked_by | uuid | True |  | Người xác nhận thu hồi. ; FK users(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: 
FK recorded_by -> users(id); ON DELETE RESTRICT
FK revoked_by -> users(id); ON DELETE RESTRICT
CHECK: `(status = 'GRANTED' AND revoked_at IS NULL) OR (status = 'REVOKED' AND revoked_at IS NOT NULL)`
CHECK: `expires_at IS NULL OR expires_at > granted_at`
INDEX: status,expires_at
INDEX: recorded_by
INDEX: revoked_by

## media
Metadata ảnh; binary nằm ở object storage.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| storage_provider | varchar(40) | False |  | Nhà cung cấp object storage. ; UQ(storage_provider,storage_key) |
| storage_key | text | False |  | Khóa object bất biến, không public URL. ; UQ(storage_provider,storage_key) |
| mime_type | varchar(40) | False |  | Loại JPEG/PNG/WebP đã kiểm tra. |
| byte_size | bigint | False |  | Dung lượng tệp tính theo byte. |
| width | integer | False |  | Chiều rộng ảnh, pixel. |
| height | integer | False |  | Chiều cao ảnh, pixel. |
| checksum_sha256 | char(64) | True |  | SHA-256 của binary tệp. |
| library_alt | text | True |  | Alt mặc định của thư viện ảnh. |
| library_caption | text | True |  | Chú thích mặc định của ảnh. |
| rights_status | media_rights_status | False | 'UNVERIFIED' | Trạng thái quyền sử dụng ảnh. |
| rights_evidence_ref | text | True |  | Tham chiếu bằng chứng quyền ảnh. |
| rights_verified_by | uuid | True |  | Người xác minh quyền ảnh. ; FK users(id) |
| rights_verified_at | timestamptz(3) | True |  | Mốc xác minh quyền ảnh. |
| consent_id | uuid | True |  | Bằng chứng đồng ý công bố. ; FK consent_records(id) |
| uploaded_by | uuid | False |  | Người tải ảnh lên. ; FK users(id) |
| deleted_at | timestamptz(3) | True |  | Thời điểm xóa mềm. |
| deleted_by | uuid | True |  | Admin thực hiện xóa mềm. ; FK users(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: storage_provider,storage_key
FK uploaded_by -> users(id); ON DELETE RESTRICT
FK rights_verified_by -> users(id); ON DELETE RESTRICT
FK deleted_by -> users(id); ON DELETE RESTRICT
FK consent_id -> consent_records(id); ON DELETE RESTRICT
CHECK: `byte_size > 0`
CHECK: `width > 0 AND height > 0`
CHECK: `mime_type IN ('image/jpeg','image/png','image/webp')`
CHECK: `rights_status <> 'APPROVED' OR (rights_evidence_ref IS NOT NULL AND rights_verified_by IS NOT NULL AND rights_verified_at IS NOT NULL)`
INDEX: uploaded_by,created_at
INDEX: consent_id
INDEX: rights_verified_by
INDEX: deleted_by

## tours
Định danh tour; không lưu nội dung đã công bố trên root.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK; FK tour_revisions(id,tour_id) |
| created_by | uuid | False |  | Người tạo; không tự suy ra quyền sở hữu. ; FK users(id) |
| published_revision_id | uuid | True |  | Con trỏ duy nhất quyết định bản công khai. ; FK tour_revisions(id,tour_id) |
| row_version | integer | False | 1 | Optimistic lock của thực thể gốc. |
| is_demo | boolean | False | true | Dữ liệu demo; không công khai production. |
| archived_at | timestamptz(3) | True |  | Gỡ công bố / lưu trữ. |
| deleted_at | timestamptz(3) | True |  | Xóa mềm; giữ tham chiếu. |
| deleted_by | uuid | True |  | Admin thực hiện xóa mềm. ; FK users(id) |
| origin_generation_id | uuid | True |  | Nguồn AI tạo tour; unique chống lưu trùng. ; FK ai_generations(id); UQ(origin_generation_id) |
| is_featured | boolean | False | false | Tour nổi bật; chỉ khi đang public. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: origin_generation_id
FK created_by -> users(id); ON DELETE RESTRICT
FK deleted_by -> users(id); ON DELETE RESTRICT
FK published_revision_id,id -> tour_revisions(id,tour_id); ON DELETE NO ACTION
FK origin_generation_id -> ai_generations(id); ON DELETE RESTRICT
CHECK: `row_version >= 1`
CHECK: `deleted_at IS NULL OR published_revision_id IS NULL`
CHECK: `archived_at IS NULL OR published_revision_id IS NULL`
CHECK: `NOT is_featured OR published_revision_id IS NOT NULL`
INDEX: created_by,created_at
INDEX: published_revision_id
INDEX: deleted_by
INDEX: published_revision_id,id

## journeys
Định danh journey; không lưu nội dung đã công bố trên root.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK; FK journey_revisions(id,journey_id) |
| created_by | uuid | False |  | Người tạo; không tự suy ra quyền sở hữu. ; FK users(id) |
| published_revision_id | uuid | True |  | Con trỏ duy nhất quyết định bản công khai. ; FK journey_revisions(id,journey_id) |
| row_version | integer | False | 1 | Optimistic lock của thực thể gốc. |
| is_demo | boolean | False | true | Dữ liệu demo; không công khai production. |
| archived_at | timestamptz(3) | True |  | Gỡ công bố / lưu trữ. |
| deleted_at | timestamptz(3) | True |  | Xóa mềm; giữ tham chiếu. |
| deleted_by | uuid | True |  | Admin thực hiện xóa mềm. ; FK users(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: 
FK created_by -> users(id); ON DELETE RESTRICT
FK deleted_by -> users(id); ON DELETE RESTRICT
FK published_revision_id,id -> journey_revisions(id,journey_id); ON DELETE NO ACTION
CHECK: `row_version >= 1`
CHECK: `deleted_at IS NULL OR published_revision_id IS NULL`
CHECK: `archived_at IS NULL OR published_revision_id IS NULL`
INDEX: created_by,created_at
INDEX: published_revision_id
INDEX: deleted_by
INDEX: published_revision_id,id

## posts
Định danh post; không lưu nội dung đã công bố trên root.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK; FK post_revisions(id,post_id) |
| created_by | uuid | False |  | Người tạo; không tự suy ra quyền sở hữu. ; FK users(id) |
| published_revision_id | uuid | True |  | Con trỏ duy nhất quyết định bản công khai. ; FK post_revisions(id,post_id) |
| row_version | integer | False | 1 | Optimistic lock của thực thể gốc. |
| is_demo | boolean | False | true | Dữ liệu demo; không công khai production. |
| archived_at | timestamptz(3) | True |  | Gỡ công bố / lưu trữ. |
| deleted_at | timestamptz(3) | True |  | Xóa mềm; giữ tham chiếu. |
| deleted_by | uuid | True |  | Admin thực hiện xóa mềm. ; FK users(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: 
FK created_by -> users(id); ON DELETE RESTRICT
FK deleted_by -> users(id); ON DELETE RESTRICT
FK published_revision_id,id -> post_revisions(id,post_id); ON DELETE NO ACTION
CHECK: `row_version >= 1`
CHECK: `deleted_at IS NULL OR published_revision_id IS NULL`
CHECK: `archived_at IS NULL OR published_revision_id IS NULL`
INDEX: created_by,created_at
INDEX: published_revision_id
INDEX: deleted_by
INDEX: published_revision_id,id

## tour_revisions
Snapshot tour: nháp có thể sửa, public bất biến.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK; UQ(id,tour_id) |
| tour_id | uuid | False |  | Thực thể gốc sở hữu revision. ; FK tours(id); FK slug_registry(id,tour_id); UQ(tour_id,revision_no); UQ(id,tour_id) |
| revision_no | integer | False |  | Số phiên bản tăng dần trong một thực thể. ; UQ(tour_id,revision_no) |
| edit_version | integer | False | 1 | Tăng mỗi lần ghi dữ liệu/nội dung con. |
| status | content_status | False | 'DRAFT' | Trạng thái theo SRS; không thêm SUPERSEDED. |
| slug_id | uuid | True |  | Slug đã giữ cho đúng thực thể. ; FK slug_registry(id,tour_id) |
| title | varchar(240) | True |  | Tiêu đề; bắt buộc khi gửi duyệt. |
| summary | text | True |  | Mô tả ngắn/tổng quan. |
| body_html | text | True |  | Nội dung rich text đã sanitize ở backend. |
| seo_title | varchar(200) | True |  | Meta title theo revision. |
| seo_description | varchar(500) | True |  | Meta description theo revision. |
| seo_keywords | text[] | False | ARRAY[]::text[] | Từ khóa nội bộ. |
| cover_media_id | uuid | True |  | Ảnh đại diện. ; FK media(id) |
| cover_alt | text | True |  | Alt snapshot; không phụ thuộc alt thư viện. |
| social_media_id | uuid | True |  | Ảnh chia sẻ. ; FK media(id) |
| source_generation_id | uuid | True |  | Generation liên quan, không phải nội dung đã duyệt. ; FK ai_generations(id) |
| facts_verified_by | uuid | True |  | Người xác minh dữ kiện. ; FK users(id) |
| facts_verified_at | timestamptz(3) | True |  | Lần xác minh; cần reset khi nội dung thay đổi. |
| warning_resolutions | jsonb | False | '[]'::jsonb | Cảnh báo, cách xử lý, lý do; schema ở API. |
| submitted_by | uuid | True |  | Người gửi duyệt. ; FK users(id) |
| submitted_at | timestamptz(3) | True |  | Thời điểm gửi duyệt. |
| reviewed_by | uuid | True |  | Admin ra quyết định. ; FK users(id) |
| reviewed_at | timestamptz(3) | True |  | Thời điểm duyệt/từ chối. |
| review_comment | text | True |  | Lý do từ chối / ghi chú duyệt. |
| published_at | timestamptz(3) | True |  | Dấu mốc đã public; bất biến nội dung từ đây. |
| created_by | uuid | False |  | Tác giả revision. ; FK users(id) |
| category_id | uuid | True |  | Danh mục nội dung. ; FK tour_categories(id) |
| departure | varchar(240) | True |  | Điểm khởi hành. |
| tour_type | varchar(80) | True |  | Loại tour, ví dụ tour doanh nghiệp. |
| days | smallint | True |  | Số ngày tour / yêu cầu. |
| nights | smallint | True |  | Số đêm, không vượt số ngày. |
| group_size | integer | True |  | Quy mô khách yêu cầu. |
| target_budget_vnd | bigint | True |  | Ngân sách mục tiêu nội bộ; không phải giá bán. |
| price_mode | price_mode | False | 'CONTACT' | Ẩn giá / Liên hệ / Giá tham khảo. |
| reference_price_vnd | bigint | True |  | Giá tham khảo nhập thủ công. |
| price_confirmed_by | uuid | True |  | Người xác nhận giá tham khảo. ; FK users(id) |
| price_confirmed_at | timestamptz(3) | True |  | Thời điểm xác nhận giá thủ công. |
| theme | text | True |  | Chủ đề chương trình. |
| highlights | text[] | False | ARRAY[]::text[] | Danh sách điểm nổi bật. |
| included | text[] | False | ARRAY[]::text[] | Danh sách dịch vụ bao gồm. |
| excluded | text[] | False | ARRAY[]::text[] | Danh sách dịch vụ không bao gồm. |
| notes | text[] | False | ARRAY[]::text[] | Danh sách lưu ý cho khách. |
| policies | text | True |  | Chính sách tour đã biên tập. |
| team_building | jsonb | True |  | Kịch bản có schema; null nếu không yêu cầu. |
| gala_dinner | jsonb | True |  | Kịch bản có schema; không dự toán chi phí. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: tour_id,revision_no; id,tour_id
FK tour_id -> tours(id); ON DELETE RESTRICT
FK slug_id,tour_id -> slug_registry(id,tour_id); ON DELETE RESTRICT
FK created_by -> users(id); ON DELETE RESTRICT
FK submitted_by -> users(id); ON DELETE RESTRICT
FK reviewed_by -> users(id); ON DELETE RESTRICT
FK facts_verified_by -> users(id); ON DELETE RESTRICT
FK cover_media_id -> media(id); ON DELETE RESTRICT
FK social_media_id -> media(id); ON DELETE RESTRICT
FK source_generation_id -> ai_generations(id); ON DELETE RESTRICT
FK category_id -> tour_categories(id); ON DELETE RESTRICT
FK price_confirmed_by -> users(id); ON DELETE RESTRICT
CHECK: `revision_no >= 1 AND edit_version >= 1`
CHECK: `days IS NULL OR days >= 1`
CHECK: `nights IS NULL OR nights >= 0`
CHECK: `days IS NULL OR nights IS NULL OR nights <= days`
CHECK: `group_size IS NULL OR group_size >= 1`
CHECK: `target_budget_vnd IS NULL OR target_budget_vnd > 0`
CHECK: `(price_mode = 'REFERENCE' AND reference_price_vnd IS NOT NULL AND reference_price_vnd >= 0) OR (price_mode <> 'REFERENCE' AND reference_price_vnd IS NULL)`
INDEX: status,submitted_at
INDEX: category_id,days
INDEX: slug_id,tour_id
INDEX: created_by
INDEX: submitted_by
INDEX: reviewed_by
INDEX: facts_verified_by
INDEX: cover_media_id
INDEX: social_media_id
INDEX: source_generation_id
INDEX: price_confirmed_by

## tour_itinerary_days
Mỗi ngày thuộc một tour revision.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| revision_id | uuid | False |  | Revision sở hữu nội dung con. ; FK tour_revisions(id); UQ(revision_id,day_no) |
| day_no | smallint | False |  | Số thứ tự ngày, bắt đầu từ 1. ; UQ(revision_id,day_no) |
| title | varchar(240) | True |  | Tiêu đề hiển thị. |
| summary | text | True |  | Mô tả tóm tắt. |
| meals | text[] | False | ARRAY[]::text[] | Các bữa ăn của ngày tour. |
| accommodation | text | True |  | Gợi ý lưu trú của ngày tour. |

PK: id
UNIQUE: revision_id,day_no
FK revision_id -> tour_revisions(id); ON DELETE RESTRICT
CHECK: `day_no >= 1`

## tour_activities
Hoạt động theo ngày; thời gian tương đối.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| day_id | uuid | False |  | Ngày lịch trình sở hữu hoạt động. ; FK tour_itinerary_days(id); UQ(day_id,position) |
| position | integer | False |  | Thứ tự trong danh sách, từ 1. ; UQ(day_id,position) |
| start_minute | smallint | True |  | Phút từ 00:00; 0..1439. |
| end_minute | smallint | True |  | Mốc kết thúc 1..1440; không qua ngày. |
| description | text | False |  | Nội dung mô tả. |
| location_text | text | True |  | Điểm tham quan đã nhập/gợi ý. |
| requires_verification | boolean | False | true | Hoạt động còn cần xác minh. |

PK: id
UNIQUE: day_id,position
FK day_id -> tour_itinerary_days(id); ON DELETE RESTRICT
CHECK: `position >= 1`
CHECK: `(start_minute IS NULL AND end_minute IS NULL) OR (start_minute IS NOT NULL AND end_minute IS NOT NULL AND start_minute >= 0 AND end_minute <= 1440 AND end_minute > start_minute)`

## tour_destinations
N-N revision tour và điểm đến.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| revision_id | uuid | False |  | Revision sở hữu nội dung con. ; PK; FK tour_revisions(id); UQ(revision_id,position) |
| destination_id | uuid | False |  | Điểm đến được liên kết. ; PK; FK destinations(id) |
| position | integer | False |  | Thứ tự trong danh sách, từ 1. ; UQ(revision_id,position) |

PK: revision_id,destination_id
UNIQUE: revision_id,position
FK revision_id -> tour_revisions(id); ON DELETE RESTRICT
FK destination_id -> destinations(id); ON DELETE RESTRICT
CHECK: `position >= 1`
INDEX: destination_id

## tour_media
Album theo revision; alt/caption là snapshot.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| revision_id | uuid | False |  | Revision sở hữu nội dung con. ; FK tour_revisions(id); UQ(revision_id,media_id); UQ(revision_id,position) |
| media_id | uuid | False |  | Ảnh dùng lại từ thư viện. ; FK media(id); UQ(revision_id,media_id) |
| position | integer | False |  | Thứ tự trong danh sách, từ 1. ; UQ(revision_id,position) |
| alt_text | text | False |  | Alt snapshot của liên kết ảnh. |
| caption | text | True |  | Chú thích ảnh theo revision. |

PK: id
UNIQUE: revision_id,media_id; revision_id,position
FK revision_id -> tour_revisions(id); ON DELETE RESTRICT
FK media_id -> media(id); ON DELETE RESTRICT
CHECK: `position >= 1`
INDEX: media_id

## journey_revisions
Snapshot hành trình thực tế và quyền công bố.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK; UQ(id,journey_id) |
| journey_id | uuid | False |  | Thực thể gốc sở hữu revision. ; FK journeys(id); FK slug_registry(id,journey_id); UQ(journey_id,revision_no); UQ(id,journey_id) |
| revision_no | integer | False |  | Số phiên bản tăng dần trong một thực thể. ; UQ(journey_id,revision_no) |
| edit_version | integer | False | 1 | Tăng mỗi lần ghi dữ liệu/nội dung con. |
| status | content_status | False | 'DRAFT' | Trạng thái theo SRS; không thêm SUPERSEDED. |
| slug_id | uuid | True |  | Slug đã giữ cho đúng thực thể. ; FK slug_registry(id,journey_id) |
| title | varchar(240) | True |  | Tiêu đề; bắt buộc khi gửi duyệt. |
| summary | text | True |  | Mô tả ngắn/tổng quan. |
| body_html | text | True |  | Nội dung rich text đã sanitize ở backend. |
| seo_title | varchar(200) | True |  | Meta title theo revision. |
| seo_description | varchar(500) | True |  | Meta description theo revision. |
| seo_keywords | text[] | False | ARRAY[]::text[] | Từ khóa nội bộ. |
| cover_media_id | uuid | True |  | Ảnh đại diện. ; FK media(id) |
| cover_alt | text | True |  | Alt snapshot; không phụ thuộc alt thư viện. |
| social_media_id | uuid | True |  | Ảnh chia sẻ. ; FK media(id) |
| source_generation_id | uuid | True |  | Generation liên quan, không phải nội dung đã duyệt. ; FK ai_generations(id) |
| facts_verified_by | uuid | True |  | Người xác minh dữ kiện. ; FK users(id) |
| facts_verified_at | timestamptz(3) | True |  | Lần xác minh; cần reset khi nội dung thay đổi. |
| warning_resolutions | jsonb | False | '[]'::jsonb | Cảnh báo, cách xử lý, lý do; schema ở API. |
| submitted_by | uuid | True |  | Người gửi duyệt. ; FK users(id) |
| submitted_at | timestamptz(3) | True |  | Thời điểm gửi duyệt. |
| reviewed_by | uuid | True |  | Admin ra quyết định. ; FK users(id) |
| reviewed_at | timestamptz(3) | True |  | Thời điểm duyệt/từ chối. |
| review_comment | text | True |  | Lý do từ chối / ghi chú duyệt. |
| published_at | timestamptz(3) | True |  | Dấu mốc đã public; bất biến nội dung từ đây. |
| created_by | uuid | False |  | Tác giả revision. ; FK users(id) |
| source_tour_id | uuid | True |  | Tour mẫu nguồn, tùy chọn. ; FK tours(id); FK tour_revisions(id,tour_id) |
| source_tour_revision_id | uuid | True |  | Revision tour được dùng làm nguồn. ; FK tour_revisions(id,tour_id) |
| start_date | date | True |  | Ngày bắt đầu hành trình thực tế. |
| end_date | date | True |  | Ngày kết thúc hành trình thực tế. |
| group_name | text | True |  | Ten đoàn nội bộ; public chỉ khi được phép. |
| show_group_name | boolean | False | false | Cho phép public tên đoàn khi có consent. |
| group_consent_id | uuid | True |  | Consent công bố tên đoàn. ; FK consent_records(id) |
| guest_count | integer | True |  | Số khách thực tế của journey. |
| activity_facts | jsonb | False | '[]'::jsonb | Dữ kiện thực tế đã xác minh, không phải AI bịa. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: journey_id,revision_no; id,journey_id
FK journey_id -> journeys(id); ON DELETE RESTRICT
FK slug_id,journey_id -> slug_registry(id,journey_id); ON DELETE RESTRICT
FK created_by -> users(id); ON DELETE RESTRICT
FK submitted_by -> users(id); ON DELETE RESTRICT
FK reviewed_by -> users(id); ON DELETE RESTRICT
FK facts_verified_by -> users(id); ON DELETE RESTRICT
FK cover_media_id -> media(id); ON DELETE RESTRICT
FK social_media_id -> media(id); ON DELETE RESTRICT
FK source_generation_id -> ai_generations(id); ON DELETE RESTRICT
FK source_tour_id -> tours(id); ON DELETE RESTRICT
FK source_tour_revision_id,source_tour_id -> tour_revisions(id,tour_id); ON DELETE RESTRICT
FK group_consent_id -> consent_records(id); ON DELETE RESTRICT
CHECK: `revision_no >= 1 AND edit_version >= 1`
CHECK: `end_date IS NULL OR start_date IS NULL OR end_date >= start_date`
CHECK: `guest_count IS NULL OR guest_count >= 1`
CHECK: `source_tour_revision_id IS NULL OR source_tour_id IS NOT NULL`
CHECK: `NOT show_group_name OR (group_name IS NOT NULL AND group_consent_id IS NOT NULL)`
INDEX: status,submitted_at
INDEX: source_tour_id
INDEX: group_consent_id
INDEX: slug_id,journey_id
INDEX: created_by
INDEX: submitted_by
INDEX: reviewed_by
INDEX: facts_verified_by
INDEX: cover_media_id
INDEX: social_media_id
INDEX: source_generation_id
INDEX: source_tour_revision_id,source_tour_id

## journey_destinations
Điểm đến của revision hành trình.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| revision_id | uuid | False |  | Revision sở hữu nội dung con. ; PK; FK journey_revisions(id); UQ(revision_id,position) |
| destination_id | uuid | False |  | Điểm đến được liên kết. ; PK; FK destinations(id) |
| position | integer | False |  | Thứ tự trong danh sách, từ 1. ; UQ(revision_id,position) |

PK: revision_id,destination_id
UNIQUE: revision_id,position
FK revision_id -> journey_revisions(id); ON DELETE RESTRICT
FK destination_id -> destinations(id); ON DELETE RESTRICT
CHECK: `position >= 1`
INDEX: destination_id

## journey_media
Album theo revision; alt/caption là snapshot.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| revision_id | uuid | False |  | Revision sở hữu nội dung con. ; FK journey_revisions(id); UQ(revision_id,media_id); UQ(revision_id,position) |
| media_id | uuid | False |  | Ảnh dùng lại từ thư viện. ; FK media(id); UQ(revision_id,media_id) |
| position | integer | False |  | Thứ tự trong danh sách, từ 1. ; UQ(revision_id,position) |
| alt_text | text | False |  | Alt snapshot của liên kết ảnh. |
| caption | text | True |  | Chú thích ảnh theo revision. |

PK: id
UNIQUE: revision_id,media_id; revision_id,position
FK revision_id -> journey_revisions(id); ON DELETE RESTRICT
FK media_id -> media(id); ON DELETE RESTRICT
CHECK: `position >= 1`
INDEX: media_id

## journey_testimonials
Phản hồi có nguồn; cong bố theo consent.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| revision_id | uuid | False |  | Revision sở hữu nội dung con. ; FK journey_revisions(id); UQ(revision_id,position) |
| quote_text | text | False |  | Lời nhận xét có nguồn thật. |
| author_label | varchar(200) | True |  | Tên hiển thị người phản hồi. |
| source_evidence_ref | text | False |  | Bằng chứng về phản hồi thật. |
| consent_id | uuid | True |  | Bằng chứng đồng ý công bố. ; FK consent_records(id) |
| show_public | boolean | False | false | Cho phép public phản hồi có consent. |
| position | integer | False |  | Thứ tự trong danh sách, từ 1. ; UQ(revision_id,position) |

PK: id
UNIQUE: revision_id,position
FK revision_id -> journey_revisions(id); ON DELETE RESTRICT
FK consent_id -> consent_records(id); ON DELETE RESTRICT
CHECK: `position >= 1`
CHECK: `NOT show_public OR consent_id IS NOT NULL`
INDEX: consent_id

## post_revisions
Snapshot bài viết; nguồn marketing tùy chọn.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK; UQ(id,post_id) |
| post_id | uuid | False |  | Thực thể gốc sở hữu revision. ; FK posts(id); FK slug_registry(id,post_id); UQ(post_id,revision_no); UQ(id,post_id) |
| revision_no | integer | False |  | Số phiên bản tăng dần trong một thực thể. ; UQ(post_id,revision_no) |
| edit_version | integer | False | 1 | Tăng mỗi lần ghi dữ liệu/nội dung con. |
| status | content_status | False | 'DRAFT' | Trạng thái theo SRS; không thêm SUPERSEDED. |
| slug_id | uuid | True |  | Slug đã giữ cho đúng thực thể. ; FK slug_registry(id,post_id) |
| title | varchar(240) | True |  | Tiêu đề; bắt buộc khi gửi duyệt. |
| summary | text | True |  | Mô tả ngắn/tổng quan. |
| body_html | text | True |  | Nội dung rich text đã sanitize ở backend. |
| seo_title | varchar(200) | True |  | Meta title theo revision. |
| seo_description | varchar(500) | True |  | Meta description theo revision. |
| seo_keywords | text[] | False | ARRAY[]::text[] | Từ khóa nội bộ. |
| cover_media_id | uuid | True |  | Ảnh đại diện. ; FK media(id) |
| cover_alt | text | True |  | Alt snapshot; không phụ thuộc alt thư viện. |
| social_media_id | uuid | True |  | Ảnh chia sẻ. ; FK media(id) |
| source_generation_id | uuid | True |  | Generation liên quan, không phải nội dung đã duyệt. ; FK ai_generations(id) |
| facts_verified_by | uuid | True |  | Người xác minh dữ kiện. ; FK users(id) |
| facts_verified_at | timestamptz(3) | True |  | Lần xác minh; cần reset khi nội dung thay đổi. |
| warning_resolutions | jsonb | False | '[]'::jsonb | Cảnh báo, cách xử lý, lý do; schema ở API. |
| submitted_by | uuid | True |  | Người gửi duyệt. ; FK users(id) |
| submitted_at | timestamptz(3) | True |  | Thời điểm gửi duyệt. |
| reviewed_by | uuid | True |  | Admin ra quyết định. ; FK users(id) |
| reviewed_at | timestamptz(3) | True |  | Thời điểm duyệt/từ chối. |
| review_comment | text | True |  | Lý do từ chối / ghi chú duyệt. |
| published_at | timestamptz(3) | True |  | Dấu mốc đã public; bất biến nội dung từ đây. |
| created_by | uuid | False |  | Tác giả revision. ; FK users(id) |
| category_id | uuid | True |  | Danh mục nội dung. ; FK post_categories(id) |
| source_marketing_asset_id | uuid | True |  | Marketing asset dùng làm nguồn bài. ; FK marketing_assets(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: post_id,revision_no; id,post_id
FK post_id -> posts(id); ON DELETE RESTRICT
FK slug_id,post_id -> slug_registry(id,post_id); ON DELETE RESTRICT
FK created_by -> users(id); ON DELETE RESTRICT
FK submitted_by -> users(id); ON DELETE RESTRICT
FK reviewed_by -> users(id); ON DELETE RESTRICT
FK facts_verified_by -> users(id); ON DELETE RESTRICT
FK cover_media_id -> media(id); ON DELETE RESTRICT
FK social_media_id -> media(id); ON DELETE RESTRICT
FK source_generation_id -> ai_generations(id); ON DELETE RESTRICT
FK category_id -> post_categories(id); ON DELETE RESTRICT
FK source_marketing_asset_id -> marketing_assets(id); ON DELETE RESTRICT
CHECK: `revision_no >= 1 AND edit_version >= 1`
INDEX: status,submitted_at
INDEX: category_id
INDEX: slug_id,post_id
INDEX: created_by
INDEX: submitted_by
INDEX: reviewed_by
INDEX: facts_verified_by
INDEX: cover_media_id
INDEX: social_media_id
INDEX: source_generation_id
INDEX: source_marketing_asset_id

## post_media
Album theo revision; alt/caption là snapshot.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| revision_id | uuid | False |  | Revision sở hữu nội dung con. ; FK post_revisions(id); UQ(revision_id,media_id); UQ(revision_id,position) |
| media_id | uuid | False |  | Ảnh dùng lại từ thư viện. ; FK media(id); UQ(revision_id,media_id) |
| position | integer | False |  | Thứ tự trong danh sách, từ 1. ; UQ(revision_id,position) |
| alt_text | text | False |  | Alt snapshot của liên kết ảnh. |
| caption | text | True |  | Chú thích ảnh theo revision. |

PK: id
UNIQUE: revision_id,media_id; revision_id,position
FK revision_id -> post_revisions(id); ON DELETE RESTRICT
FK media_id -> media(id); ON DELETE RESTRICT
CHECK: `position >= 1`
INDEX: media_id

## slug_registry
Giữ slug duy nhất theo loại, kể cả revision lịch sử.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK; UQ(id,tour_id); UQ(id,journey_id); UQ(id,post_id) |
| kind | content_kind | False |  | Loại nghiệp vụ theo enum tương ứng. ; UQ(kind,slug) |
| slug | varchar(180) | False |  | Định danh URL, unique theo quy tắc loại. ; UQ(kind,slug) |
| tour_id | uuid | True |  | Chương trình tour gốc. ; FK tours(id); UQ(id,tour_id) |
| journey_id | uuid | True |  | Hồ sơ hành trình gốc. ; FK journeys(id); UQ(id,journey_id) |
| post_id | uuid | True |  | Bài viết gốc. ; FK posts(id); UQ(id,post_id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: kind,slug; id,tour_id; id,journey_id; id,post_id
FK tour_id -> tours(id); ON DELETE RESTRICT
FK journey_id -> journeys(id); ON DELETE RESTRICT
FK post_id -> posts(id); ON DELETE RESTRICT
CHECK: `slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'`
CHECK: `(kind='TOUR' AND tour_id IS NOT NULL AND journey_id IS NULL AND post_id IS NULL) OR (kind='JOURNEY' AND journey_id IS NOT NULL AND tour_id IS NULL AND post_id IS NULL) OR (kind='POST' AND post_id IS NOT NULL AND tour_id IS NULL AND journey_id IS NULL)`
INDEX: tour_id
INDEX: journey_id
INDEX: post_id

## ai_prompt_templates
Mỗi dòng là một phiên bản prompt bất biến.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| kind | ai_kind | False |  | Loại nghiệp vụ theo enum tương ứng. ; UQ(kind,version) |
| version | integer | False |  | Phiên bản tăng dần theo loại. ; UQ(kind,version) |
| template_text | text | False |  | Nội dung prompt phiên bản bất biến. |
| schema_version | varchar(40) | False |  | Phiên bản contract JSON của AI. |
| schema_hash | char(64) | False |  | Hash schema JSON mà prompt sử dụng. |
| is_active | boolean | False | false | Trạng thái được phép sử dụng. |
| created_by | uuid | False |  | Người tạo bản ghi. ; FK users(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: kind,version
FK created_by -> users(id); ON DELETE RESTRICT
CHECK: `version >= 1`
INDEX: created_by

## ai_settings
Cấu hình không bí mật; mặc định tắt AI live.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | integer | False | 1 | Khoá chính singleton, giá trị 1. ; PK |
| enabled | boolean | False | false | Bật/tat dịch vụ AI live. |
| provider | varchar(40) | True |  | Nhà cung cấp AI; không phải API key. |
| model_id | varchar(160) | True |  | Model được chọn; chưa chốt. |
| free_only | boolean | False | true | Chỉ cho phép cấu hình free đã xác minh. |
| max_attempts | smallint | False | 2 | Tối đa số lần gọi cho generation. |
| timeout_seconds | integer | False | 90 | Deadline đề xuất cho request AI. |
| request_limit_per_window | integer | False | 0 | Hạn mức nội bộ; 0 = chưa cấu hình. |
| row_version | integer | False | 1 | Optimistic lock; tăng khi cập nhật. |
| updated_by | uuid | True |  | Người cập nhật cấu hình. ; FK users(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: 
FK updated_by -> users(id); ON DELETE RESTRICT
CHECK: `id = 1`
CHECK: `max_attempts BETWEEN 1 AND 2`
CHECK: `timeout_seconds > 0`
CHECK: `request_limit_per_window >= 0`
CHECK: `NOT enabled OR (provider IS NOT NULL AND model_id IS NOT NULL AND request_limit_per_window > 0)`
INDEX: updated_by

## ai_generations
Một yêu cầu AI logic; output được giữ riêng với nội dung đã sửa.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| requested_by | uuid | False |  | Nhân viên gửi yêu cầu AI. ; FK users(id) |
| kind | ai_kind | False |  | Loại nghiệp vụ theo enum tương ứng. |
| status | ai_status | False | 'RUNNING' | Trạng thái theo enum của bảng. |
| provider | varchar(40) | False |  | Nhà cung cấp AI; không phải API key. |
| model_id | varchar(160) | False |  | Model được chọn; chưa chốt. |
| is_mock | boolean | False | true | Generation từ mock, không AI live. |
| prompt_template_id | uuid | False |  | Prompt version được sử dụng. ; FK ai_prompt_templates(id) |
| schema_version | varchar(40) | False |  | Phiên bản contract JSON của AI. |
| input_snapshot | jsonb | False |  | Input đã lọc, chốt lúc gọi AI. |
| source_snapshot | jsonb | True |  | Snapshot nguồn, tách nội dung đang sửa. |
| source_hash | char(64) | True |  | Hash nội dung nguồn đã lọc. |
| source_edit_version | integer | True |  | edit_version nguồn tại lúc chụp snapshot. |
| source_tour_revision_id | uuid | True |  | Revision tour được dùng làm nguồn. ; FK tour_revisions(id) |
| source_journey_revision_id | uuid | True |  | Revision journey làm nguồn AI. ; FK journey_revisions(id) |
| source_post_revision_id | uuid | True |  | Revision post làm nguồn AI. ; FK post_revisions(id) |
| parent_generation_id | uuid | True |  | Generation gốc khi tạo lại một phần. ; FK ai_generations(id) |
| section_key | varchar(160) | True |  | Phần nội dung được tạo lại/apply. |
| output_snapshot | jsonb | True |  | JSON gốc AI trả về sau validation. |
| warnings | jsonb | False | '[]'::jsonb | Cảnh báo AI dạng JSON theo schema. |
| error_code | varchar(80) | True |  | Mã lỗi an toàn; không raw response. |
| finished_at | timestamptz(3) | True |  | Thời điểm kết thúc xử lý AI. |
| retention_until | timestamptz(3) | True |  | Hạn lưu theo policy; chưa chốt = NULL. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: 
FK requested_by -> users(id); ON DELETE RESTRICT
FK prompt_template_id -> ai_prompt_templates(id); ON DELETE RESTRICT
FK parent_generation_id -> ai_generations(id); ON DELETE RESTRICT
FK source_tour_revision_id -> tour_revisions(id); ON DELETE RESTRICT
FK source_journey_revision_id -> journey_revisions(id); ON DELETE RESTRICT
FK source_post_revision_id -> post_revisions(id); ON DELETE RESTRICT
CHECK: `num_nonnulls(source_tour_revision_id,source_journey_revision_id,source_post_revision_id) <= 1`
CHECK: `status <> 'SUCCEEDED' OR (output_snapshot IS NOT NULL AND finished_at IS NOT NULL)`
CHECK: `source_edit_version IS NULL OR source_edit_version >= 1`
INDEX: requested_by,created_at
INDEX: kind,status,created_at
INDEX: source_tour_revision_id
INDEX: source_journey_revision_id
INDEX: source_post_revision_id
INDEX: prompt_template_id
INDEX: parent_generation_id

## ai_quota_buckets
Quota noi bộ theo provider/model và cửa sổ thời gian.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| scope_key | varchar(240) | False |  | Provider/model/policy của quota. ; UQ(scope_key,window_start) |
| window_start | timestamptz(3) | False |  | Mốc bắt đầu cửa sổ quota. ; UQ(scope_key,window_start) |
| window_end | timestamptz(3) | False |  | Mốc kết thúc cửa sổ quota. |
| limit_count | integer | False |  | Hạn mức attempt nội bộ trong window. |
| used_count | integer | False | 0 | Số attempt đã reserve trong window. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: scope_key,window_start
CHECK: `window_end > window_start`
CHECK: `limit_count >= 0 AND used_count >= 0 AND used_count <= limit_count`

## ai_attempts
Mỗi lần gọi provider, bao gồm retry; thiếu usage thì NULL.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| generation_id | uuid | False |  | Yêu cầu AI liên quan. ; FK ai_generations(id); UQ(generation_id,attempt_no) |
| attempt_no | smallint | False |  | Số lần gọi trong generation: 1..2. ; UQ(generation_id,attempt_no) |
| quota_bucket_id | uuid | True |  | Window quota dã reserve cho attempt. ; FK ai_quota_buckets(id) |
| status | ai_attempt_status | False | 'STARTED' | Trạng thái theo enum của bảng. |
| provider_request_id | varchar(240) | True |  | Mã request provider nếu được trả. |
| input_tokens | bigint | True |  | Input token provider báo; thiếu = NULL. |
| output_tokens | bigint | True |  | Output token provider báo; thiếu = NULL. |
| reported_cost | numeric(18,8) | True |  | Chi phí provider báo; chưa biết = NULL. |
| cost_currency | char(3) | True |  | Mã tiền tệ cho chi phí provider. |
| error_code | varchar(80) | True |  | Mã lỗi an toàn; không raw response. |
| finished_at | timestamptz(3) | True |  | Thời điểm kết thúc xử lý AI. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: generation_id,attempt_no
FK generation_id -> ai_generations(id); ON DELETE RESTRICT
FK quota_bucket_id -> ai_quota_buckets(id); ON DELETE RESTRICT
CHECK: `attempt_no BETWEEN 1 AND 2`
CHECK: `input_tokens IS NULL OR input_tokens >= 0`
CHECK: `output_tokens IS NULL OR output_tokens >= 0`
CHECK: `reported_cost IS NULL OR reported_cost >= 0`
CHECK: `(reported_cost IS NULL) = (cost_currency IS NULL)`
INDEX: quota_bucket_id

## ai_applications
Ghi nhận một lần accept và áp dụng generation vào nháp.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| generation_id | uuid | False |  | Yêu cầu AI liên quan. ; FK ai_generations(id) |
| accepted_by | uuid | False |  | Người chấp nhận gợi ý AI. ; FK users(id) |
| tour_revision_id | uuid | True |  | Revision tour nhận patch AI. ; FK tour_revisions(id) |
| journey_revision_id | uuid | True |  | Revision journey nhận patch AI. ; FK journey_revisions(id) |
| post_revision_id | uuid | True |  | Revision post nhận patch AI. ; FK post_revisions(id) |
| section_key | varchar(160) | False |  | Phần nội dung được tạo lại/apply. |
| expected_version | integer | False |  | Version client đã đọc trước ghi. |
| applied_version | integer | False |  | edit_version sau khi apply patch. |
| patch_hash | char(64) | False |  | Hash của patch được chấp nhận. |
| request_id | uuid | False |  | Correlation ID do server sinh. ; UQ(request_id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: request_id
FK generation_id -> ai_generations(id); ON DELETE RESTRICT
FK accepted_by -> users(id); ON DELETE RESTRICT
FK tour_revision_id -> tour_revisions(id); ON DELETE RESTRICT
FK journey_revision_id -> journey_revisions(id); ON DELETE RESTRICT
FK post_revision_id -> post_revisions(id); ON DELETE RESTRICT
CHECK: `num_nonnulls(tour_revision_id,journey_revision_id,post_revision_id) = 1`
CHECK: `expected_version >= 1 AND applied_version = expected_version + 1`
INDEX: generation_id
INDEX: tour_revision_id
INDEX: journey_revision_id
INDEX: post_revision_id
INDEX: accepted_by

## marketing_assets
Nội dung marketing đã sửa/lưu; không tự đăng.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| source_tour_revision_id | uuid | False |  | Revision tour được dùng làm nguồn. ; FK tour_revisions(id) |
| source_edit_version | integer | False |  | edit_version nguồn tại lúc chụp snapshot. |
| source_snapshot | jsonb | False |  | Snapshot nguồn, tách nội dung đang sửa. |
| generation_id | uuid | True |  | Yêu cầu AI liên quan. ; FK ai_generations(id) |
| channel | marketing_channel | False |  | Kênh nội dung marketing. |
| tone | varchar(80) | False |  | Giọng văn marketing. |
| length_code | varchar(20) | False |  | Dộ dài SHORT/MEDIUM/LONG. |
| title | text | True |  | Tiêu đề hiển thị. |
| content | jsonb | False |  | Nội dung marketing theo schema kênh. |
| row_version | integer | False | 1 | Optimistic lock; tăng khi cập nhật. |
| created_by | uuid | False |  | Người tạo bản ghi. ; FK users(id) |
| deleted_at | timestamptz(3) | True |  | Thời điểm xóa mềm. |
| deleted_by | uuid | True |  | Admin thực hiện xóa mềm. ; FK users(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: 
FK source_tour_revision_id -> tour_revisions(id); ON DELETE RESTRICT
FK generation_id -> ai_generations(id); ON DELETE RESTRICT
FK created_by -> users(id); ON DELETE RESTRICT
FK deleted_by -> users(id); ON DELETE RESTRICT
CHECK: `source_edit_version >= 1 AND row_version >= 1`
CHECK: `length_code IN ('SHORT','MEDIUM','LONG')`
INDEX: created_by,created_at
INDEX: source_tour_revision_id
INDEX: generation_id
INDEX: deleted_by

## privacy_notices
Phiên bản thông báo xử lý dữ liệu đã duyệt.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| version | varchar(40) | False |  | Phiên bản tăng dần theo loại. ; UQ(version) |
| body_html | text | False |  | Nội dung HTML đã sanitize. |
| content_hash | char(64) | False |  | Hash của nội dung policy được duyệt. |
| approved_by | uuid | True |  | Người phê duyệt. ; FK users(id) |
| approved_at | timestamptz(3) | True |  | Thời điểm phê duyệt. |
| is_active | boolean | False | false | Trạng thái được phép sử dụng. |
| is_demo | boolean | False | true | Dữ liệu giả lập; không public thật. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: version
FK approved_by -> users(id); ON DELETE RESTRICT
CHECK: `NOT is_active OR (approved_by IS NOT NULL AND approved_at IS NOT NULL)`
INDEX: approved_by

## leads
Yêu cầu tư vấn; không phải booking hay customer account.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| kind | lead_kind | False |  | Loại nghiệp vụ theo enum tương ứng. |
| full_name | varchar(160) | True |  | Tên người liên hệ; không public. |
| phone | varchar(32) | True |  | Số điện thoại liên hệ hạn chế. |
| email | varchar(254) | True |  | Email liên hệ; dữ liệu hạn chế. |
| message | text | True |  | Nội dung yêu cầu tư vấn. |
| departure | varchar(240) | True |  | Điểm khởi hành. |
| requested_destinations | text[] | False | ARRAY[]::text[] | Các điểm đến khách mong muốn. |
| days | smallint | True |  | Số ngày tour / yêu cầu. |
| nights | smallint | True |  | Số đêm, không vượt số ngày. |
| group_size | integer | True |  | Quy mô khách yêu cầu. |
| target_budget_vnd | bigint | True |  | Ngân sách mục tiêu VND, không giá bán. |
| source_tour_id | uuid | True |  | Tour mẫu nguồn, tùy chọn. ; FK tours(id); FK tour_revisions(id,tour_id) |
| source_tour_revision_id | uuid | True |  | Revision tour được dùng làm nguồn. ; FK tour_revisions(id,tour_id) |
| source_path | varchar(500) | True |  | URL path nguồn, không query có PII. |
| campaign | jsonb | False | '{}'::jsonb | UTM/campaign đã lọc theo allowlist. |
| privacy_notice_id | uuid | False |  | Phiên bản policy khách đã đồng ý. ; FK privacy_notices(id) |
| consented_at | timestamptz(3) | False |  | Thời điểm khách đồng ý policy. |
| consent_withdrawn_at | timestamptz(3) | True |  | Thời điểm rút đồng ý liên hệ. |
| status | lead_status | False | 'NEW' | Trạng thái theo enum của bảng. |
| assigned_to | uuid | True |  | Nhân viên được phân công lead. ; FK users(id) |
| row_version | integer | False | 1 | Optimistic lock; tăng khi cập nhật. |
| is_demo | boolean | False | true | Dữ liệu giả lập; không public thật. |
| anonymized_at | timestamptz(3) | True |  | Thời điểm ẩn danh hóa lead. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: 
FK privacy_notice_id -> privacy_notices(id); ON DELETE RESTRICT
FK source_tour_id -> tours(id); ON DELETE RESTRICT
FK source_tour_revision_id,source_tour_id -> tour_revisions(id,tour_id); ON DELETE RESTRICT
FK assigned_to -> users(id); ON DELETE RESTRICT
CHECK: `anonymized_at IS NOT NULL OR (full_name IS NOT NULL AND btrim(full_name) <> '' AND message IS NOT NULL AND btrim(message) <> '' AND (nullif(btrim(phone),'') IS NOT NULL OR nullif(btrim(email),'') IS NOT NULL))`
CHECK: `anonymized_at IS NULL OR (full_name IS NULL AND phone IS NULL AND email IS NULL AND message IS NULL)`
CHECK: `days IS NULL OR days >= 1`
CHECK: `nights IS NULL OR nights >= 0`
CHECK: `days IS NULL OR nights IS NULL OR nights <= days`
CHECK: `group_size IS NULL OR group_size >= 1`
CHECK: `target_budget_vnd IS NULL OR target_budget_vnd > 0`
CHECK: `source_tour_revision_id IS NULL OR source_tour_id IS NOT NULL`
CHECK: `row_version >= 1`
INDEX: status,created_at
INDEX: assigned_to,created_at
INDEX: source_tour_id
INDEX: source_tour_revision_id
INDEX: privacy_notice_id
INDEX: source_tour_revision_id,source_tour_id

## lead_notes
Ghi chú tư vấn nội bộ; có thể chứa PII.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| lead_id | uuid | False |  | Yêu cầu tư vấn sở hữu bản ghi. ; FK leads(id) |
| author_id | uuid | False |  | Tác giả ghi chú nội bộ. ; FK users(id) |
| body | text | True |  | Ghi chú nội bộ; có thể chứa PII. |
| redacted_at | timestamptz(3) | True |  | Thời điểm che nội dung nhạy cảm. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: 
FK lead_id -> leads(id); ON DELETE RESTRICT
FK author_id -> users(id); ON DELETE RESTRICT
CHECK: `(redacted_at IS NULL AND body IS NOT NULL) OR (redacted_at IS NOT NULL AND body IS NULL)`
INDEX: lead_id,created_at
INDEX: author_id

## lead_events
Lịch sử chuyển trạng thái, append-only.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| lead_id | uuid | False |  | Yêu cầu tư vấn sở hữu bản ghi. ; FK leads(id) |
| from_status | lead_status | True |  | Trạng thái lead trước thay đổi. |
| to_status | lead_status | False |  | Trạng thái lead sau thay đổi. |
| actor_id | uuid | True |  | Người thực hiện, lấy từ session. ; FK users(id) |
| reason | text | True |  | Lý do thay đổi; lọc PII nếu có. |
| result_version | integer | False |  | row_version lead sau sự kiện. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: 
FK lead_id -> leads(id); ON DELETE RESTRICT
FK actor_id -> users(id); ON DELETE RESTRICT
CHECK: `result_version >= 1`
INDEX: lead_id,created_at
INDEX: actor_id

## site_settings
Cấu hình thương hiệu và cổng thu lead thật.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | integer | False | 1 | Khoá chính singleton, giá trị 1. ; PK |
| brand_name | varchar(160) | False |  | Tên thương hiệu hiển thị. |
| tagline | varchar(240) | True |  | Khẩu hiệu thương hiệu. |
| logo_media_id | uuid | True |  | Logo được chọn từ thư viện. ; FK media(id) |
| public_profile | jsonb | False | '{}'::jsonb | Whitelist contact/about/SEO; không chứa secret. |
| real_leads_enabled | boolean | False | false | Cổng thu lead thật sau phê duyệt. |
| data_policy_approved_at | timestamptz(3) | True |  | Mốc duyệt chính sách dữ liệu. |
| production_approved_at | timestamptz(3) | True |  | Mốc phê duyệt môi trường thật. |
| approved_by | uuid | True |  | Người phê duyệt. ; FK users(id) |
| row_version | integer | False | 1 | Optimistic lock; tăng khi cập nhật. |
| updated_by | uuid | True |  | Người cập nhật cấu hình. ; FK users(id) |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: 
FK logo_media_id -> media(id); ON DELETE RESTRICT
FK approved_by -> users(id); ON DELETE RESTRICT
FK updated_by -> users(id); ON DELETE RESTRICT
CHECK: `id=1`
CHECK: `row_version >= 1`
CHECK: `NOT real_leads_enabled OR (data_policy_approved_at IS NOT NULL AND production_approved_at IS NOT NULL AND approved_by IS NOT NULL)`
INDEX: logo_media_id
INDEX: approved_by
INDEX: updated_by

## audit_logs
Nhat ký bất biến cho role ứng dụng; không sao chép PII.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| actor_kind | actor_kind | False |  | Phân biệt USER, GUEST và SYSTEM. |
| actor_id | uuid | True |  | Người thực hiện, lấy từ session. ; FK users(id) |
| action | varchar(120) | False |  | Mã hành động nghiệp vụ/quản trị. |
| entity_type | varchar(80) | False |  | Loại đối tượng trong audit. |
| entity_id | uuid | True |  | ID đối tượng trong audit. |
| request_id | uuid | False |  | Correlation ID do server sinh. |
| result | varchar(40) | False |  | Kết quả hành động audit. |
| changes_redacted | jsonb | False | '{}'::jsonb | Diff theo allowlist; không lưu PII. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: 
FK actor_id -> users(id); ON DELETE RESTRICT
CHECK: `(actor_kind='USER' AND actor_id IS NOT NULL) OR (actor_kind <> 'USER' AND actor_id IS NULL)`
INDEX: entity_type,entity_id,created_at
INDEX: actor_id,created_at
INDEX: request_id

## idempotency_records
Chống gui lặp trong cửa sổ hiệu lực.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| scope | varchar(120) | False |  | Loại thao tác được idempotent. ; UQ(scope,actor_scope,key_hash) |
| actor_scope | varchar(200) | False |  | Phạm vi idempotency do server cấp. ; UQ(scope,actor_scope,key_hash) |
| key_hash | char(64) | False |  | Hash/HMAC của idempotency key. ; UQ(scope,actor_scope,key_hash) |
| request_hash | char(64) | False |  | HMAC payload chuẩn hóa; key ở secret backend. |
| status | idempotency_status | False | 'PROCESSING' | Trạng thái theo enum của bảng. |
| resource_type | varchar(80) | True |  | Loại kết quả nghiệp vụ cho replay. |
| resource_id | uuid | True |  | ID kết quả nghiệp vụ cho replay. |
| response_minimal | jsonb | True |  | Kết quả replay tối thiểu, không PII. |
| lease_until | timestamptz(3) | True |  | Hạn giữ quyền xử lý tạm thời. |
| expires_at | timestamptz(3) | False |  | Thời điểm hết hạn. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |
| updated_at | timestamptz(3) | False | now() | Thời điểm cập nhật (UTC). |

PK: id
UNIQUE: scope,actor_scope,key_hash
CHECK: `expires_at > created_at`
INDEX: expires_at

## outbox_events
Tac vụ sau commit: cache/sitemap; không chưa PII.

| Field | SQL type | Nullable | Default | Notes |
|---|---|---|---|---|
| id | uuid | False | gen_random_uuid() | Khoá chính do máy chủ sinh. ; PK |
| event_key | varchar(240) | False |  | Khóa duy nhất để dedup side effect. ; UQ(event_key) |
| event_type | varchar(80) | False |  | Loại sự kiện outbox. |
| aggregate_type | varchar(80) | False |  | Loại đối tượng của sự kiện. |
| aggregate_id | uuid | False |  | ID đối tượng trong sự kiện. |
| payload | jsonb | False | '{}'::jsonb | Payload sự kiện, không chứa PII. |
| status | outbox_status | False | 'PENDING' | Trạng thái theo enum của bảng. |
| attempts | integer | False | 0 | Số lần xử lý outbox đã thử. |
| available_at | timestamptz(3) | False | now() | Thời điểm sự kiện được chạy. |
| lease_until | timestamptz(3) | True |  | Hạn giữ quyền xử lý tạm thời. |
| delivered_at | timestamptz(3) | True |  | Mốc side effect được xác nhận. |
| last_error_code | varchar(80) | True |  | Mã lỗi gần nhất của consumer. |
| created_at | timestamptz(3) | False | now() | Thời điểm tạo (UTC). |

PK: id
UNIQUE: event_key
CHECK: `attempts >= 0`
INDEX: status,available_at
