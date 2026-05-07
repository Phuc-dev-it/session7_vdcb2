/*
Derived Table = bảng tạm tạo ra từ subquery trong FROM
Vì SQL coi nó như một bảng thật, mà bảng thì phải có tên
*/
CREATE DATABASE payment_system;
USE payment_system;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(12,0),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students VALUES
(1, 'Nguyen A'),
(2, 'Tran B'),
(3, 'Le C');

INSERT INTO Payments (student_id, amount) VALUES
(1, 5000000),
(1, 6000000), 
(2, 3000000),
(2, 2000000),
(3, 7000000),
(3, 5000000); 

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
);

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;