#!/bin/bash

echo "Starting MySQL..."
mysqld_safe --datadir=/var/lib/mysql &

sleep 10

echo "Configuring database..."

mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS librarydb;

CREATE USER IF NOT EXISTS 'library_user'@'localhost' IDENTIFIED BY 'library_pass';
GRANT ALL PRIVILEGES ON librarydb.* TO 'library_user'@'localhost';
FLUSH PRIVILEGES;

USE librarydb;

CREATE TABLE IF NOT EXISTS books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200),
    author VARCHAR(200),
    isbn VARCHAR(100),
    quantity INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150),
    roll_no VARCHAR(100) UNIQUE,
    contact VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS issued_books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    book_id INT,
    issue_date DATE,
    return_date DATE,
    fine FLOAT DEFAULT 0,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);
EOF

echo "Starting Flask..."
python app.py

#!/bin/bash

echo "Starting MySQL..."
service mysql start

sleep 5

echo "Starting Flask App..."
python app.py
