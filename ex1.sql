-- 1. Đảm bảo database đã tồn tại và được chọn sử dụng
CREATE DATABASE IF NOT EXISTS tsubasa_csdl_session09;
USE tsubasa_csdl_session09;

-- 2. Xóa bảng cũ nếu có để làm sạch dữ liệu trước khi khởi tạo
DROP TABLE IF EXISTS customers;

-- 3. Tạo cấu trúc bảng customers theo đúng mô tả thuộc tính
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL
);

-- 4. Chèn dữ liệu mẫu gồm 20 bản ghi để khởi tạo bảng hoàn chỉnh
INSERT INTO customers (customer_name, email, phone, address) VALUES
('Alice Smith', 'alice@example.com', '0912345670', '123 Main St'),
('Bob Johnson', 'bob@example.com', '0912345671', '456 Elm St'),
('Carol Williams', 'carol@example.com', '0912345672', '789 Oak St'),
('David Brown', 'david@example.com', '0912345673', '135 Pine St'),
('Eva Jones', 'eva@example.com', '0912345674', '246 Maple St'),
('Frank Miller', 'frank@example.com', '0912345675', '369 Cedar St'),
('Grace Davis', 'grace@example.com', '0912345676', '159 Birch St'),
('Hannah Garcia', 'hannah@example.com', '0912345677', '753 Willow St'),
('Ian Rodriguez', 'ian@example.com', '0912345678', '852 Ash St'),
('Jane Wilson', 'jane@example.com', '0912345679', '951 Cherry St'),
('Ken Martinez', 'ken@example.com', '0912345680', '258 Palm St'),
('Liam Anderson', 'liam@example.com', '0912345681', '369 Spruce St'),
('Mia Taylor', 'mia@example.com', '0912345682', '147 Fir St'),
('Noah Thomas', 'noah@example.com', '0912345683', '258 Larch St'),
('Olivia Moore', 'olivia@example.com', '0912345684', '369 Redwood St'),
('Paul Jackson', 'paul@example.com', '0912345685', '654 Poplar St'),
('Quinn Martin', 'quinn@example.com', '0912345686', '987 Magnolia St'),
('Rita Lee', 'rita@example.com', '0912345687', '321 Willow St'),
('Sam Perez', 'sam@example.com', '0912345688', '654 Hickory St'),
('Tina Thompson', 'tina@example.com', '0912345689', '987 Acacia St');


-- =========================================================================
-- BƯỚC KIỂM TRA 1: TRƯỚC KHI TẠO INDEX
-- =========================================================================
-- Lệnh này xuất ra bảng 1 trong ảnh: type là 'ALL', key là NULL, rows là 20
EXPLAIN SELECT * FROM customers WHERE email = 'tina@example.com';


-- =========================================================================
-- BƯỚC KHỞI TẠO INDEX (TỐI ƯU HÓA)
-- =========================================================================
-- Đặt tên chính xác là 'idx_email' giống ảnh mẫu của bạn
CREATE UNIQUE INDEX idx_email ON customers (email);

-- Tạo Index thường cho cột phone
CREATE INDEX idx_phone ON customers (phone);


-- =========================================================================
-- BƯỚC KIỂM TRA 2: SAU KHI TẠO INDEX
-- =========================================================================
-- Lệnh này xuất ra bảng 2 trong ảnh: type là 'const', key là 'idx_email', rows là 1
EXPLAIN SELECT * FROM customers WHERE email = 'tina@example.com';
