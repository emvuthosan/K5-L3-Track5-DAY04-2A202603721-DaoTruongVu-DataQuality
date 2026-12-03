-- Quy tắc chất lượng chạy được · CaseCo · Đào Trường Vũ (2A202603721, làm một mình)
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác mà
--     nhóm không được xem: "WHERE chuyen_id = 'CX48038'" sẽ không bắt được gì ở tuần đó.
--
-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';
--
-- Mười hai quy tắc dưới đây được viết và chạy thử trực tiếp trên du-lieu/chuyen_di_tuan48.csv và
-- du-lieu/thanh_toan_tuan48.csv (python3 -m labkit --chay-luat), số dòng vi phạm ghi lại ở cột "Đo bằng"
-- của mỗi thẻ trong quy-tac-cde.md khớp với số in ra khi chạy file này.

-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
-- Giá cước không âm và không được ghi theo nghìn đồng (trừ giá 0 có mã FREE100 — không phải lỗi).
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd IS NOT NULL
  AND (gia_cuoc_vnd < 0 OR (gia_cuoc_vnd < 1000 AND COALESCE(ma_khuyen_mai, '') <> 'FREE100'));

-- DQ-R02 | Nhất quán | chuyen_di.gia_cuoc_vnd
-- Đối chiếu hai bảng: thanh toán thành công phải khớp giá cước chuyến trong phạm vi 1.000 VND.
WITH v AS (
  SELECT c.chuyen_id, c.gia_cuoc_vnd, t.so_tien
  FROM chuyen_di AS c
  JOIN thanh_toan AS t ON t.chuyen_id = c.chuyen_id
  WHERE c.trang_thai = 'hoan_thanh' AND t.trang_thai = 'thanh_cong' AND t.don_vi = 'VND'
)
SELECT COUNT(*) FROM v WHERE gia_cuoc_vnd >= 5000 AND ABS(so_tien - gia_cuoc_vnd) > 1000;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
-- trang_thai chỉ nhận hai giá trị hợp lệ.
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Đầy đủ | chuyen_di.trang_thai
-- Chuyến hoàn thành không thiếu gia_cuoc_vnd, tai_xe_id hay ket_thuc_luc.
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (gia_cuoc_vnd IS NULL OR tai_xe_id IS NULL OR ket_thuc_luc IS NULL);

-- DQ-R05 | Duy nhất | chuyen_di.tai_xe_id
-- Mã tài xế phải đúng mẫu TX + 4 số; hậu tố khác (ví dụ -B) nghi là đăng ký trùng.
SELECT COUNT(*) FROM chuyen_di
WHERE tai_xe_id IS NOT NULL AND NOT (tai_xe_id GLOB 'TX[0-9][0-9][0-9][0-9]');

-- DQ-R06 | Chính xác | chuyen_di.tai_xe_id
-- Giá cước trung bình (bỏ qua chuyến khuyến mãi FREE100) của một tài xế có từ 5 chuyến đặt
-- trở lên không được bằng 0 hoặc âm — dùng cho đặc trưng gia_tb_vnd của mô hình chấm điểm tài xế.
SELECT COUNT(*) FROM (
  SELECT tai_xe_id,
         AVG(CASE WHEN trang_thai = 'hoan_thanh' AND COALESCE(ma_khuyen_mai, '') <> 'FREE100'
                  THEN gia_cuoc_vnd END) AS gia_tb
  FROM chuyen_di
  WHERE tai_xe_id IS NOT NULL
  GROUP BY tai_xe_id
  HAVING COUNT(*) >= 5 AND gia_tb IS NOT NULL AND gia_tb <= 0
);

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
-- kenh chỉ nhận ba giá trị hợp lệ.
SELECT COUNT(*) FROM chuyen_di WHERE kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
-- Mọi thanh toán phải ghi đơn vị VND (bắt lỗi đối tác gửi số tiền theo đơn vị khác, ví dụ nghìn đồng).
SELECT COUNT(*) FROM thanh_toan WHERE don_vi <> 'VND';

-- DQ-R09 | Nhất quán | thanh_toan.chuyen_id
-- Đối chiếu hai bảng: mọi thanh toán phải trỏ tới một chuyến đi có thật.
SELECT COUNT(*) FROM thanh_toan AS t
WHERE NOT EXISTS (SELECT 1 FROM chuyen_di AS c WHERE c.chuyen_id = t.chuyen_id);

-- DQ-R10 | Kịp thời | chuyen_di.ghi_nhan_luc
-- ghi_nhan_luc không được trễ quá 2 giờ so với lúc chuyến kết thúc (hoặc lúc đặt nếu chưa kết thúc).
SELECT COUNT(*) FROM chuyen_di
WHERE ghi_nhan_luc IS NOT NULL
  AND (julianday(ghi_nhan_luc) - julianday(COALESCE(ket_thuc_luc, dat_luc))) * 24 > 2;

-- DQ-R11 | Duy nhất | thanh_toan.thanh_toan_id
-- Số dòng thừa: mỗi mã thanh toán xuất hiện n lần thì có n-1 dòng thừa.
SELECT COALESCE(SUM(n - 1), 0) FROM (
  SELECT COUNT(*) AS n FROM thanh_toan GROUP BY thanh_toan_id HAVING COUNT(*) > 1);

-- DQ-R12 | Đầy đủ | thanh_toan.so_tien
-- Thanh toán đã ghi thành công không được thiếu so_tien.
SELECT COUNT(*) FROM thanh_toan WHERE trang_thai = 'thanh_cong' AND so_tien IS NULL;
