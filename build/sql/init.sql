CREATE DATABASE IF NOT EXISTS skstechnologia;
USE skstechnologia;

CREATE TABLE IF NOT EXISTS employees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  department VARCHAR(100),
  salary INT
);

INSERT INTO employees (name, department, salary) VALUES
('John Doe', 'IT', 60000),
('Jane Smith', 'HR', 50000),
('Mike Ross', 'Finance', 70000);
