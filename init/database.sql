SET NAMES utf8mb4

USE money_tracker

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL ,
    description VARCHAR(100)
)

CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    amount DECIMAL NOT NULL,
    description VARCHAR(100) NOT NULL,
    type ENUM('income', 'expense') NOT NULL,
    transaction_date TIMESTAMP NOT NULL,
    categories_id INT,
    FOREIGN KEY (categories_id) REFERENCES categories (id)
)



