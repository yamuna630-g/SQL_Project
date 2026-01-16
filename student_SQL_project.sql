CREATE DATABASE student_db;

USE student_db;

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50),
    phone VARCHAR(15),
    city VARCHAR(30)
);

SELECT*
FROM members;

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(50),
    author VARCHAR(50),
    category VARCHAR(30),
    price INT
);

SELECT*
FROM books;

CREATE TABLE librarians (
    librarian_id INT PRIMARY KEY,
    name VARCHAR(50),
    shift VARCHAR(20),
    experience INT,
    phone VARCHAR(15)
);

SELECT*
FROM librarians;

CREATE TABLE issued_books (
    issue_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    librarian_id INT,
    issue_date DATE,
    FOREIGN KEY (member_id)
        REFERENCES members (member_id),
    FOREIGN KEY (book_id)
        REFERENCES books (book_id),
    FOREIGN KEY (librarian_id)
        REFERENCES librarians (librarian_id)
);

SELECT*
FROM issued_books;

INSERT INTO members VALUES
(1,'Ravi','ravi@gmail.com','9876543210','Hyderabad'),
(2,'Sita','sita@gmail.com','9123456780','Bangalore'),
(3,'Arjun','arjun@gmail.com','9988776655','Chennai'),
(4,'Priya','priya@gmail.com','9871234567','Delhi'),
(5,'Kiran','kiran@gmail.com','9012345678','Ahmedabad'),
(6,'Anjali','anjali@gmail.com','9345678123','Mumbai'),
(7,'Vikram','vikram@gmail.com','9567891234','Jaipur'),
(8,'Neha','neha@gmail.com','9876541123','Lucknow'),
(9,'Rahul','rahul@gmail.com','9123987654','Kolkata'),
(10,'Pooja','pooja@gmail.com','9098765432','Kochi'),
(11,'Amit','amit@gmail.com','9876001234','Indore'),
(12,'Sneha','sneha@gmail.com','9988123456','Pune'),
(13,'Rohit','rohit@gmail.com','9873456123','Chandigarh'),
(14,'Divya','divya@gmail.com','9345612789','Coimbatore'),
(15,'Manoj','manoj@gmail.com','9001234567','Patna');

INSERT INTO books VALUES
(101,'SQL Basics','Navathe','Education',300),
(102,'Python Guide','Mark','Education',450),
(103,'Java Complete','Herbert','Education',500),
(104,'C Programming','Dennis','Education',350),
(105,'DBMS','Korth','Education',400),
(106,'AI Intro','Russell','Technology',600),
(107,'ML Basics','Tom','Technology',550),
(108,'Web Dev','John','Technology',480),
(109,'Cloud','Alex','Technology',650),
(110,'Networking','Andrew','Technology',420),
(111,'History of India','RC Majumdar','History',300),
(112,'World History','Norman','History',350),
(113,'Economics','Paul','Commerce',400),
(114,'Finance','Robert','Commerce',450),
(115,'Business','Peter','Commerce',500);

INSERT INTO librarians VALUES
(1,'Suresh','Morning',5,'9000000001'),
(2,'Meena','Evening',4,'9000000002'),
(3,'Raj','Morning',6,'9000000003'),
(4,'Kavya','Evening',3,'9000000004'),
(5,'Anil','Morning',7,'9000000005'),
(6,'Sunita','Evening',2,'9000000006'),
(7,'Ramesh','Morning',8,'9000000007'),
(8,'Lakshmi','Evening',4,'9000000008'),
(9,'Venu','Morning',6,'9000000009'),
(10,'Suman','Evening',5,'9000000010'),
(11,'Harsha','Morning',3,'9000000011'),
(12,'Deepa','Evening',4,'9000000012'),
(13,'Kiran','Morning',2,'9000000013'),
(14,'Nisha','Evening',6,'9000000014'),
(15,'Aravind','Morning',5,'9000000015');

INSERT INTO issued_books VALUES
(1,1,101,1,'2024-01-01'),
(2,2,102,2,'2024-01-02'),
(3,3,103,3,'2024-01-03'),
(4,4,104,4,'2024-01-04'),
(5,5,105,5,'2024-01-05'),
(6,6,106,6,'2024-01-06'),
(7,7,107,7,'2024-01-07'),
(8,8,108,8,'2024-01-08'),
(9,9,109,9,'2024-01-09'),
(10,10,110,10,'2024-01-10'),
(11,11,111,11,'2024-01-11'),
(12,12,112,12,'2024-01-12'),
(13,13,113,13,'2024-01-13'),
(14,14,114,14,'2024-01-14'),
(15,15,115,15,'2024-01-15');

SHOW tables;

SELECT b.title, l.name AS librarian
FROM issued_books i
JOIN books b ON i.book_id = b.book_id
JOIN librarians l ON i.librarian_id = l.librarian_id
WHERE l.shift = 'Morning';

SELECT m.name AS member_name,
       b.title AS book_title,
       l.name AS librarian_name,
       i.issue_date
FROM issued_books i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id
JOIN librarians l ON i.librarian_id = l.librarian_id;

SELECT m.name, b.title
FROM issued_books i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id;

SELECT m.name, b.title, i.issue_date
FROM issued_books i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id
WHERE i.issue_date BETWEEN '2024-01-01' AND '2024-01-10';

SELECT COUNT(*) AS total_issued_books
FROM issued_books;

SELECT l.name, COUNT(i.issue_id) AS total_books
FROM issued_books i
JOIN librarians l ON i.librarian_id = l.librarian_id
GROUP BY l.name;