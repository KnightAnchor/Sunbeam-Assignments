
create database mern_web_db;

use mern_web_db;

create table departments
(
department_id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(50) UNIQUE NOT NULL,
location VARCHAR(50) NOT NULL
);


CREATE table if not exists users
(
id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
phone VARCHAR(15) UNIQUE,
city VARCHAR(50) NOT NULL,
role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
is_active BOOLEAN DEFAULT TRUE,
department_id INT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (department_id) references departments(department_id)
);


INSERT INTO departments 
VALUES
(1,'IT','Pune'),
(2,'HR','Mumbai'),
(3,'Finance','Nashik'),
(4,'Marketing','Nagpur'),
(5,'Sales','Kolhapur');



desc users;
INSERT INTO users
(id, first_name, last_name, email, phone, city, role, is_active, department_id)
VALUES
(1, 'Rahul', 'Patil', 'rahul@example.com', '9000000001', 'Pune', 'ADMIN', TRUE, 1),
(2, 'Priya', 'Sharma', 'priya@example.com', '9000000002', 'Mumbai', 'STAFF', TRUE, 2),
(3, 'Amit', 'Deshmukh', 'amit@example.com', '9000000003', 'Pune', 'STAFF', TRUE, 1),
(4, 'Sneha', 'Joshi', 'sneha@example.com', '9000000004', 'Nashik', 'STAFF', TRUE, 3),
(5, 'Rohan', 'Shinde', 'rohan@example.com', '9000000005', 'Mumbai', 'ADMIN', TRUE, 2),
(6, 'Neha', 'Pawar', 'neha@example.com', '9000000006', 'Pune', 'STAFF', TRUE, 1),
(7, 'Akash', 'Kadam', 'akash@example.com', '9000000007', 'Nagpur', 'STAFF', TRUE, 4),
(8, 'Pooja', 'Jadhav', 'pooja@example.com', '9000000008', 'Kolhapur', 'STAFF', TRUE, 5),
(9, 'Aditya', 'More', 'aditya@example.com', '9000000009', 'Pune', 'STAFF', TRUE, 1),
(10, 'Sakshi', 'Kulkarni', 'sakshi@example.com', '9000000010', 'Mumbai', 'ADMIN', TRUE, 2);


-- Q3. Display all records from both the users and departments tables.
SELECT * from users;
select * from departments;

-- Q4. Display only the first name, last name, email and phone number of all users.
select first_name,last_name,email,phone FROM users;

-- Q5. Display all users belonging to Pune.
SELECT * from users
WHERE city = 'Pune';

-- Q6. Display all active STAFF members belonging to Pune.
SELECT *
FROM users
WHERE city = 'Pune'
  AND role = 'STAFF'
  AND is_active = TRUE;

-- Q7. Display all users belonging to either Mumbai or Nashik.
SELECT * FROM users 
WHERE city IN ('Mumbai','Nashik');

-- Q8. Display all users in ascending order of their first name.
SELECT * FROM users 
ORDER BY first_name ASC;

-- Q9. Display the five most recently added users based on their ID.
SELECT * from users
ORDER BY id DESC LIMIT 5;

-- Q10. Display the first name, last name and department name of all users along with their respective departments

SELECT u.first_name,u.last_name,d.department_name FROM users as u
INNER JOIN departments as d
on u.department_id = d.department_id;

-- Q11. Display the first name, last name and email of all users working in the IT department.
SELECT u.first_name,u.last_name,u.email FROM users as u 
INNER JOIN departments as d
on u.department_id = d.department_id 
WHERE d.department_name = 'IT';

-- Q12. Display the first name, last name and department location of all users working in departments located in mumbai
SELECT u.first_name,u.last_name,d.location FROM users as u
INNER JOIN departments as d
on u.department_id = d.department_id
WHERE d.location = 'Mumbai';

-- Q13. Display the first name, last name and department name of all users having the ADMIN role along with their respective departments.

SELECT u.first_name,u.last_name,d.department_name from users as u
inner join departments as d
on u.department_id = d.department_id
where role = 'ADMIN';

-- Q14. Display the first name, last name, user city and department name of all users belonging to Pune.
SELECT u.first_name,u.last_name,u.city,d.department_name
from users as u INNER JOIN departments as d 
ON u.department_id = d.department_id
where u.city = 'Pune';

-- Q15. Display all users along with their department names, sorted alphabetically by department name
SELECT id, first_name, last_name, email, phone, city, role, is_active, u.department_id,department_name from users as u 
left join departments as d
ON u.department_id = d.department_id
ORDER BY department_name ASC;

