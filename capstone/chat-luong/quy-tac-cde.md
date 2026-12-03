# Quy tắc chất lượng cho CDE · Đào Trường Vũ (2A202603721, làm một mình)

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước không âm và không ghi theo nghìn đồng

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi chuyến `trang_thai = hoan_thanh` |
| Ngưỡng | 0 dòng có `gia_cuoc_vnd < 1.000` hoặc âm, mỗi ngày (đề xuất, nhóm xác nhận) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính và Giám đốc Kinh doanh |
| Phục vụ quyết định | Dashboard doanh thu theo kênh (`doanh_thu_theo_kenh`) mà Giám đốc Kinh doanh đọc mỗi sáng |

**Nguồn:** Nhóm (phát hiện từ lỗi `CX1010` giá -45.000 và `CX48150`, `CX48192`, `CX48230`, `CX48306` giá theo nghìn đồng ở tuần 48) · **Hành động khi trượt:** chặn

### DQ-R02 · Thanh toán khớp giá cước chuyến (đối chiếu hai bảng)

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` có thanh toán `thanh_cong` tương ứng trong `thanh_toan` |
| Ngưỡng | Trị tuyệt đối của (so_tien trừ gia_cuoc_vnd) ≤ 1.000 VND ở ≥ 99% chuyến có thanh toán, mỗi ngày (đề xuất, nhóm xác nhận) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Đối soát thanh toán hằng ngày với đối tác và hệ thống thanh toán |

**Nguồn:** Nhóm (phát hiện từ sự cố DQ-1: đối tác HK02 gửi `so_tien` theo nghìn đồng ở tuần 48, xem `ngay-04/nhat-ky-su-co.md`) · **Hành động khi trượt:** chặn

### DQ-R03 · `trang_thai` chỉ nhận hai giá trị hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến trong ngày |
| Ngưỡng | 0 dòng có `trang_thai` ngoài `{hoan_thanh, huy}`, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng phòng Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng phòng Vận hành và Data Engineering |
| Phục vụ quyết định | Bước lọc `stg_chuyen_di` (`WHERE trang_thai = 'hoan_thanh'`) dùng để tính doanh thu và đặc trưng tài xế |

**Nguồn:** Nhóm (phát hiện từ lỗi `trang_thai = "hoan thanh"` thiếu gạch dưới và `"app"`/`"Doi tac"` ở tuần 48) · **Hành động khi trượt:** cách ly

### DQ-R04 · Chuyến hoàn thành không thiếu trường bắt buộc

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.trang_thai` (chuyến `hoan_thanh`) · các cột `gia_cuoc_vnd`, `tai_xe_id`, `ket_thuc_luc` |
| Ngưỡng | ≤ 0,5% chuyến hoàn thành mỗi ngày thiếu một trong ba cột trên (đề xuất, nhóm xác nhận) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng phòng Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng phòng Vận hành |
| Phục vụ quyết định | Báo cáo doanh thu theo kênh và đặc trưng tài xế dùng để xếp chuyến ưu tiên |

**Nguồn:** Nhóm (phát hiện từ `CX1002` thiếu `gia_cuoc_vnd` và 10 dòng thiếu trường ở tuần 48) · **Hành động khi trượt:** cảnh báo

### DQ-R05 · Mã tài xế đúng mẫu, không trùng đăng ký

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến trong ngày |
| Ngưỡng | 0 dòng có `tai_xe_id` không khớp mẫu `TX` + 4 số, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng phòng Quản lý tài xế |
| Khi trượt | Mở sự cố mức 2, báo Trưởng phòng Quản lý tài xế |
| Phục vụ quyết định | Mô hình chấm điểm tài xế (`dac_trung_tai_xe`) dùng xếp chuyến ưu tiên và thưởng tuần |

**Nguồn:** Nhóm (phát hiện từ `TX0023-B`, `TX0041-B` ở `chuyen_di_10_dong.csv` và `chuyen_di_tuan48.csv`) · **Hành động khi trượt:** cảnh báo

### DQ-R06 · Đặc trưng giá trung bình của tài xế không âm hoặc bằng 0 bất thường

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · tài xế có ≥ 5 chuyến đặt trong tuần (dùng cho `dac_trung_tai_xe.gia_tb_vnd`) |
| Ngưỡng | 0 tài xế có `gia_tb_vnd ≤ 0`, mỗi tuần (đề xuất, nhóm xác nhận) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 07:00 mỗi thứ Hai (cùng lúc bước 4 của pipeline) |
| Owner | Trưởng phòng Quản lý tài xế |
| Khi trượt | Mở sự cố mức 2, báo Trưởng phòng Quản lý tài xế và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Mô hình chấm điểm tài xế dùng xếp chuyến ưu tiên và thưởng tuần |

