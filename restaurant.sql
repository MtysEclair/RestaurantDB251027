--Adatbázis létrehozása
DROP DATABASE IF EXISTS restaurant;
CREATE DATABASE IF NOT EXISTS restaurant;
USE restaurant;

--Kategóriák
CREATE TABLE categories (
    id INTEGER PRIMARY KEY NOT NULL AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL
);

INSERT INTO categories (name) VALUES
('Előétel'),
('Főétel - Tészta'),
('Főétel - Hús'),
('Desszert'),
('Forró ital'),
('Hideg ital'),
('Alkoholos ital'),
('Reggeli'),
('Saláta'),
('Leves');

-- Ételek
CREATE TABLE menuitems (
    id INTEGER PRIMARY KEY NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category_id INTEGER,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

INSERT INTO menuitems (name, category_id, price) VALUES
('Füstölt lazac carpaccio', 1, 4900.00),
('Bruschetta válogatás', 1, 2800.00),
('Carbonara spagetti', 2, 3800.00),
('Ricottás ravioli', 2, 4500.00),
('Gnocchi gorgonzolával', 2, 4100.00),
('Borjú bécsi burgonyával', 3, 5900.00),
('Rozmaringos bárányborda', 3, 7200.00),
('Grillezett csirkemell', 3, 3900.00),
('Tiramisu', 4, 1800.00),
('Brownie fagyival', 4, 2100.00),
('Espresso', 5, 650.00),
('Latte Macchiato', 5, 950.00),
('Limonádé (0.5L)', 6, 1200.00),
('Jegeskávé', 6, 1100.00),
('Ház bor (Deci)', 7, 750.00),
('Prémium sör (0.5L)', 7, 1300.00),
('Tojásrántotta sonkával', 8, 2500.00),
('Cézár saláta', 9, 3200.00),
('Paradicsom krémleves', 10, 1900.00),
('Marhahúsleves', 10, 2100.00);

-- Alkalmazottak
CREATE TABLE employees (
    id INTEGER PRIMARY KEY NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    hiredate DATE
);

INSERT INTO employees (name, hiredate) VALUES
('Kovács Anna', '2023-01-15'),
('Nagy Béla', '2023-04-20'),
('Tóth Csaba', '2024-06-01'),
('Farkas Dóra', '2023-11-10'),
('Varga Endre', '2024-02-28'),
('Szabó Gabi', '2023-07-07'),
('Kiss Lívia', '2024-05-18'),
('Molnár Péter', '2023-09-01'),
('Horváth Rita', '2024-03-25'),
('Balogh Zsolt', '2023-12-12');

-- Eladások
CREATE TABLE sales (
    id INTEGER PRIMARY KEY NOT NULL AUTO_INCREMENT,
    item_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    date DATE NOT NULL,
    time TIME,
    quantity INTEGER NOT NULL,
    total DECIMAL(10, 2),
    FOREIGN KEY (item_id) REFERENCES menuitems(id),
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

INSERT INTO sales (item_id, employee_id, date, time, quantity, total) VALUES
(1, 1, '2024-10-01', '12:05:00', 1, 4900.00),
(13, 1, '2024-10-01', '12:05:00', 2, 2400.00),
(6, 2, '2024-10-01', '13:15:00', 1, 5900.00),
(16, 2, '2024-10-01', '13:15:00', 3, 3900.00),
(18, 4, '2024-10-01', '14:40:00', 2, 6400.00),
(11, 4, '2024-10-01', '14:45:00', 5, 3250.00),
(4, 7, '2024-10-01', '19:00:00', 1, 4500.00),
(9, 7, '2024-10-01', '19:00:00', 1, 1800.00),
(14, 7, '2024-10-01', '19:05:00', 2, 2200.00),
(7, 8, '2024-10-01', '20:10:00', 1, 7200.00),
(17, 3, '2024-10-02', '09:00:00', 2, 5000.00),
(12, 3, '2024-10-02', '09:00:00', 2, 1900.00),
(2, 5, '2024-10-02', '12:30:00', 3, 8400.00),
(19, 5, '2024-10-02', '12:30:00', 3, 5700.00),
(3, 6, '2024-10-02', '13:50:00', 1, 3800.00),
(13, 6, '2024-10-02', '13:50:00', 1, 1200.00),
(15, 9, '2024-10-02', '18:15:00', 4, 3000.00),
(8, 9, '2024-10-02', '18:15:00', 2, 7800.00),
(10, 10, '2024-10-02', '19:40:00', 1, 2100.00),
(20, 10, '2024-10-02', '19:40:00', 1, 2100.00),
(1, 1, '2024-10-03', '12:10:00', 2, 9800.00),
(11, 1, '2024-10-03', '12:10:00', 3, 1950.00),
(5, 2, '2024-10-03', '13:00:00', 1, 4100.00),
(16, 2, '2024-10-03', '13:00:00', 2, 2600.00),
(18, 4, '2024-10-03', '14:05:00', 1, 3200.00),
(13, 4, '2024-10-03', '14:05:00', 1, 1200.00),
(3, 7, '2024-10-03', '18:45:00', 2, 7600.00),
(14, 7, '2024-10-03', '18:45:00', 3, 3300.00),
(6, 8, '2024-10-03', '20:00:00', 1, 5900.00),
(10, 8, '2024-10-03', '20:00:00', 1, 2100.00),
(17, 3, '2024-10-04', '09:30:00', 1, 2500.00),
(12, 3, '2024-10-04', '09:30:00', 1, 950.00),
(2, 5, '2024-10-04', '12:45:00', 1, 2800.00),
(19, 5, '2024-10-04', '12:45:00', 1, 1900.00),
(4, 6, '2024-10-04', '13:30:00', 2, 9000.00),
(13, 6, '2024-10-04', '13:30:00', 2, 2400.00),
(15, 9, '2024-10-04', '18:00:00', 2, 1500.00),
(7, 9, '2024-10-04', '18:00:00', 1, 7200.00),
(10, 10, '2024-10-04', '19:15:00', 2, 4200.00),
(20, 10, '2024-10-04', '19:15:00', 2, 4200.00),
(1, 1, '2024-10-05', '12:00:00', 1, 4900.00),
(11, 1, '2024-10-05', '12:00:00', 1, 650.00),
(5, 2, '2024-10-05', '12:50:00', 2, 8200.00),
(16, 2, '2024-10-05', '12:50:00', 1, 1300.00),
(18, 4, '2024-10-05', '13:45:00', 3, 9600.00),
(13, 4, '2024-10-05', '13:45:00', 4, 4800.00),
(3, 7, '2024-10-05', '18:30:00', 1, 3800.00),
(14, 7, '2024-10-05', '18:30:00', 2, 2200.00),
(6, 8, '2024-10-05', '19:45:00', 1, 5900.00),
(10, 8, '2024-10-05', '19:45:00', 1, 2100.00);
