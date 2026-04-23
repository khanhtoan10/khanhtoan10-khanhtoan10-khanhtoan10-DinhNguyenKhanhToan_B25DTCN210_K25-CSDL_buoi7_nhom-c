CREATE DATABASE thithu;
USE thithu;

CREATE TABLE Users (
    user_id VARCHAR(5) PRIMARY KEY,
    user_name VARCHAR(100),
    user_email VARCHAR(100) UNIQUE,
    user_phone VARCHAR(15) UNIQUE
);

CREATE TABLE Products (
    product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(150),
    product_price DECIMAL(10,2),
    stock_quantity INT
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(5),
    order_date DATE,
    total_price DECIMAL(10,2),
    order_status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Order_Details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id VARCHAR(5),
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Users VALUES ('U001', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678');
INSERT INTO Users VALUES ('U002', 'Trần Thị Bích', 'bich.tran@gmail.com', '0923456789');
INSERT INTO Users VALUES ('U003', 'Lê Hoàng Minh', 'minh.le@gmail.com', '0934567890');
INSERT INTO Users VALUES ('U004', 'Phạm Thu Hà', 'ha.pham@gmail.com', '0945678901');
INSERT INTO Users VALUES ('U005', 'Võ Quốc Huy', 'huy.vo@gmail.com', '0956789012');

INSERT INTO Products VALUES ('P001', 'Áo thun nam', 199000, 50);
INSERT INTO Products VALUES ('P002', 'Quần jean nữ', 399000, 40);
INSERT INTO Products VALUES ('P003', 'Giày sneaker', 899000, 30);
INSERT INTO Products VALUES ('P004', 'Túi xách thời trang', 599000, 20);
INSERT INTO Products VALUES ('P005', 'Đồng hồ đeo tay', 1299000, 15);

INSERT INTO Orders VALUES (1, 'U001', '2025-03-01', 398000, 'Completed');
INSERT INTO Orders VALUES (2, 'U002', '2025-03-02', 899000, 'Completed');
INSERT INTO Orders VALUES (3, 'U003', '2025-03-03', 399000, 'Processing');
INSERT INTO Orders VALUES (4, 'U001', '2025-03-04', 2598000, 'Cancelled');
INSERT INTO Orders VALUES (5, 'U004', '2025-03-05', 1797000, 'Pending');

INSERT INTO Order_Details VALUES (1, 1, 'P001', 2, 199000);
INSERT INTO Order_Details VALUES (2, 2, 'P003', 1, 899000);
INSERT INTO Order_Details VALUES (3, 3, 'P002', 1, 399000);
INSERT INTO Order_Details VALUES (4, 4, 'P005', 2, 1299000);
INSERT INTO Order_Details VALUES (5, 5, 'P004', 3, 599000);

UPDATE Users SET user_phone = '096532628' WHERE user_id = 'U003';

UPDATE Orders SET order_status = 'Cancelled' WHERE order_id = 3;

DELETE FROM Orders WHERE order_status = 'Cancelled' AND order_date < '2025-03-04';

SELECT order_id, order_date, order_status FROM Orders WHERE order_status = 'Completed' AND order_date > '2025-03-01';

SELECT user_name, user_phone, user_email FROM Users WHERE user_phone LIKE '09%';

SELECT order_id, user_id, order_date FROM Orders ORDER BY order_date DESC;

SELECT * FROM Orders WHERE order_status = 'Completed' LIMIT 3;

SELECT user_id, user_name FROM Users LIMIT 3 OFFSET 2;

SELECT Orders.order_id, Users.user_name, Orders.order_date, Orders.total_price 
FROM Orders, Users 
WHERE Orders.user_id = Users.user_id AND Orders.order_status = 'Completed';

SELECT Products.product_id, Products.product_name, Order_Details.order_id 
FROM Products LEFT JOIN Order_Details ON Products.product_id = Order_Details.product_id;