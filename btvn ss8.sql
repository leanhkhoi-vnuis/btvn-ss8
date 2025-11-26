-- Tạo cơ sở dữ liệu
CREATE DATABASE RetailStore01;
USE RetailStore01;

-- Bảng Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2),
    stock_quantity INT
);

-- Bảng Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(255) NOT NULL,
    city VARCHAR(100)
);

-- Bảng Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(12,2),

    -- Khóa ngoại liên kết tới Customers
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Thêm dữ liệu vào Products
INSERT INTO Products (product_name, price, stock_quantity) VALUES
('Laptop Dell XPS', 32000000, 12),
('iPhone 15', 28000000, 20),
('AirPods Pro 2', 5500000, 50),
('MacBook Air M2', 27000000, 15);

-- Thêm dữ liệu vào Customers
INSERT INTO Customers (customer_name, city) VALUES
('Nguyen Van An', 'Hanoi'),
('Tran Thi Mai', 'Hanoi'),
('Le Minh Hoang', 'Da Nang'),
('Pham Bao Ngoc', 'Ho Chi Minh');

-- Thêm dữ liệu vào Orders
INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-12', 32000000),
(2, '2024-01-15', 5500000),
(1, '2024-02-10', 28000000),
(3, '2024-02-22', 27000000);

SELECT COUNT(*) AS total_products
FROM Products;

SELECT SUM(total_amount) AS total_revenue
FROM Orders;

SELECT AVG(price) AS average_price
FROM Products;

SELECT MAX(total_amount) AS max_order_amount
FROM Orders;

SELECT MIN(total_amount) AS min_order_amount
FROM Orders;

SELECT COUNT(*) AS hanoi_customers_count
FROM Customers
WHERE city = 'Hanoi';

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    salary DECIMAL(12,2),
    hire_date DATE
);

INSERT INTO Employees (full_name, department, salary, hire_date) VALUES
('Nguyen Van A', 'IT', 15000000, '2020-03-10'),
('Tran Thi B', 'Sales', 12000000, '2019-07-22'),
('Le Van C', 'HR', 10000000, '2021-01-15'),
('Pham Thi D', 'IT', 18000000, '2018-11-02'),
('Hoang Van E', 'Sales', 13000000, '2022-05-30');

SELECT COUNT(*) AS number_of_employees
FROM Employees;

SELECT SUM(salary) AS total_monthly_salary
FROM Employees;

SELECT SUM(salary) AS total_monthly_salary
FROM Employees;

SELECT SUM(salary) AS total_monthly_salary
FROM Employees;

SELECT SUM(salary) AS total_monthly_salary
FROM Employees;

SELECT AVG(salary) AS average_salary
FROM Employees;

SELECT MAX(salary) AS highest_salary
FROM Employees;

SELECT MIN(salary) AS lowest_salary
FROM Employees;

SELECT MIN(hire_date) AS earliest_hire_date
FROM Employees;

SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';

-- Tạo bảng Books
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255),
    publication_year INT,
    pages INT
);

-- Tạo bảng BorrowingRecords
CREATE TABLE BorrowingRecords (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    borrow_date DATE,

    -- Khóa ngoại liên kết với Books
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

INSERT INTO Books (title, author, publication_year, pages) VALUES
('Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 1997, 309),
('The Hobbit', 'J.R.R. Tolkien', 1937, 310),
('To Kill a Mockingbird', 'Harper Lee', 1960, 281),
('The Da Vinci Code', 'Dan Brown', 2003, 454),
('The Fault in Our Stars', 'John Green', 2012, 313);

INSERT INTO BorrowingRecords (book_id, borrow_date) VALUES
(1, '2020-01-12'),
(3, '2021-03-05'),
(2, '2019-11-22'),
(4, '2022-07-15'),
(1, '2023-02-10');

SELECT COUNT(*) AS total_books
FROM Books;
 
SELECT SUM(pages) AS total_pages_in_library
FROM Books;

SELECT AVG(pages) AS average_pages_per_book
FROM Books;

SELECT MIN(publication_year) AS oldest_book_year
FROM Books;

SELECT MAX(publication_year) AS newest_book_year
FROM Books;

SELECT MIN(borrow_date) AS first_borrow_date
FROM BorrowingRecords;

SELECT COUNT(*) AS books_after_2000
FROM Books
WHERE publication_year > 2000;

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(12,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(12,2)
);

INSERT INTO Products (product_name, category, price) VALUES
('iPhone 15', 'Electronics', 25000000),
('MacBook Air', 'Electronics', 30000000),
('AirPods Pro', 'Electronics', 5000000),
('The Hobbit', 'Books', 150000),
('Atomic Habits', 'Books', 120000),
('T-Shirt Adidas', 'Clothing', 400000),
('Jeans Levi’s', 'Clothing', 900000),
('Samsung TV 55"', 'Electronics', 12000000),
('Harry Potter', 'Books', 200000),
('Nike Jacket', 'Clothing', 1200000);

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-10', 25000000),
(2, '2024-01-12', 150000),
(1, '2024-02-03', 30000000),
(3, '2024-02-15', 900000),
(2, '2024-03-01', 5000000),
(4, '2024-03-22', 12000000),
(3, '2024-04-05', 1200000);

SELECT 
    category,
    COUNT(*) AS number_of_products
FROM Products
GROUP BY category;

SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;

SELECT 
    category,
    COUNT(*) AS product_count,
    AVG(price) AS avg_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM Products
GROUP BY category;

SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;

SELECT 
    category,
    COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(*) > 5;

SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;

CREATE TABLE Sales (
    transaction_id INT PRIMARY KEY,
    transaction_date DATE,
    customer_id INT,
    total_amount DECIMAL(10, 2)
);

INSERT INTO Sales (transaction_id, transaction_date, customer_id, total_amount) VALUES
(101, '2023-10-02', 21, 75000.00),
(102, '2023-10-02', 35, 120000.00),
(103, '2023-10-03', 42, 350000.00),
(104, '2023-10-05', 21, 55000.00),
(105, '2023-10-07', 50, 210000.00),
(106, '2023-10-10', 35, 85000.00),
(107, '2023-10-11', 61, 450000.00),
(108, '2023-10-15', 21, 150000.00),
(109, '2023-10-18', 73, 95000.00),
(110, '2023-10-20', 42, 25000.00),
(111, '2023-10-22', 50, 320000.00),
(112, '2023-10-25', 21, 110000.00),
(113, '2023-10-27', 88, 180000.00),
(114, '2023-10-29', 35, 65000.00),
(115, '2023-10-30', 91, 295000.00);

SELECT SUM(total_amount) AS total_revenue
FROM Sales;

SELECT AVG(total_amount) AS average_transaction_value
FROM Sales;

SELECT MIN(transaction_date) AS first_transaction_date
FROM Sales;


