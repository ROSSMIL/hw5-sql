/* HOMEWORK 5 */
USE northwind;

-- 1. Посчитайте основные статистики столбца unit_cost
SELECT 
    AVG(unit_cost) AS avg_cost, 
    SUM(unit_cost) AS total_sum, 
    MIN(unit_cost) AS min_cost, 
    MAX(unit_cost) AS max_cost 
FROM purchase_order_details;

-- 2. Посчитайте количество уникальных заказов purchase_order_id
SELECT COUNT(DISTINCT purchase_order_id) AS total_unique_orders 
FROM purchase_order_details;

-- 3. Посчитайте количество продуктов в каждом заказе (сортировка по убыванию)
SELECT purchase_order_id, COUNT(product_id) AS total_products 
FROM purchase_order_details 
GROUP BY purchase_order_id 
ORDER BY total_products DESC;

-- 4. Посчитайте заказы по дате доставки (только количество > 30)
SELECT date_received, COUNT(id) AS orders_count 
FROM purchase_order_details 
WHERE quantity > 30 
GROUP BY date_received;

-- 5. Посчитайте суммарную стоимость заказов в каждую из дат
SELECT date_received, SUM(quantity * unit_cost) AS total_daily_price 
FROM purchase_order_details 
GROUP BY date_received;

-- 6. Сгруппируйте по unit_cost (среднее и макс quantity для purchase_order_id <= 100)
SELECT unit_cost, 
       AVG(quantity) AS avg_qty, 
       MAX(quantity) AS max_qty 
FROM purchase_order_details 
WHERE purchase_order_id <= 100 
GROUP BY unit_cost;

-- 7. Фильтрация по inventory_id и создание категорий по стоимости
SELECT 
    CASE 
        WHEN unit_cost > 20 THEN 'Expensive' 
        ELSE 'others' 
    END AS category, 
    COUNT(product_id) AS count_products 
FROM purchase_order_details 
WHERE inventory_id IS NOT NULL 
GROUP BY category;