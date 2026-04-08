CREATE DATABASE ZEPHYRLUX;
USE ZEPHYRLUX;

-- USERS TABLE 
CREATE TABLE Users ( 
    user_id INT PRIMARY KEY IDENTITY(1,1), 
    password NVARCHAR(255) NOT NULL, 
    name NVARCHAR(100) NOT NULL, 
    email NVARCHAR(100) UNIQUE NOT NULL, 
    phone VARCHAR(15), 
    address NVARCHAR(255) 
); 
 -- ADMIN TABLE 
CREATE TABLE Admins ( 
    admin_id INT PRIMARY KEY IDENTITY(1,1), 
    username NVARCHAR(50) UNIQUE NOT NULL, 
    password NVARCHAR(255) NOT NULL 
); 
 -- PRODUCTS TABLE 
CREATE TABLE Products ( 
    product_id INT PRIMARY KEY IDENTITY(1,1), 
    name NVARCHAR(100) NOT NULL, 
    description NVARCHAR(MAX), 
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0), 
    category NVARCHAR(50), 
    stock INT NOT NULL CHECK (stock >= 0), 
    admin_id INT, 
    FOREIGN KEY (admin_id) REFERENCES Admins(admin_id) 
); 
 -- ORDERS TABLE 
CREATE TABLE Orders ( 
    order_id INT PRIMARY KEY IDENTITY(1,1), 
    user_id INT NOT NULL, 
    order_date DATETIME DEFAULT GETDATE(), 
    status NVARCHAR(50) DEFAULT 'Pending', 
    total_amount DECIMAL(10,2) CHECK (total_amount >= 0), 
    FOREIGN KEY (user_id) REFERENCES Users(user_id) 
); 
 -- ORDER ITEMS TABLE 
CREATE TABLE OrderItems ( 
    item_id INT PRIMARY KEY IDENTITY(1,1), 
    order_id INT NOT NULL, 
    product_id INT NOT NULL, 
    quantity INT NOT NULL CHECK (quantity > 0), 
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0), 
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE, 
    FOREIGN KEY (product_id) REFERENCES Products(product_id) 
); 
 -- CART TABLE 
CREATE TABLE Cart ( 
    cart_id INT PRIMARY KEY IDENTITY(1,1), 
    user_id INT NOT NULL, 
    product_id INT NOT NULL, 
    quantity INT NOT NULL CHECK (quantity > 0), 
    FOREIGN KEY (user_id) REFERENCES Users(user_id), 
    FOREIGN KEY (product_id) REFERENCES Products(product_id) 
); 
 -- WISHLIST TABLE 
CREATE TABLE Wishlist ( 
    wishlist_id INT PRIMARY KEY IDENTITY(1,1), 
    user_id INT NOT NULL, 
    product_id INT NOT NULL, 
    FOREIGN KEY (user_id) REFERENCES Users(user_id), 
    FOREIGN KEY (product_id) REFERENCES Products(product_id) 
); 
 -- RETURNS TABLE 
CREATE TABLE Returns ( 
    return_id INT PRIMARY KEY IDENTITY(1,1), 
    user_id INT NOT NULL, 
    order_id INT NOT NULL, 
    return_date DATE DEFAULT GETDATE(), 
    status NVARCHAR(50) DEFAULT 'Pending', 
    reason NVARCHAR(255), 
    FOREIGN KEY (user_id) REFERENCES Users(user_id), 
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) 
);

INSERT INTO Users (password, name, email, phone, address) VALUES
('hashedpass1', 'Ahmed Khan', 'ahmed.khan@example.com', '03001234567', 'House 1, Street 1, DHA Phase 5, Lahore'),
('hashedpass2', 'Fatima Ali', 'fatima.ali@example.com', '03017654321', 'Apartment 10, Block A, Clifton, Karachi'),
('hashedpass3', 'Usman Tariq', 'usman.tariq@example.com', '03029876543', 'Bungalow 5, Sector F-8/3, Islamabad'),
('hashedpass4', 'Aisha Bibi', 'aisha.bibi@example.com', '03032345678', 'Plot 22, Gulshan-e-Iqbal, Karachi'),
('hashedpass5', 'Muhammad Hassan', 'muhammad.hassan@example.com', '03048765432', 'Flat 3, Johar Town, Lahore'),
('hashedpass6', 'Zara Khalid', 'zara.khalid@example.com', '03051122334', 'House 15, Street 7, Bahria Town, Rawalpindi'),
('hashedpass7', 'Ali Raza', 'ali.raza@example.com', '03069988776', 'Shop 2, Anarkali Bazaar, Lahore'),
('hashedpass8', 'Sana Iqbal', 'sana.iqbal@example.com', '03074455667', 'Cottage 8, Model Town, Lahore'),
('hashedpass9', 'Imran Malik', 'imran.malik@example.com', '03083322110', 'Plot 10, Shah Faisal Town, Karachi'),
('hashedpass10', 'Hira Noor', 'hira.noor@example.com', '03095566778', 'House 7, Street 3, G-9/1, Islamabad');