**Nguồn:** Nhóm (phát hiện từ giá cước âm/giá theo nghìn đồng kéo trung bình của tài xế liên quan về 0 hoặc âm) · **Hành động khi trượt:** cảnh báo

### DQ-R07 · `kenh` chỉ nhận ba giá trị hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến trong ngày |
| Ngưỡng | 0 dòng có `kenh` ngoài `{ung_dung, doi_tac, doanh_nghiep}`, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 06:00 mỗi ngày |
| Owner | Giám đốc Kinh doanh |
| Khi trượt | Mở sự cố mức 2, báo Giám đốc Kinh doanh và Data Engineering |
| Phục vụ quyết định | Dashboard doanh thu theo kênh (`doanh_thu_theo_kenh`) nhóm theo `kenh` |

**Nguồn:** Nhóm (phát hiện từ `kenh = "Doi tac"` và `kenh = "app"` ở tuần 48, chạy thật thấy 5 dòng vi phạm) · **Hành động khi trượt:** cách ly

### DQ-R08 · Thanh toán phải ghi đúng đơn vị VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi giao dịch trong ngày |
| Ngưỡng | 0 dòng có `don_vi` khác `VND`, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Đối soát thanh toán và doanh thu kênh đối tác |

**Nguồn:** Nhóm (phát hiện từ sự cố DQ-1 — đối tác HK02 ghi `don_vi = "nghin_VND"`, 15 dòng ở tuần 48, xem `ngay-04/nhat-ky-su-co.md`) · **Hành động khi trượt:** chặn

### DQ-R09 · Mọi thanh toán phải trỏ tới một chuyến đi có thật

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.chuyen_id` · đối chiếu với `chuyen_di.chuyen_id` |
| Ngưỡng | 0 dòng thanh toán có `chuyen_id` không tồn tại trong `chuyen_di`, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính và Data Engineering |
| Phục vụ quyết định | Đối soát thanh toán; tránh ghi nhận doanh thu từ giao dịch mồ côi |

**Nguồn:** Nhóm (quy tắc phòng ngừa; chạy thật trên tuần 48 ra 0 dòng — tuần này không có thanh toán mồ côi, giữ quy tắc để bắt lỗi này ở tuần khác) · **Hành động khi trượt:** cảnh báo

### DQ-R10 · `ghi_nhan_luc` không trễ quá 2 giờ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · mọi chuyến đã có `ket_thuc_luc` hoặc `dat_luc` |
| Ngưỡng | `ghi_nhan_luc` trễ ≤ 2 giờ so với lúc kết thúc (hoặc lúc đặt nếu chưa kết thúc), mỗi dòng |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng phòng Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng phòng Vận hành |
| Phục vụ quyết định | Dashboard doanh thu theo kênh cần dữ liệu ngày hôm trước đầy đủ lúc 06:00 |

**Nguồn:** Nhóm (phát hiện từ cụm 18 chuyến trễ 26–48 giờ ở tuần 48, xem `ngay-04/lab-4-skill-off.md`) · **Hành động khi trượt:** cảnh báo

### DQ-R11 · Mã thanh toán không trùng

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `thanh_toan.thanh_toan_id` · mọi giao dịch trong ngày |
| Ngưỡng | 0 dòng thanh toán thừa do `thanh_toan_id` trùng, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Đối soát thanh toán, tránh tính doanh thu hai lần |

**Nguồn:** Nhóm (quy tắc phòng ngừa; chạy thật trên tuần 48 ra 0 dòng — tuần này chưa có mã thanh toán trùng) · **Hành động khi trượt:** chặn

### DQ-R12 · Thanh toán thành công không thiếu số tiền

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `thanh_toan.so_tien` · giao dịch `trang_thai = thanh_cong` |
| Ngưỡng | 0 dòng thanh toán thành công thiếu `so_tien`, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 06:00 mỗi ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Đối soát thanh toán và báo cáo doanh thu theo kênh |

**Nguồn:** Nhóm (quy tắc phòng ngừa; chạy thật trên tuần 48 ra 0 dòng — tuần này chưa gặp trường hợp này) · **Hành động khi trượt:** chặn
