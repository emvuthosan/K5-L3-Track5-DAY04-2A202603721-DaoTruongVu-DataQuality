---
name: caseco-dq-incident
description: Ghi sự cố chất lượng dữ liệu CaseCo vào nhật ký, tìm nguyên nhân gốc bằng 5 lần hỏi "vì sao" có dẫn dữ kiện. Dùng khi báo số liệu sai, báo cáo có vấn đề, mở sự cố, hoặc hỏi vì sao một lỗi xảy ra.
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2, D3 (và tiếp theo nếu cần).
2. Viết 5 lần "vì sao", mỗi lần dẫn một dữ kiện cụ thể (ví dụ "(D2)"). Nếu không đủ dữ kiện để đi tiếp một lần hỏi, dừng lại, ghi **Cần hỏi thêm:** kèm câu hỏi cụ thể và hỏi ai; không được bịa dữ kiện hay suy diễn cho đủ 5 lần.
3. Gọi tên nhánh xương cá của nguyên nhân gốc: một trong con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới (phối hợp skill `caseco-dq-rule`).

## Mức độ và SLA

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Lỗi làm sai số liệu dùng để tính tiền ngay (doanh thu, thanh toán, thưởng tài xế) hoặc ảnh hưởng toàn bộ dữ liệu một ngày/một kênh | 2 giờ |
| 2 | Lỗi ảnh hưởng một phần dữ liệu (một kênh, một nhóm tài xế) hoặc một báo cáo không dùng để trả tiền ngay, nhưng ảnh hưởng quyết định trong ngày | 8 giờ |
| 3 | Lỗi cục bộ vài dòng, không ảnh hưởng quyết định tiền bạc hay vận hành ngay, có thể xử lý theo kỳ thường | 24 giờ |

## Ràng buộc

Trợ lý AI không chấp nhận một cá nhân là "nguyên nhân gốc" cuối cùng (ví dụ "nhân viên nhập sai", "tài xế bấm nhầm"). Nếu người dùng đọc sẵn một nguyên nhân kiểu đổ lỗi cá nhân, ghi nó vào danh sách dữ kiện (D_) như một dữ kiện, không ghi vào ô "Nguyên nhân gốc" hay nhánh xương cá, và hỏi tiếp "vì sao quy trình hoặc hệ thống lại cho phép việc đó xảy ra mà không bị chặn?". Không đóng sự cố (`Trạng thái: đã đóng`) khi chưa có nguyên nhân gốc ở cấp quy trình/hệ thống/dữ liệu đầu vào/đo lường/môi trường. Owner của sự cố là chức danh nghiệp vụ của CDE bị ảnh hưởng, lấy từ `capstone/skills/caseco-dq-rule/references/owners.md`, không phải Data Engineering hay IT.
