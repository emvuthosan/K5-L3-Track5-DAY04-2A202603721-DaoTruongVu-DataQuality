# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Đào Trường Vũ (2A202603721, làm một mình)

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Đủ các trường, `dat_luc` < `ket_thuc_luc` < `ghi_nhan_luc`, giá 64.000, kênh và trạng thái hợp lệ | — |
| 2 | CX1002 | Lỗi | Đầy đủ | Chuyến `hoan_thanh` nhưng `gia_cuoc_vnd` để trống | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh = "Doi tac"` (viết hoa, có khoảng trắng) ngoài miền giá trị `{ung_dung, doi_tac, doanh_nghiep}` | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | `ket_thuc_luc` 08:05 sớm hơn `dat_luc` 08:20 của cùng chuyến | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | `ghi_nhan_luc` = 2026-11-25 10:15, trễ khoảng 3 ngày so với `ket_thuc_luc` 2026-11-22 09:01 (ngưỡng kịp thời 2 giờ) | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id = CX1005` xuất hiện lần hai, trùng với dòng 5 | Tài chính |
| 7 | CX1007 | Nghi vấn | Chính xác | `gia_cuoc_vnd = 47`, quá nhỏ so với các chuyến `doi_tac` khác trong file (47.000–160.000 ở tuần 48); nhiều khả năng thiếu nhân 1.000, nhưng không đủ căn cứ để khẳng định chắc | Tài chính |
| 8 | CX1008 | Lỗi | Duy nhất | `tai_xe_id = "TX0023-B"` không đúng mẫu `TX` + 4 số; hậu tố `-B` trùng số với `TX0023`, nghi tài xế đăng ký hai lần | Data Science |
| 9 | CX1009 | Lỗi | Hợp lệ | `ket_thuc_luc = 2026-12-22 09:05` ở tương lai so với lúc trích (dữ liệu của ngày 22/11/2026); nhiều khả năng gõ nhầm tháng 12 thay vì 11 | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd = -45000`, giá cước âm | Tài chính |

**Cặp chấm chéo là:** không có — bài làm một mình, không có cặp/nhóm bên cạnh thật. Tự chấm chéo: điền phiếu lần 1, nghỉ 15 phút, đọc lại từ đầu như một người chấm khác và ghi chú chỗ khác biệt trước khi chốt bảng trên.

**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** dòng 5 và 6 (cùng `chuyen_id = CX1005`) có thể chấm ngược lại — coi dòng 5 là bản "trùng" và dòng 6 là bản gốc, vì cả hai đều có đủ trường hợp lệ, chỉ khác `ghi_nhan_luc`. Chốt theo đúng cách `scripts/profile.py` tính: dòng xuất hiện **trước** (dòng 5) giữ vai "bản gốc" và được xét riêng lỗi Kịp thời của chính nó; dòng xuất hiện **sau** (dòng 6) mới bị đánh dấu Duy nhất vì trùng với dòng đã thấy trước đó. Chốt theo thứ tự xuất hiện trong file để chấm tay và chạy script luôn khớp nhau.
