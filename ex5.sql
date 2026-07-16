USE tsubasa_csdl_session09;

-- =========================================================================
-- 1. TẠO BẢNG ORDERS KÈM CÁC RÀNG BUỘC KHÓA NGOẠI (FOREIGN KEY)
-- =========================================================================
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_amount DECIMAL(15, 2) NOT NULL CHECK (total_amount > 0),
    status ENUM('Pending', 'Success', 'Cancel') DEFAULT 'Pending',
    -- Tạo liên kết khóa ngoại đến bảng customers và products đã có từ bài trước
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- =========================================================================
-- 2. CHÈN 20 BẢN GHI MẪU VÀO BẢNG ORDERS (Kết hợp nhiều trạng thái và khách hàng)
-- =========================================================================
INSERT INTO orders (customer_id, product_id, quantity, total_amount, status) VALUES
(1, 1, 2, 1000000.00, 'Success'),
(1, 4, 1, 300000.00, 'Success'),
(2, 2, 1, 1500000.00, 'Success'),
(2, 3, 2, 4000000.00, 'Success'),
(3, 5, 1, 2500000.00, 'Pending'),
(4, 6, 2, 1600000.00, 'Success'),
(5, 7, 1, 1200000.00, 'Success'),
(5, 11, 2, 900000.00, 'Success'),
(6, 8, 1, 1000000.00, 'Cancel'),
(7, 9, 2, 3500000.00, 'Success'),
(8, 10, 1, 950000.00, 'Success'),
(9, 12, 1, 1100000.00, 'Success'),
(10, 13, 3, 1500000.00, 'Success'),
(11, 14, 1, 1000000.00, 'Success'),
(12, 15, 1, 3500000.00, 'Success'),
(13, 16, 2, 240000.00, 'Success'),
(14, 17, 1, 5555555.00, 'Success'),
(15, 18, 1, 1700000.00, 'Success'),
(16, 19, 2, 1700000.00, 'Success'),
(17, 20, 1, 2000000.00, 'Success');

-- =========================================================================
-- 3. TẠO VIEW PHỨC TẠP BÁO CÁO DOANH THU: view_customer_spending
-- =========================================================================
CREATE OR REPLACE VIEW view_customer_spending AS
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders, -- Đếm tổng số đơn hàng của khách đó
    SUM(o.total_amount) AS total_spent  -- Tính tổng số tiền khách đó đã chi tiêu
FROM customers c
-- Sử dụng LEFT JOIN để giữ lại cả những khách hàng chưa từng mua hàng (nếu có)
LEFT JOIN orders o ON c.customer_id = o.customer_id
-- Nhóm dữ liệu theo định danh duy nhất của từng khách hàng
GROUP BY c.customer_id, c.customer_name;

-- =========================================================================
-- 4. TRUY VẤN KIỂM TRA KẾT QUẢ TỪ VIEW
-- =========================================================================
SELECT * FROM view_customer_spending;