INSERT INTO Admins (username, password) VALUES
('admin_pk', 'adminpass123'),
('super_admin', 'superpass!@#'),
('product_manager', 'prodmgmtpass');

INSERT INTO Products (name, description, price, category, stock, admin_id) VALUES
('Pakistani Lawn Suit', 'Beautiful embroidered 3-piece lawn suit for women.', 3500.00, 'Apparel', 150, 1),
('Handmade Ceramic Mug', 'Locally crafted ceramic mug, perfect for tea or coffee.', 850.00, 'Home & Kitchen', 200, 2),
('Basmati Rice (5kg)', 'Premium quality extra long grain Basmati rice.', 1200.00, 'Groceries', 500, 1),
('Leather Wallet', 'Genuine leather wallet for men, multiple card slots.', 2800.00, 'Accessories', 75, 3),
('Traditional Peshawari Chappal', 'Authentic handmade Peshawari Chappal for men.', 2000.00, 'Footwear', 100, 1),
('Pakistani Mangoes (1kg)', 'Fresh, sweet, and juicy Pakistani mangoes.', 450.00, 'Fruits', 300, 2),
('Cricket Bat', 'High-quality Kashmir willow cricket bat.', 5500.00, 'Sports', 30, 3),
('Urdu Poetry Book', 'Collection of classic Urdu ghazals and nazms.', 950.00, 'Books', 120, 1),
('Embroidered Cushion Cover', 'Decorative cushion cover with traditional embroidery.', 600.00, 'Home Decor', 80, 2),
('Spices Set (Pakistani Cuisine)', 'Assortment of essential spices for Pakistani dishes.', 1500.00, 'Groceries', 180, 1),
('Smart Phone (Model X)', 'Latest smartphone model with advanced features.', 85000.00, 'Electronics', 50, 3),
('Organic Honey (500g)', 'Pure, organic honey sourced from local farms.', 1100.00, 'Groceries', 90, 2);

INSERT INTO Orders (user_id, order_date, status, total_amount) VALUES
(1, '2024-06-25 10:30:00', 'Completed', 7800.00),
(2, '2024-06-26 14:15:00', 'Processing', 3500.00),
(3, '2024-06-27 09:00:00', 'Pending', 2000.00),
(4, '2024-06-27 16:45:00', 'Completed', 1200.00),
(1, '2024-06-28 11:20:00', 'Shipped', 1350.00),
(5, '2024-06-28 18:00:00', 'Pending', 85000.00),
(6, '2024-06-29 09:30:00', 'Processing', 5500.00),
(7, '2024-06-29 13:00:00', 'Completed', 950.00),
(8, '2024-06-30 10:00:00', 'Pending', 600.00),
(9, '2024-06-30 15:00:00', 'Shipped', 1500.00);

INSERT INTO OrderItems (order_id, product_id, quantity, price) VALUES
(1, 12, 1, 3500.00),
(1, 4, 1, 2800.00),
(1, 2, 2, 850.00),
(2, 12, 1, 3500.00),
(3, 5, 1, 2000.00),
(4, 3, 1, 1200.00),
(5, 6, 3, 450.00),
(6, 11, 1, 85000.00),
(7, 7, 1, 5500.00),
(8, 8, 1, 950.00),
(9, 9, 1, 600.00),
(10, 10, 1, 1500.00);

INSERT INTO Cart (user_id, product_id, quantity) VALUES
(1, 3, 1),
(2, 2, 1),
(3, 12, 1),
(4, 5, 2),
(5, 7, 1),
(6, 12, 1),
(7, 4, 1);


INSERT INTO Wishlist (user_id, product_id) VALUES
(1, 6),
(1, 8),
(2, 4),
(3, 2),
(5, 12),
(6, 3),
(7, 10),
(8, 9),
(9, 11);

INSERT INTO Returns (user_id, order_id, return_date, status, reason) VALUES
(1, 1, '2024-07-05', 'Approved', 'Wrong size for clothing item.'),
(3, 3, '2024-07-01', 'Pending', 'Changed mind about the product.'),
(4, 4, '2024-07-03', 'Rejected', 'Item damaged by customer.');


