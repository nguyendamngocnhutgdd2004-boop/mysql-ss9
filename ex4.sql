USE tsubasa_csdl_session09;

-- =========================================================================
-- ********************************** Bài tập cơ bản 4 *********************
-- =========================================================================

-- Bước 1: Xóa procedure cũ nếu đã tồn tại để tránh lỗi trùng lặp cấu trúc
DROP PROCEDURE IF EXISTS insert_customer;

-- Bước 2: Tạo Stored Procedure với 4 tham số đầu vào (IN)
DELIMITER //

CREATE PROCEDURE insert_customer(
    IN in_customer_name VARCHAR(50), 
    IN in_email VARCHAR(100), 
    IN in_phone VARCHAR(15), 
    IN in_address VARCHAR(255)
)
BEGIN
    -- Thực hiện hành động thêm mới dữ liệu vào bảng customers
    INSERT INTO customers (customer_name, email, phone, address) 
    VALUES (in_customer_name, in_email, in_phone, in_address);
    
    -- Sử dụng SELECT để trả về thông báo thành công dạng bảng dữ liệu
    SELECT 'Thêm mới khách hàng thành công !' AS message;
END //

DELIMITER ;

-- Bước 3: Gọi thử nghiệm procedure để thêm mới một khách hàng mẫu
CALL insert_customer('Nguyễn Công Hưởng', 'huongcaoha@gmail.com', '0988888888', 'Hà Nội');

-- Bước 4: Truy vấn lại bảng customers để kiểm tra dữ liệu thực tế đã vào chưa
SELECT * FROM customers WHERE email = 'huongcaoha@gmail.com';
