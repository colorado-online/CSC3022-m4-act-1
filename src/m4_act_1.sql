-- Filename: m4_act_1.sql
-- Author: Colorado Online
-- Student Name: [Enter your full name here]

CREATE DATABASE m4act1db;
USE m4act1db;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100)
);

INSERT INTO products (name, category) VALUES ('Milk', 'Dairy');
INSERT INTO products (name, category) VALUES ('Cheddar Cheese', 'Dairy');
INSERT INTO products (name, category) VALUES ('Apple', 'Produce');
INSERT INTO products (name, category) VALUES ('Chicken Breast', 'Meat');
INSERT INTO products (name, category) VALUES ('Yogurt', 'Dairy');
INSERT INTO products (name, category) VALUES ('Carrot', 'Produce');
INSERT INTO products (name, category) VALUES ('Ground Beef', 'Meat');
INSERT INTO products (name, category) VALUES ('Orange Juice', 'Beverage');
INSERT INTO products (name, category) VALUES ('Bread', 'Bakery');
INSERT INTO products (name, category) VALUES ('Butter', 'Dairy');

CREATE TABLE clients (
    email VARCHAR(255) NOT NULL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

INSERT INTO clients (email, name) VALUES ('alice.smith@example.com', 'Alice Smith');
INSERT INTO clients (email, name) VALUES ('bob.jones@example.com', 'Bob Jones');
INSERT INTO clients (email, name) VALUES ('carla.mendez@example.com', 'Carla Mendez');

CREATE TABLE order_details (
    order_number INT NOT NULL,
    seq INT NOT NULL,
    client_email VARCHAR(255) NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_number, seq),
    FOREIGN KEY (client_email) REFERENCES clients(email),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Order 1: Alice orders Milk, Butter, and Bread
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (1, 1, 'alice.smith@example.com', 1, 2); -- Milk
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (1, 2, 'alice.smith@example.com', 10, 1); -- Butter
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (1, 3, 'alice.smith@example.com', 9, 1); -- Bread

-- Order 2: Bob orders Chicken Breast
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (2, 1, 'bob.jones@example.com', 4, 3); -- Chicken Breast

-- Order 3: Carla orders Yogurt and Carrot
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (3, 1, 'carla.mendez@example.com', 5, 2); -- Yogurt
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (3, 2, 'carla.mendez@example.com', 6, 4); -- Carrot

-- Order 4: Alice orders Orange Juice
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (4, 1, 'alice.smith@example.com', 8, 1); -- Orange Juice

-- Order 5: Bob orders Apple, Cheddar Cheese, and Ground Beef
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (5, 1, 'bob.jones@example.com', 3, 2); -- Apple
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (5, 2, 'bob.jones@example.com', 2, 1); -- Cheddar Cheese
INSERT INTO order_details (order_number, seq, client_email, product_id, quantity) VALUES (5, 3, 'bob.jones@example.com', 7, 2); -- Ground Beef

CREATE USER 'm4act1'@'%' IDENTIFIED BY 'easy123';
GRANT SELECT ON m4act1db.* TO 'm4act1'@'%';


