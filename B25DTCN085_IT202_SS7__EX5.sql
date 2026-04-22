/*Việc đặt một Scalar Subquery (truy vấn con trả về một giá trị duy nhất, ở đây là giá trung bình AVG(price)) ngay bên trong mệnh đề SELECT giúp giải quyết trọn vẹn "nỗi đau kỹ thuật" này vì:

Giữ nguyên chi tiết: Main query (truy vấn chính) vẫn quét qua từng dòng của bảng khóa học, cho phép in ra thông tin chi tiết của từng khóa (title, price) mà không bị gộp dòng như khi dùng GROUP BY.

Chiếu tổng quan vào chi tiết: Truy vấn con (SELECT AVG(price) FROM ...) hoạt động độc lập để tính ra một hằng số (giá trung bình của toàn sàn). Giá trị tổng quan này sau đó được "đính kèm" vào từng dòng chi tiết của truy vấn chính, cho phép bạn thực hiện phép tính toán học (trừ) ngay lập tức.*/

SELECT 
    title, 
    price, 
    -- Tính chênh lệch: Giá khóa học hiện tại TRỪ ĐI (Giá trung bình toàn bộ khóa học)
    price - (SELECT AVG(price) FROM courses) AS Price_Difference
FROM 
    courses;