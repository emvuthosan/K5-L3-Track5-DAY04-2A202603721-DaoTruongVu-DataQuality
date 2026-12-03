# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Đào Trường Vũ (2A202603721, làm một mình)

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Ứng dụng đặt xe CaseCo (bảng `chuyen_di`) và hệ thống thanh toán, gồm cả các đối tác tích hợp thanh toán (ví dụ đối tác có mã `doi_tac_id = HK02`) (bảng `thanh_toan`)
**Bên sử dụng:** Data Engineering (vận hành pipeline `du-lieu/sql/`), Giám đốc Kinh doanh (dashboard `doanh_thu_theo_kenh`), nhóm Khoa học dữ liệu (mô hình chấm điểm tài xế đọc `dac_trung_tai_xe`)
**Owner hợp đồng (chức danh):** Trưởng khối Tài chính

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | số nguyên | VND (đồng), không có số lẻ | ≥ 0; 0 chỉ hợp lệ khi có `ma_khuyen_mai` | DQ-R01 | accuracy, conformity |
| chuyen_di.trang_thai | chữ | một trong hai mã cố định | `hoan_thanh` hoặc `huy`, viết liền gạch dưới, không khoảng trắng | DQ-R03 | conformity |
| chuyen_di.tai_xe_id | chữ | mã định danh | khớp mẫu `TX` + đúng 4 chữ số, mỗi tài xế chỉ một mã | DQ-R05 | conformity, uniqueness |
| chuyen_di.kenh | chữ | một trong ba mã cố định | `ung_dung`, `doi_tac` hoặc `doanh_nghiep`, viết liền gạch dưới, chữ thường | DQ-R07 | conformity |
| thanh_toan.so_tien | số nguyên | theo đơn vị ghi ở `don_vi` | ≥ 0; phải khớp `gia_cuoc_vnd` của `chuyen_id` tương ứng trong phạm vi 1.000 VND khi `don_vi = VND` | DQ-R02, DQ-R12 | accuracy, consistency |
| thanh_toan.don_vi | chữ | mã đơn vị tiền cố định | chỉ nhận `VND`; mọi đơn vị khác (ví dụ `nghin_VND`) phải được quy đổi trước khi gửi, không gửi trực tiếp cho CaseCo | DQ-R08 | conformity, consistency |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14

**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trưởng khối Tài chính (với các cột tiền: `gia_cuoc_vnd`, `so_tien`, `don_vi`); Trưởng phòng Vận hành (với `trang_thai`); Trưởng phòng Quản lý tài xế (với `tai_xe_id`) — mỗi owner quyết định trong phạm vi CDE mình phụ trách, không phải Data Engineering.

**dbt contract có bắt được đổi đơn vị không:** Không. [Model contract của dbt](https://docs.getdbt.com/docs/mesh/govern/model-contracts) chỉ kiểm **tên cột và kiểu dữ liệu** lúc build — `so_tien` vẫn là kiểu số nguyên (`INTEGER`) y hệt trước và sau khi đối tác HK02 đổi từ ghi theo VND (`74000`) sang nghìn đồng (`74`), nên dbt contract sẽ build "xanh" dù dữ liệu đã sai gấp 1.000 lần. Chỉ quy tắc kiểm **miền giá trị** của `don_vi` (DQ-R08) hoặc quy tắc **đối chiếu** `so_tien` với `gia_cuoc_vnd` (DQ-R02) trong `dq_rules.sql` mới bắt được — đây là lý do hợp đồng này phải nêu rõ miền giá trị và mã quy tắc cho từng cột, không thể dừng ở việc khai báo kiểu dữ liệu.
