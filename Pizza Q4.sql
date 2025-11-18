-- Identify the most common pizza size ordered.

SELECT 
    size, count(Quantity) as Total_Quantity
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.Pizza_Id
GROUP BY size
ORDER BY Total_Quantity DESC
limit 1; 