# TEAM · Track 5 · Day 04

- **Tên nhóm:** Cá nhân (bài làm một mình, không có nhóm)
- **Lớp:** K5 · L3 · Track 5 (AI20K)
- **Nhóm red-team của chúng tôi trong Lab 4 (nhóm bên cạnh):** Không có nhóm bên cạnh thật — tự đóng vai red-team trên skill của chính mình (xem `ngay-04/lab-4-skill-off.md`)

## Thành viên

Điền một dòng cho mỗi thành viên. Cột "Phần việc trước Ngày 5" chia bốn mảng: quy tắc SQL, SLA, lineage cột, hợp đồng và charter.

| STT | Tên GitHub | Họ và tên (bản riêng) | MSSV (bản riêng) | Phần việc trước Ngày 5 |
|---:|---|---|---|---|
| 1 | emvuthosan | | | Tất cả: quy tắc SQL, SLA, lineage cột, hợp đồng, charter (làm một mình) |

## Vai trong ba chu trình và Lab 4

Vai đổi sau mỗi chu trình: **Người gõ** (gõ SKILL.md và nạp bản mới), **Người đọc slide** (đọc to yêu cầu, giữ giờ), **Người thử** (chạy câu lệnh kiểm thử trong cuộc trò chuyện mới, ghi kết quả và bằng chứng vào `capstone/skills/kiem-thu.md`).

> Bài làm một mình nên không có đổi vai thật giữa nhiều người; một người (emvuthosan) đảm nhiệm cả ba vai ở mỗi chu trình.

| Phần | Người gõ | Người đọc slide | Người thử |
|---|---|---|---|
| Chu trình 1 · skill hồ sơ | emvuthosan | emvuthosan | emvuthosan |
| Chu trình 2 · skill quy tắc | emvuthosan | emvuthosan | emvuthosan |
| Chu trình 3 · skill sự cố | emvuthosan | emvuthosan | emvuthosan |
| Lab 4 · skill-off | emvuthosan | emvuthosan | emvuthosan |

## INDIVIDUAL

Mỗi bạn sao chép mục dưới đây và ghi một việc cụ thể mình đã làm cùng một điều mình học được. Bài viết cá nhân nộp riêng trên LMS.

### @emvuthosan

- **Phần tôi đã đóng góp:** Viết cả ba skill (`caseco-dq-profile`, `caseco-dq-rule`, `caseco-dq-incident`), chạy kiểm thử 11 bài, săn lỗi 10 dòng, chạy Lab 4 skill-off trên dữ liệu tuần 48 (trước và sau khi thêm `scripts/profile.py`), tự red-team ba thẻ và sửa SKILL.md theo kết quả, ghi nhật ký sự cố DQ-1 (đối tác HK02 ghi sai đơn vị tiền), viết 12 quy tắc SQL phủ sáu chiều, SLA, lineage cột, hợp đồng chất lượng và mục Lineage của Charter.
- **Điều tôi học được:** Một quy tắc hay một skill "nghe hợp lý" vẫn có thể sai nặng khi gặp dữ liệu thật — ví dụ chạy nhầm bảng thanh toán như bảng chuyến đi khiến script báo 322/322 dòng là lỗi (gần 100% báo động giả), và một cột thiếu có thể bị bỏ qua âm thầm (hiện "0 lỗi") nếu SKILL.md không bắt phải nói rõ "không đo được". Phải tự kiểm bằng dữ liệu thật và bằng các kịch bản phá hoại, không chỉ đọc lại hướng dẫn bằng chữ, mới biết một skill có đáng tin hay không.

Fork của bài lab hiển thị công khai. Dùng tên GitHub và để trống hai cột họ tên, MSSV trong bản đẩy lên fork. Nếu lớp cần các thông tin này, điền vào bản riêng và gửi qua kênh do giảng viên chỉ định.
