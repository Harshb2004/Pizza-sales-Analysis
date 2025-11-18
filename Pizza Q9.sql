-- Group the orders by date and calculate the average number of pizzas ordered per day.


SELECT 
    ROUND(AVG(Quantity), 0)
FROM
    (SELECT 
        orders.Date, SUM(order_details.Quantity) AS Quantity
    FROM
        order_details
    JOIN orders ON order_details.Order_ID = orders.order_ID
    GROUP BY Date) AS Quantity_Data;