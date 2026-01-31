CREATE DATABASE IF NOT EXISTS blood_donation_db;
USE blood_donation_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user'
);

CREATE TABLE donors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    blood_group VARCHAR(5) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(10) NOT NULL,
    city VARCHAR(50) NOT NULL,
    weight DOUBLE,
    height DOUBLE,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    disease VARCHAR(255)
);

INSERT INTO users (name, email, password, role)
VALUES ('Admin', 'admin@gmail.com', '12345', 'admin');

SHOW TABLES;
DESCRIBE donors;
DESCRIBE users;

drop table donors;
select * from users;
select * from donors;
SELECT email, role FROM users;

delete from donor where role='user';
SELECT email, password, role FROM users WHERE email='admin@gmail.com';

