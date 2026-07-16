USE tsubasa_csdl_session09;

-- Xóa thủ tục cũ nếu đã tồn tại để tránh lỗi trùng lặp
DROP PROCEDURE IF EXISTS add_order;

DELIMITER //

CREATE PROCEDURE add_order(
    IN _customer_id INT,
    IN _product_id INT,
    IN _quantity INT,
    OUT _message VARCHAR(255)
)
BEGIN
    -- Khai báo biến cục bộ để lưu số lượng tồn kho hiện tại và giá sản phẩm
    DECLARE current_stock INT;
    DECLARE product_price DECIMAL(10,2);
    DECLARE total_spent DECIMAL(15,2);

    -- 1. Lấy số lượng tồn kho và giá của sản phẩm hiện tại
    SELECT stock, price INTO current_stock, product_price 
    FROM products 
    WHERE product_id = _product_id;

    -- 2. Kiểm tra logic điều kiện tồn kho
    IF current_stock IS NULL THEN
        SET _message = 'Sản phẩm không tồn tại trên hệ thống.';
        
    ELSEIF current_stock < _quantity THEN
        -- Trường hợp không đủ hàng trong kho
        SET _message = 'Không đủ số lượng sản phẩm để đặt hàng.';
        
    ELSE
        -- Trường hợp đủ hàng: Tiến hành đặt hàng bằng Transaction bảo mật dữ liệu
        START TRANSACTION;
        
        -- Tính toán tổng tiền đơn hàng dựa trên số lượng và giá sản phẩm
        SET total_spent = product_price * _quantity;
        
        -- Hành động A: Tạo mới một đơn hàng trong bảng orders
        INSERT INTO orders (customer_id, product_id, quantity, total_amount, status)
        VALUES (_customer_id, _product_id, _quantity, total_spent, 'Success');
        
        -- Hành động B: Trừ số lượng tồn kho của sản phẩm tương ứng
        UPDATE products 
        SET stock = stock - _quantity 
        WHERE product_id = _product_id;
        
        COMMIT;
        
        -- Gán thông báo thành công cho tham số OUT
        SET _message = 'Thêm đơn hàng thành công!';
    END IF;
END //

DELIMITER ;
SELECT order_id, customer_id, product_id, quantity, total_amount, status 
FROM orders 
ORDER BY order_id DESC;
SELECT product_id, product_name, price, stock 
FROM products;

