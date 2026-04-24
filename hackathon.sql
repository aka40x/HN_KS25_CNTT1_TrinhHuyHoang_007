CREATE DATABASE HACKATHON;
USE HACKATHON;

-- Phan 1
-- 1
CREATE TABLE Users(
	user_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Categories(
	category_id VARCHAR(5) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Book(
	book_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(100) NOT NULL UNIQUE,
    category_id VARCHAR(5) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Borrows(
	borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(5) NOT NULL,
    book_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL,
    borrow_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);
-- 2
INSERT INTO Users(user_id, full_name, email, phone)
VALUES 
	('U01', 'Nguyễn Văn An', 'a@m.com', '0912345678'),
    ('U02', 'Trần Thị Bích', 'b@m.com', '0923456789'),
    ('U03', 'Lê Hoàng Minh', 'mi@m.com', '0934567890'),
    ('U04', 'Phạm Thu Hà', 'h@m.com', '0945678901'),
    ('U05', 'Võ Quốc Huy', 'hu@m.com', '0956789012');
    
INSERT INTO Categories(category_id, category_name)
VALUES
	('C01', 'IT'),
    ('C02', 'Literature'),
    ('C03', 'Science'),
    ('C04', 'History');
    
INSERT INTO Book(book_id, title, category_id, price, stock)
VALUES
	('B01', 'Clean Code', 'C01', 250000, 10),
    ('B02', 'Design Pattern', 'C01', 300000, 5),
    ('B03', 'Tat Den', 'C02', 50000, 20),
    ('B04', 'Universe', 'C03', 150000, 8),
    ('B05', 'Sapiens', 'C04', 200000, 15);
    
INSERT INTO Borrows(user_id, book_id, status, borrow_date)
VALUES
	('U01', 'B01', 'Borrowing', '2025-10-01'),
    ('U02', 'B03', 'Returned', '2025-10-02'),
    ('U01', 'B02', 'Returned', '2025-10-03'),
    ('U04', 'B05', 'Lost', '2025-10-04'),
    ('U05', 'B01', 'Borrowing', '2025-10-05');
    
-- 3    
UPDATE Book
SET price = price * 1.05,
	stock = stock + 10
WHERE title = 'Sapiens';

-- 4
UPDATE Users
SET phone = '0999999999'
WHERE user_id = 'U03';

-- 5
DELETE FROM Borrows
WHERE status = 'Returned' AND borrow_date < '2025-10-03';

-- Phan 2
-- 6 
SELECT book_id, title, price
FROM Book 
WHERE price BETWEEN 100000 AND 250000 AND stock > 0;

-- 7
SELECT full_name, email
FROM Users
WHERE full_name LIKE 'Nguyen%';

-- 8 
SELECT borrow_id, user_id, borrow_date
FROM Borrows
ORDER BY borrow_date DESC; 	

-- 9 
SELECT *
FROM Book
ORDER BY price DESC
LIMIT 3;

-- 10
SELECT title, stock
FROM Book
LIMIT 2
OFFSET 2;

-- Phan 3
-- 11
SELECT borrow_id, u.full_name, b.title, borrow_date
FROM Borrows as br
JOIN Users as u
	ON br.user_id = u.user_id
JOIN Book as b
	ON br.book_id = b.book_id;

-- 12
SELECT c.category_name AS Danh_mục, b.title AS Tựa_sách FROM Categories as c
LEFT JOIN Book as b
	ON b.category_id = c.category_id;

-- 13
SELECT status, COUNT(status) AS Total_Borrows
FROM Borrows
GROUP BY status;

-- 14
SELECT u.full_name AS Tên, COUNT(br.user_id) AS Lượt_Mượn
FROM Users AS u
JOIN Borrows AS br
	ON br.user_id = u.user_id
GROUP BY u.full_name
HAVING COUNT(br.user_id) > 2;
    
-- 15
SELECT book_id, title, price
FROM Book
WHERE price < (
	SELECT AVG(price)
    FROM Book
);
    
-- 16
SELECT full_name, phone
FROM Users
WHERE user_id IN (
	SELECT user_id
    FROM Borrows
    WHERE book_id = 'B01'
);
