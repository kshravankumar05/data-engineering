 CREATE SCHEMA IF NOT EXISTS practice_lab;
 use practice_lab;
 
 
 -- 1. Create Tables
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10, 2),
    status VARCHAR(20),
    order_date DATE
);

-- 2. Insert Sample Data (Includes edge cases: users with 0 orders, cancelled orders, NULLs)
INSERT INTO users (user_id, user_name, city, signup_date) VALUES
(1, 'Aarav', 'Hyderabad', '2026-01-10'),
(2, 'Diya', 'Bengaluru', '2026-01-15'),
(3, 'Rohan', 'Hyderabad', '2026-02-01'),
(4, 'Meera', 'Mumbai', '2026-02-10'),
(5, 'Kabir', 'Bengaluru', '2026-03-05');

INSERT INTO orders (order_id, user_id, amount, status, order_date) VALUES
(101, 1, 500.00, 'completed', '2026-01-12'),
(102, 1, 1200.00, 'completed', '2026-02-18'),
(103, 1, 300.00, 'cancelled', '2026-03-01'),
(104, 2, 800.00, 'completed', '2026-01-20'),
(105, 2, 1500.00, 'completed', '2026-03-10'),
(106, 3, 400.00, 'pending', '2026-02-05'),
(107, 4, 2000.00, 'completed', '2026-02-15'),
(108, 4, 2000.00, 'completed', '2026-03-12');


select * from users;
