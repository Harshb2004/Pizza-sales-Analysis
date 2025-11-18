-- Calculate the total revenue generated from pizza sales.
SELECT 
    ROUND(SUM(order_details.Quantity * Pizzas.price),
            2) as Total_Sales
FROM
    order_details
        JOIN
    pizzas ON order_details.Pizza_Id = pizzas.pizza_id;


