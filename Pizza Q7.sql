-- Determine the distribution of orders by hour of the day.

SELECT 
    HOUR(Time) as Time, COUNT(order_ID) as Total_orders
FROM
    orders
GROUP BY HOUR(Time);