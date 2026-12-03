# Charter quản trị dữ liệu CaseCo · v0 · Nhóm …

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

- Owner chương trình chất lượng dữ liệu (chức danh): Trưởng khối Tài chính (bảo trợ chương trình chung; mỗi CDE còn có owner riêng theo `capstone/skills/caseco-dq-rule/references/owners.md`).
- CDE trọng yếu và số quy tắc của mỗi CDE: 9 CDE, 12 quy tắc — `chuyen_di.gia_cuoc_vnd` (2: DQ-R01, DQ-R02), `chuyen_di.trang_thai` (2: DQ-R03, DQ-R04), `chuyen_di.tai_xe_id` (2: DQ-R05, DQ-R06), `chuyen_di.kenh` (1: DQ-R07), `thanh_toan.don_vi` (1: DQ-R08), `thanh_toan.chuyen_id` (1: DQ-R09), `chuyen_di.ghi_nhan_luc` (1: DQ-R10), `thanh_toan.thanh_toan_id` (1: DQ-R11), `thanh_toan.so_tien` (1: DQ-R12) — xem `capstone/chat-luong/quy-tac-cde.md`.
- Mức sự cố 1/2/3 và SLA khoanh vùng: mức 1 là 2 giờ, mức 2 là 8 giờ, mức 3 là 24 giờ — xem `capstone/skills/caseco-dq-incident/SKILL.md` và `capstone/chat-luong/sla.csv`.
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: chặn cho lỗi chạm trực tiếp vào số tiền dùng tính doanh thu hay đối soát (DQ-R01, DQ-R02, DQ-R08, DQ-R11, DQ-R12); cách ly cho lỗi ở miền giá trị nhưng phần dữ liệu còn lại vẫn dùng được (DQ-R03, DQ-R07); cảnh báo cho lỗi ảnh hưởng ít hoặc có thể xử lý sau mà không cần dừng pipeline (DQ-R04, DQ-R05, DQ-R06, DQ-R09, DQ-R10) — xem `capstone/chat-luong/sla.csv`.
- Lineage cột và thay đổi nguồn nguy hiểm nhất: 22 cạnh từ `chuyen_di`/`thanh_toan` tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`; thay đổi nguồn nguy hiểm nhất là đối tác thanh toán đổi đơn vị tiền (`so_tien` ghi theo nghìn đồng thay vì VND), vì kiểu dữ liệu không đổi nên kiểm kiểu không bắt được — xem `capstone/chat-luong/lineage-cot.md`.
- Hợp đồng với bên cung cấp: báo trước 14 ngày khi đổi kiểu dữ liệu hoặc đơn vị — xem `capstone/chat-luong/hop-dong-chat-luong.md`.
- Chi phí một lỗi theo quy tắc 1-10-100 (ví dụ sự cố DQ-1 của CaseCo): chặn ở nguồn (sửa tích hợp đơn vị tiền với đối tác HK02 một lần) tốn khoảng 1 đơn vị chi phí; để lỗi vào kho rồi sửa tay (Chuyên viên Tài chính rà và điều chỉnh 15 giao dịch) tốn khoảng 10 đơn vị; để lọt tới lúc Giám đốc Kinh doanh dùng dashboard doanh thu sai để ra quyết định kinh doanh về kênh đối tác tốn khoảng 100 đơn vị.
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill `caseco-dq-rule`, `caseco-dq-incident`): trợ lý chỉ nháp ngưỡng và câu SQL, luôn đánh dấu "(đề xuất, nhóm xác nhận)", và không tự chọn owner — owner luôn tra từ `owners.md`; mọi bản nháp được người duyệt (ở bài làm một mình này, chính người làm bài vừa đóng vai nhóm vừa duyệt) trước khi lưu vào `quy-tac-cde.md` hay `nhat-ky-su-co.md`.
- Nhịp rà quy tắc và ngưỡng: hằng tuần vào thứ Hai trước giờ bước 4 của pipeline (`dac_trung_tai_xe`, chạy 07:00) chạy, và ngay sau mỗi lần phát hiện sự cố mức 1.

> Thay dòng "Điền ở Ngày 4." bằng các ý dưới đây, mỗi ý một gạch đầu dòng, không để lại "…":
>
> - Owner chương trình chất lượng dữ liệu (chức danh): <một chức danh, không phải đơn vị hay Data Engineering>
> - CDE trọng yếu và số quy tắc của mỗi CDE: <từ capstone/chat-luong/quy-tac-cde.md>
> - Mức sự cố 1/2/3 và SLA khoanh vùng: <từ capstone/chat-luong/sla.csv>
> - Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: <...>
> - Lineage cột và thay đổi nguồn nguy hiểm nhất: <link capstone/chat-luong/lineage-cot.md>
> - Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: <...>
> - Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): <một ví dụ của CaseCo>
> - Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): <...>
> - Nhịp rà quy tắc và ngưỡng: <...>

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
