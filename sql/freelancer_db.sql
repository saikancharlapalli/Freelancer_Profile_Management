-- MySQL Schema for Freelancer Profile Management System
CREATE DATABASE IF NOT EXISTS freelancer_db;
USE freelancer_db;

CREATE TABLE IF NOT EXISTS freelancers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    title VARCHAR(150) NOT NULL,
    skills VARCHAR(255) NOT NULL,
    experience_years INT NOT NULL DEFAULT 0,
    experience_details TEXT NOT NULL,
    portfolio_title VARCHAR(150) NOT NULL,
    portfolio_url VARCHAR(255),
    portfolio_details TEXT NOT NULL,
    hourly_rate DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Optional sample seed records (demo password for both: 1234)
INSERT INTO freelancers (
    full_name, email, password, title, skills,
    experience_years, experience_details,
    portfolio_title, portfolio_url, portfolio_details, hourly_rate
) VALUES
(
    'Ananya Sharma',
    'ananya@example.com',
    SHA2('1234', 256),
    'Java Full Stack Developer',
    'Java, Servlets, JSP, JDBC, MySQL',
    3,
    '3 years building web applications using Java, Servlets, JSP, JDBC, and MySQL.',
    'Invoice & Billing Portal',
    'https://github.com/example/invoice-portal',
    'Multi-user invoicing and client tracking application deployed on Apache Tomcat 9.',
    850.00
),
(
    'Rohan Verma',
    'rohan@example.com',
    SHA2('1234', 256),
    'Backend & JDBC Developer',
    'Java, JDBC, MySQL, REST APIs',
    4,
    '4 years designing relational MySQL schemas and backend services for SaaS platforms.',
    'Inventory Tracker',
    'https://github.com/example/inventory-tracker',
    'Warehouse inventory CRUD portal with prepared-statement filtering and reporting.',
    950.00
)
ON DUPLICATE KEY UPDATE email = email;
