-- Mátyás Zsuzsa-Krisztina - SZOFT I. - 2025.10.27.

-- adatbázis átnevezése

-- DROP DATABASE IF EXISTS restaurant;
-- CREATE DATABASE IF NOT EXISTS restaurant;
-- USE restaurant;

    -- 1. feladat

SELECT COUNT(*) AS Ételek_száma
FROM menuitems;

-- Megfejtés: Ételek_száma - 20



    -- 2. feladat

SELECT name AS Legrágább_étel, price AS Ár
FROM menuitems
ORDER BY price DESC
LIMIT 1;

-- Megfejtés: 	Rozmaringos bárányborda 7200.00



    -- 3. feladat

SELECT m.name AS Étel, m.price AS Ár
FROM menuitems m
JOIN categories c ON m.category_id = c.id
WHERE c.name = 'Főétel - Hús';


-- Megfejtés: Borjú bécsi burgonyával 5900.00
           -- Rozmaringos bárányborda 7200.00
           -- Grillezett csirkemell 3900.00



    -- 4. feladat

SELECT date AS Dátum, SUM(quantity) AS Összes_eladott_étel
FROM sales
GROUP BY date
ORDER BY date;

-- Megfejtés: 
    -- 2024-10-01 - 19
    -- 2024-10-02 - 20
    -- 2024-10-03 - 17
    -- 2024-10-04 - 15
    -- 2024-10-05 - 17
   


    -- 5. feladat

SELECT e.name AS Alkalmazott_neve, SUM(s.total) AS Összes_bevétel
FROM sales s
JOIN employees e ON s.employee_id = e.id
GROUP BY e.name
ORDER BY Összes_bevétel DESC;

-- Megfejtés: Alkalmazott_neve Összes_bevétel Descending 1
    -- Farkas Dóra 28450.00
    -- Nagy Béla 26000.00
    -- Kiss Lívia 25400.00
    -- Kovács Anna 24600.00
    -- Molnár Péter 23200.00
    -- Horváth Rita 19500.00
    -- Varga Endre 18800.00
    -- Szabó Gabi 16400.00
    -- Balogh Zsolt 12600.00
    -- Tóth Csaba 10350.00



    -- 6. feladat

SELECT date AS Dátum, COUNT(DISTINCT employee_id) AS Alkalmazottak_száma
FROM sales
GROUP BY date
ORDER BY date;

-- Megfejtés: 
    -- 2024-10-01 - 5
    -- 2024-10-02 - 5
    -- 2024-10-03 - 5
    -- 2024-10-04 - 5
    -- 2024-10-05 - 5



    -- 7. feladat

SELECT name AS Étel, price AS Ár
FROM menuitems
WHERE price > 4000
ORDER BY price DESC;

-- Megfejtés:
    -- Rozmaringos bárányborda 7200.00
    -- Borjú bécsi burgonyával 5900.00
    -- Füstölt lazac carpaccio 4900.00
    -- Ricottás ravioli 4500.00
    -- Gnocchi gorgonzolával 4100.00



    -- 8. feladat

SELECT c.name AS Kategória, SUM(s.quantity) AS Eladott_mennyiség
FROM sales s
JOIN menuitems m ON s.item_id = m.id
JOIN categories c ON m.category_id = c.id
GROUP BY c.name
ORDER BY Eladott_mennyiség DESC;

-- Megfejtés: 
        -- Kategória Eladott_mennyiség Descending 1
    -- Hideg ital 17
    -- Alkoholos ital 12
    -- Forró ital 12
    -- Főétel - Tészta 10
    -- Előétel 8
    -- Főétel - Hús 7
    -- Leves 7
    -- Desszert 6
    -- Saláta 6
    -- Reggeli 3



    -- 9. feladat

SELECT m.name AS Étel, SUM(s.total) AS Bevétel
FROM sales s
JOIN menuitems m ON s.item_id = m.id
GROUP BY m.name
ORDER BY Bevétel DESC
LIMIT 1;

-- Megfejtés: Füstölt lazac carpaccio 19600.00



    -- 10. feladat

SELECT c.name AS Kategória, m.name AS Étel, m.price AS Ár
FROM menuitems m
JOIN categories c ON m.category_id = c.id
WHERE m.price > (SELECT AVG(price) FROM menuitems) 
ORDER BY Ár DESC;

-- Megfejtés: Kategória Étel Ár Descending 1
    -- Főétel - Hús Rozmaringos bárányborda 7200.00
    -- Főétel - Hús Borjú bécsi burgonyával 5900.00
    -- Előétel Füstölt lazac carpaccio 4900.00
    -- Főétel - Tészta Ricottás ravioli 4500.00
    -- Főétel - Tészta Gnocchi gorgonzolával 4100.00
    -- Főétel - Hús Grillezett csirkemell 3900.00
    -- Főétel - Tészta Carbonara spagetti 3800.00
    -- Saláta Cézár saláta 3200.00



        -- THE END