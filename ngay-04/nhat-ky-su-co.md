# Nhật ký sự cố chất lượng dữ liệu · Đào Trường Vũ (2A202603721, làm một mình)

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.

### DQ-1 · Đối tác HK02 gửi số tiền theo nghìn đồng, lọt cả vào giá cước

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | Chưa có quy tắc (phát hiện qua hồ sơ chất lượng `scripts/profile.py`, chưa có quy tắc tương ứng trong `dq_rules.sql` trước sự cố này) |
| Phát hiện lúc, bởi | 2026-11-30, 06:10 (ngay sau giờ trích dữ liệu 06:00) · chạy `python3 scripts/profile.py du-lieu/chuyen_di_tuan48.csv --thanh-toan du-lieu/thanh_toan_tuan48.csv --ngay-trich "2026-11-30 06:00"` ở Lab 4 chặng 2 |
| Mức độ | 1 · Sai trực tiếp số tiền dùng để tính doanh thu kênh đối tác và đối soát thanh toán, ảnh hưởng nhiều dòng trải suốt cả tuần |
| Owner | Trưởng khối Tài chính |
| SLA | 2 giờ (mức 1) |
| Ảnh hưởng | Bảng `doanh_thu_theo_kenh` (dòng `kenh = doi_tac`) bị tính thiếu doanh thu; đối soát thanh toán với đối tác HK02 bị sai; dashboard của Giám đốc Kinh doanh đọc số liệu sai |
| Trạng thái | đang xử lý |

**Dữ kiện:** D1: trong `thanh_toan_tuan48.csv` có đúng 15 dòng ghi `don_vi = "nghin_VND"` thay vì `"VND"` (ví dụ `TT480010`, `CX48011`, `so_tien = 160`). D2: toàn bộ 15 dòng ở D1 đều thuộc các chuyến có `doi_tac_id = "HK02"` — không đối tác nào khác (`TT03`, `KS01`) bị. D3: trong 15 chuyến đó, có 4 chuyến (`CX48150`, `CX48192`, `CX48230`, `CX48306`) mà cả cột `gia_cuoc_vnd` trong `chuyen_di_tuan48.csv` cũng bị ghi theo nghìn đồng (ví dụ `105` thay vì khoảng `105.000`), không chỉ cột `so_tien` của thanh toán. D4: 15 chuyến của đối tác HK02 trải từ 2026-11-23 đến 2026-11-28 (gần suốt tuần 48), không dồn vào một ngày. D5: kiểu dữ liệu của `so_tien` và `gia_cuoc_vnd` vẫn là số nguyên hợp lệ ở mọi dòng trên — không câu kiểm kiểu dữ liệu nào báo lỗi.

**5 lần vì sao**

1. Vì sao 15 giao dịch thanh toán của đối tác HK02 ghi sai đơn vị "nghin_VND" thay vì "VND"? Vì hệ thống thanh toán phía đối tác HK02 gửi số tiền theo đơn vị nghìn đồng trong dữ liệu trả về, khác với quy ước VND của các đối tác khác (D1, D2).
2. Vì sao pipeline nạp dữ liệu của CaseCo không phát hiện hoặc quy đổi sự khác biệt đơn vị này trước khi ghi vào kho? Vì bước nạp (`du-lieu/sql/02_stg_thanh_toan.sql`) chỉ lọc theo `trang_thai`, đọc `so_tien` như một số nguyên, không có bước kiểm tra hay quy đổi theo `don_vi` hoặc theo từng đối tác (D1, D5).
3. Vì sao lỗi đơn vị còn lan cả vào `gia_cuoc_vnd` ở 4 chuyến, chứ không chỉ ở thanh toán? Vì `gia_cuoc_vnd` được ghi trực tiếp từ số liệu phía đối tác gửi cho mỗi chuyến đặt qua kênh `doi_tac`, cùng một nguồn dữ liệu bị lỗi đơn vị, nên khi đối tác gửi sai đơn vị thì cả hai cột cùng bị ảnh hưởng ở một số chuyến (D2, D3).
4. Vì sao chưa có quy tắc chất lượng nào bắt lỗi "đúng kiểu số nhưng sai đơn vị" trước khi dữ liệu này được dùng để tính doanh thu? Vì trước sự cố này, nhóm chưa viết quy tắc đối chiếu `thanh_toan.so_tien` với `chuyen_di.gia_cuoc_vnd`, cũng chưa có quy tắc kiểm `thanh_toan.don_vi = 'VND'`; kiểm kiểu dữ liệu (INTEGER) vẫn "xanh" vì 105 và 105.000 đều là số nguyên hợp lệ (D5).
5. Vì sao vấn đề của đối tác HK02 kéo dài suốt tuần (23–28/11) mà không ai phát hiện sớm hơn Lab 4? Vì không có cảnh báo tự động theo dõi phân phối giá trị `so_tien`/`gia_cuoc_vnd` theo từng đối tác; lỗi chỉ lộ ra khi chạy `profile.py` ở Lab 4 — tức là trước đó việc phát hiện lỗi còn ở mức "tự phát" (D4).

**Nguyên nhân gốc:** Chưa có bước chuẩn hóa/kiểm tra đơn vị tiền theo từng đối tác tại điểm tích hợp dữ liệu, và chưa có quy tắc chất lượng đối chiếu `so_tien` với `gia_cuoc_vnd` hay kiểm `don_vi`, nên dữ liệu sai đơn vị của đối tác HK02 đi thẳng vào kho mà không bị chặn. · **Nhánh xương cá:** dữ liệu đầu vào

**Sửa ở nguồn:** Làm việc với đối tác HK02 để sửa tích hợp gửi đúng đơn vị VND; bổ sung bước chuẩn hóa đơn vị theo từng đối tác ở `02_stg_thanh_toan.sql` trước khi tính doanh thu; thêm trường "đơn vị tiền" bắt buộc theo từng đối tác vào hợp đồng dữ liệu (`hop-dong-chat-luong.md`).
**Quy tắc mới:** Một quy tắc kiểm `thanh_toan.don_vi = 'VND'` cho mọi dòng, và một quy tắc đối chiếu `|so_tien - gia_cuoc_vnd|` theo từng `chuyen_id` (xem `DQ-R07`, `DQ-R08` trong `capstone/chat-luong/dq_rules.sql`).
**Cần hỏi thêm:** Xác nhận với đối tác HK02 liệu các giao dịch của tuần trước tuần 48 có bị ảnh hưởng tương tự không, và từ ngày nào tích hợp của họ bắt đầu gửi sai đơn vị.
