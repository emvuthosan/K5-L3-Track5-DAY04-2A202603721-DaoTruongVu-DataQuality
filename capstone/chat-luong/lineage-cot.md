# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · Đào Trường Vũ (2A202603721, làm một mình)

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.
> Hai dòng đầu là ví dụ đã điền; giữ hoặc sửa, rồi điền tiếp. Xóa các dòng "…" còn thừa.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.don_vi | thanh_toan.don_vi | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.chuyen_id | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

> Chọn một thay đổi có thật ở nguồn (ví dụ hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng,
> hoặc ứng dụng thêm giá trị mới cho `trang_thai`). Lần theo bảng lineage ở trên tới các cột cuối cùng.

**Thay đổi:** Đúng như sự cố DQ-1 đã xảy ra ở tuần 48 (xem `ngay-04/nhat-ky-su-co.md`): hệ thống thanh toán của đối tác HK02 bắt đầu gửi `so_tien` theo đơn vị nghìn đồng (`don_vi = "nghin_VND"`) thay vì VND, cho khoảng 5% số giao dịch mỗi tuần.

**Cột hạ nguồn bị ảnh hưởng:** Theo cạnh `stg_thanh_toan.so_tien ← thanh_toan.so_tien` (DIRECT) rồi `doanh_thu_theo_kenh.doanh_thu_vnd ← stg_thanh_toan.so_tien` (DIRECT AGGREGATION, qua `SUM`): cột cuối cùng bị sai là `doanh_thu_theo_kenh.doanh_thu_vnd` — doanh thu kênh `doi_tac` bị báo **thấp hơn thực tế** vì một phần `so_tien` chỉ còn 1/1.000 giá trị thật trước khi cộng vào `SUM`.

**Báo cho:** Trưởng khối Tài chính (owner `thanh_toan.don_vi`, `thanh_toan.so_tien`) và Giám đốc Kinh doanh (owner `doanh_thu_theo_kenh`, đọc dashboard mỗi sáng).

**Chặn, cảnh báo hay cách ly:** Chặn — vì sai lệch đi thẳng vào số doanh thu dùng để ra quyết định kinh doanh trong ngày (DQ-R08 trong `dq_rules.sql` đặt hành động `chan`).

**Vì sao:** Kiểu dữ liệu của `so_tien` vẫn là số nguyên hợp lệ ở cả hai trường hợp (74.000 hay 74), nên không có kiểm tra kiểu dữ liệu nào bắt được; lỗi chỉ lộ ra qua quy tắc trên miền giá trị của `don_vi` (DQ-R08) hoặc quy tắc đối chiếu `so_tien` với `gia_cuoc_vnd` (DQ-R02) — đúng như cảnh báo "kiểu dữ liệu không bắt được đổi đơn vị" của handout 10.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** `dac_trung_tai_xe.gia_tb_vnd` bị kéo xuống thấp hơn thực tế cho các tài xế có chuyến giá trị nhỏ do lỗi đơn vị (ví dụ các chuyến của đối tác HK02 với `gia_cuoc_vnd` ghi theo nghìn đồng); `dac_trung_tai_xe.ty_le_huy` không bị ảnh hưởng bởi lỗi đơn vị nhưng vẫn tính cả chuyến có `trang_thai` sai định dạng (`"hoan thanh"`) là chuyến chưa huỷ, nên có thể lệch nhẹ nếu quy tắc chuẩn hoá `trang_thai` chưa chạy trước.

**Lệch giữa lúc huấn luyện và lúc chạy:** Bước 4 (`04_dac_trung_tai_xe.sql`) đọc thẳng bảng `chuyen_di` gốc, **không đi qua** bước 1 (`01_stg_chuyen_di.sql`, nơi lọc `trang_thai = 'hoan_thanh'`). Nếu nhóm sửa quy tắc chuẩn hóa `trang_thai` (DQ-R03) chỉ ở bước 1 mà không áp dụng trước bước 4, thì `dac_trung_tai_xe` lúc huấn luyện mô hình (dùng dữ liệu đã được dọn ở một thời điểm) và lúc chạy lại mỗi thứ Hai (dùng `chuyen_di` gốc, có thể đã phát sinh lỗi mới) sẽ tính đặc trưng khác nhau cho cùng một tài xế — đây chính là lệch giữa lúc huấn luyện và lúc chạy (train-serve skew).

**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R03 (`trang_thai` hợp lệ), DQ-R01 (`gia_cuoc_vnd` không âm/không sai đơn vị) và DQ-R05 (`tai_xe_id` đúng mẫu, không trùng đăng ký) nên chạy và được xử lý (chặn hoặc cách ly dòng lỗi) trước khi bước 4 đọc `chuyen_di`, để `dac_trung_tai_xe.gia_tb_vnd`, `ty_le_huy` và việc nhóm theo `tai_xe_id` không bị lệch bởi dữ liệu lỗi chưa được dọn.
