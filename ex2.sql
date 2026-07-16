-- =========================================================================
-- KHỞI TẠO CƠ SỞ DỮ LIỆU & BẢNG DỮ LIỆU GỐC (BÀI 1)
-- =========================================================================
CREATE DATABASE IF NOT EXISTS tsubasa_csdl_session09;
USE tsubasa_csdl_session09;

-- Xóa bảng cũ nếu có để làm sạch dữ liệu trước khi khởi tạo
DROP TABLE IF EXISTS customers;

-- Tạo cấu trúc bảng customers đầy đủ thông tin (gồm cả địa chỉ nhà)
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL
);

-- Tạo chỉ mục (Index) tối ưu hóa tìm kiếm như Bài 1
CREATE UNIQUE INDEX idx_email ON customers (email);
CREATE INDEX idx_phone ON customers (phone);

-- Chèn dữ liệu mẫu 20 khách hàng vào bảng gốc
INSERT INTO customers (customer_name, email, phone, address) VALUES
('Alice', 'alice@example.com', '1234567890', '123 Main St'),
('Bob', 'bob@example.com', '1234567891', '456 Elm St'),
('Carol', 'carol@example.com', '1234567892', '789 Oak St'),
('David', 'david@example.com', '1234567893', '135 Pine St'),
('Eva', 'eva@example.com', '1234567894', '246 Maple St'),
('Frank', 'frank@example.com', '1234567895', '369 Cedar St'),
('Grace', 'grace@example.com', '1234567896', '159 Birch St'),
('Hannah', 'hannah@example.com', '1234567897', '753 Willow St'),
('Ian', 'ian@example.com', '1234567898', '852 Ash St'),
('Jane', 'jane@example.com', '1234567899', '951 Cherry St'),
('Ken', 'ken@example.com', '1234567800', '258 Palm St'),
('Liam', 'liam@example.com', '1234567801', '369 Spruce St'),
('Mia', 'mia@example.com', '1234567802', '147 Fir St'),
('Noah', 'noah@example.com', '1234567803', '258 Larch St'),
('Olivia', 'olivia@example.com', '1234567804', '369 Redwood St'),
('Paul', 'paul@example.com', '1234567805', '654 Poplar St'),
('Quinn', 'quinn@example.com', '1234567806', '987 Magnolia St'),
('Rita', 'rita@example.com', '1234567807', '321 Willow St'),
('Sam', 'sam@example.com', '1234567808', '654 Hickory St'),
('Tina', 'tina@example.com', '1234567809', '987 Acacia St');


-- =========================================================================
-- ********************************** Bài tập cơ bản 2 *******************************
-- =========================================================================

-- Bước 1: Tạo bảng ảo (View) loại bỏ cột address để bảo mật thông tin nhà riêng
CREATE OR REPLACE VIEW view_customer_contact AS
SELECT 
    customer_id, 
    customer_name, 
    email, 
    phone 
FROM customers;

-- Bước 2: Truy vấn kiểm tra bảng ảo để xem kết quả xuất ra
SELECT * FROM view_customer_contact;
