CREATE DATABASE supermarket_db; 
USE supermarket_db; 
CREATE TABLE suppliers ( 
supplier_id INT AUTO_INCREMENT PRIMARY KEY, 
supplier_name VARCHAR(100) NOT NULL, 
contact_no VARCHAR(15) NOT NULL, 
company_name VARCHAR(100) 
); 
CREATE TABLE employees ( 
emp_id INT AUTO_INCREMENT PRIMARY KEY, 
emp_name VARCHAR(100) NOT NULL, 
The cloud provider 
automatically handles 
updates, security, and 
backups.  
Very easy to upgrade 
storage and speed 
instantly as the 
supermarket grows.  
position VARCHAR(50), 
phone VARCHAR(15) 
); 
CREATE TABLE items ( 
item_id INT AUTO_INCREMENT PRIMARY KEY, 
item_name VARCHAR(100) NOT NULL, 
category VARCHAR(50), 
unit_price DECIMAL(10, 2) NOT NULL, 
stock_qty INT NOT NULL, 
supplier_id INT 
); 
CREATE TABLE sales ( 
sale_id INT AUTO_INCREMENT PRIMARY KEY, 
item_id INT NOT NULL, 
quantity_sold INT NOT NULL, 
total_price DECIMAL(10, 2) NOT NULL, 
sale_date DATE NOT NULL 
);