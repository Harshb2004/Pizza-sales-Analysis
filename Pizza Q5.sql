-- List the top 5 most ordered pizza types along with their quantities.

 SELECT 
    pizza_types.name as Name, sum(order_details.Quantity) as Total_Quantity
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON pizzas.pizza_id = order_details.Pizza_Id
    group by Name
    order by Total_Quantity desc
    limit 5;