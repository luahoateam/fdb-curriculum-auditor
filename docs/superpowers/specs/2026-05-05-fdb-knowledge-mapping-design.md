# Design Specification: FDB Knowledge Mapping System

**Date:** 2026-05-05
**Status:** Draft
**Owner:** Ban Soạn thảo FDB

## 1. Mục tiêu hệ thống
Xây dựng công cụ nội bộ giúp Ban soạn thảo chương trình Fintech and Digital Business (FDB) rà soát, ánh xạ tri thức từ các học giả lớn (Robert Shiller, Richard Thaler...) vào chương trình đào tạo hiện tại, từ đó xác định các lỗ hổng về Đạo đức (Ethics) và Tài chính hành vi (Behavioral Finance).

## 2. Kiến trúc kỹ thuật (Tech Stack)
- **Backend Framework:** Hono (Node.js/Workers)
- **API Documentation:** Chanfana (OpenAPI/Swagger UI)
- **Database:** Cloudflare D1 (SQL) - Lưu metadata và mapping.
- **Storage:** Cloudflare R2 - Lưu trữ file giáo trình/syllabus gốc (PDF/Word).
- **Deployment:** Cloudflare Workers.

## 3. Mô hình dữ liệu (Database Schema)
### 3.1. Bảng `courses` (Học phần)
- `id`: INTEGER PRIMARY KEY
- `code`: TEXT (Mã môn học, ví dụ: INS6058)
- `name`: TEXT (Tên môn học)
- `credits`: INTEGER
- `level`: TEXT (Bachelor/Master)

### 3.2. Bảng `scholars` (Học giả & Tác phẩm)
- `id`: INTEGER PRIMARY KEY
- `name`: TEXT (Tên học giả, ví dụ: Robert Shiller)
- `book_title`: TEXT (Tên cuốn sách chính)
- `url`: TEXT (Link tham khảo)

### 3.3. Bảng `concepts` (Khái niệm cốt lõi)
- `id`: INTEGER PRIMARY KEY
- `scholar_id`: INTEGER (FK -> scholars.id)
- `name`: TEXT (Tên khái niệm, ví dụ: Animal Spirits, Nudge)
- `description`: TEXT (Mô tả khái niệm)

### 3.4. Bảng `knowledge_maps` (Ánh xạ & Lỗ hổng)
- `id`: INTEGER PRIMARY KEY
- `course_id`: INTEGER (FK -> courses.id)
- `concept_id`: INTEGER (FK -> concepts.id)
- `status`: TEXT (VALUES: 'Present', 'Gap')
- `evidence_note`: TEXT (Ghi chú minh chứng, ví dụ: "Nằm ở trang 45 giáo trình")
- `r2_file_key`: TEXT (Đường dẫn file trong R2 nếu có)

## 4. Danh sách API chính (Endpoints)
- `GET /api/courses`: Danh sách học phần và tình trạng rà soát.
- `GET /api/concepts`: Danh sách các khái niệm tri thức cần ánh xạ.
- `POST /api/mapping`: Tạo hoặc cập nhật ánh xạ giữa Khái niệm và Học phần.
- `GET /api/reports/gaps`: Xuất danh sách các khái niệm "Gap" (chưa được đưa vào chương trình).
- `POST /api/files/upload`: Tải file syllabus lên R2 và liên kết với học phần.

## 5. Tính năng gợi ý thông minh
Hệ thống sử dụng logic SQL đơn giản (`LIKE %keyword%`) để gợi ý các học phần có khả năng chứa khái niệm dựa trên tên môn học (ví dụ: "Ethics" gợi ý môn "Philosophy").

## 6. Kế hoạch triển khai sơ bộ
1. Khởi tạo project Hono + Chanfana.
2. Thiết lập D1 Schema và R2 Bucket.
3. Import dữ liệu ban đầu từ tài liệu hiện có (file docx/txt).
4. Xây dựng giao diện Swagger để Ban soạn thảo bắt đầu rà soát.
