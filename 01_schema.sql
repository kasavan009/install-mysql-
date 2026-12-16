CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE TABLE departments (
  dept_id   INT AUTO_INCREMENT PRIMARY KEY,
  dept_name VARCHAR(50) NOT NULL UNIQUE,
  hod_name  VARCHAR(60) NOT NULL
);

CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(60) NOT NULL,
  email      VARCHAR(80) NOT NULL UNIQUE,
  year       TINYINT NOT NULL CHECK (year BETWEEN 1 AND 4),
  cgpa       DECIMAL(3,2) NOT NULL CHECK (cgpa BETWEEN 0 AND 10),
  dept_id    INT NOT NULL,
  FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
