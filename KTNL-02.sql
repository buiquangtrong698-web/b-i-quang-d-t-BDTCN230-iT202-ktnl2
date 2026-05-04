CREATE DATABASE TEST2;
USE TEST2;

-- 1. Bảng Books
CREATE TABLE Books (
    book_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(150) NOT NULL UNIQUE,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'Available',
    published_year INT
);

-- 2. Bảng Members
CREATE TABLE Members (
    member_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL
);

-- 3. Bảng Loans
CREATE TABLE Loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id VARCHAR(5) NOT NULL,
    member_id VARCHAR(5) NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- 4. Bảng Fines
CREATE TABLE Fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT NOT NULL,
    fine_amount DECIMAL(10,2) NOT NULL,
    fine_reason VARCHAR(255) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);

-- thêm dữ liệu bảng books 
INSERT INTO Books (book_id, title, author, category, price, status, published_year )
VALUE 
('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);

-- thêm dữ liệu bảng Members
INSERT INTO Members (member_id, full_name, email, phone, membership_type)
VALUE 
('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');

-- thêm dữ liệu bảng Loans
INSERT INTO Loans (loan_id, book_id, member_id, loan_date, return_date)
VALUE 
(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
(2, 'B04', 'M03', '2025-11-12', NULL),
(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
(4, 'B02', 'M05', '2025-12-01', NULL),
(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
(6, 'B05', 'M03', '2025-12-10', NULL);

-- thêm dữ liệu bảng Fines
INSERT INTO Fines (fine_id, loan_id, fine_amount, fine_reason)
VALUE 
(1, 1, 15000.00, 'Quá hạn 5 ngày'),
(2, 3, 5000.00, 'Làm rách trang sách'),
(3, 5, 20000.00, 'Quá hạn 7 ngày');

-- UPDATE 1
UPDATE Members
SET membership_type = 'Teacher'
WHERE member_id = 'M01';

SET SQL_SAFE_UPDATES = 0;
-- UPDATE 2
UPDATE Books
SET price = price * 1.05
WHERE category = 'Công nghệ';

-- DELETE
DELETE FROM Fines
WHERE fine_amount < 10000;

-- UPDATE 3
UPDATE Books
SET status = 'Lost'
WHERE published_year < 2020;

-- UPDATE 4
UPDATE Loans
SET return_date = CURDATE()
WHERE member_id = 'M01' AND return_date IS NULL;

-- 1 Liệt kê tất cả sách có giá từ 100,000 đến 500,000.
SELECT * FROM Books
WHERE price BETWEEN 100000 AND 500000;

-- 2 Lấy thông tin full_name, email của độc giả có họ 'Nguyễn'.
SELECT full_name, email
FROM Members
WHERE full_name LIKE 'Nguyễn%';

-- 3 Hiển thị danh sách sách gồm title, author, sắp xếp theo price giảm dần.
SELECT title, author
FROM Books
ORDER BY price DESC;

-- 4 Lấy ra 3 cuốn sách mới nhất (dựa trên published_year).
SELECT * FROM Books
ORDER BY published_year DESC
LIMIT 3;

-- 5 Hiển thị thông tin mượn sách (Loans) diễn ra trong tháng 11/2025.
SELECT * FROM Loans
WHERE MONTH(loan_date) = 11 AND YEAR(loan_date) = 2025;

-- 6 Hiển thị danh sách các cuốn sách có tên (title) bắt đầu bằng chữ 'L' hoặc kết thúc bằng chữ 'n' 
SELECT * FROM Books
WHERE title LIKE 'L%' OR title LIKE '%n';

-- 7 Lấy thông tin các đơn mượn sách có ngày mượn (loan_date) nằm trong khoảng từ '2025-11-01' đến '2025-12-15' 
SELECT * FROM Loans
WHERE loan_date BETWEEN '2025-11-01' AND '2025-12-15';

-- 8 Hiển thị danh sách độc giả gồm member_id, full_name, phone và sắp xếp theo tên độc giả (full_name) theo bảng chữ cái (A-Z) 
SELECT member_id, full_name, phone
FROM Members
ORDER BY full_name ASC;




