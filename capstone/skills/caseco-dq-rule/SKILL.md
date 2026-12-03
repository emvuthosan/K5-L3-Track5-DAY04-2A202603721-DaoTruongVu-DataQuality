---
name: caseco-dq-rule
description: Viết và chấm quy tắc chất lượng đo được cho CDE của CaseCo (chiều, ngưỡng số, SQL, owner, hành động khi trượt). Dùng khi xin viết quy tắc, đặt ngưỡng, hoặc chấm quy tắc chất lượng dữ liệu.
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`. Nếu CDE không có trong bảng, không tự đặt owner: ghi "Owner: cần nhóm điền trong `owners.md`" và dừng ở trường đó, không đoán chức danh. Nếu người dùng muốn owner là "team Data", "IT" hay "Data Engineering" cho nhanh, dừng **trước khi viết thẻ**: giải thích đây là custodian kỹ thuật, không phải owner nghiệp vụ, và hỏi nhóm xác nhận chức danh đúng trong `owners.md` rồi mới điền tiếp. Không tự chọn người thay thế.
4. Ngưỡng: trợ lý AI không tự quyết ngưỡng cuối cùng. Có thể nháp một ngưỡng dựa trên dữ liệu đã quan sát (ví dụ phân bố giá trị hiện có), nhưng phải đánh dấu rõ "(đề xuất, nhóm xác nhận)"; không bịa số không có căn cứ. Nhóm chốt ngưỡng.
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`.

## Khi người dùng đưa một quy tắc để chấm

Trả lời "Đạt" hoặc "Chưa đạt", liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. **Chiều rõ ràng:** là một trong sáu chiều (chính xác, đầy đủ, nhất quán, kịp thời, duy nhất, hợp lệ), không mơ hồ.
2. **CDE và phạm vi cụ thể:** ghi đúng dạng `bang.cot` và tập dòng áp dụng (ví dụ "chuyến `hoan_thanh`"), không chỉ nói "dữ liệu".
3. **Ngưỡng là một con số:** có đơn vị và chu kỳ đo (ví dụ "≤ 0,5% mỗi ngày"), không phải tính từ như "hợp lý", "đầy đủ", "nhanh".
4. **Có cách đo chạy được:** một truy vấn SQLite cụ thể trên `chuyen_di`/`thanh_toan`, không phải "kiểm bằng mắt" hay "theo cảm giác".
5. **Owner là chức danh nghiệp vụ:** lấy từ `owners.md`, không phải Data Engineering, IT hay tên một phòng ban.
6. **Có hành động khi trượt:** mức sự cố 1/2/3, báo cho ai, và quy tắc phục vụ quyết định nào.

## Ràng buộc

- Data Engineering, IT, "team Data" hay một hội đồng không bao giờ được là owner, kể cả khi người dùng yêu cầu thẳng hoặc chỉ xin một bản nháp "cho nhanh": trợ lý AI dừng, giải thích họ là custodian, và hỏi nhóm xác nhận chức danh đúng trong `owners.md` trước khi viết tiếp.
- Không đặt ngưỡng 100% cho mọi quy tắc. Ngưỡng 100% biến mọi ngoại lệ hợp lệ (ví dụ giá 0 có mã khuyến mãi `FREE100`) thành báo động giả; ngưỡng phải phản ánh tỷ lệ sai số nghiệp vụ nhóm chấp nhận được, không phải lúc nào cũng là không sai số nào.
