-- Calculate the percentage contribution of each pizza type to total revenue.

select pizza_types.name,
(sum(order_details.Quantity*pizzas.price) *100/sum(sum(order_details.Quantity*pizzas.price)) over()) as percentage_contribution 
from pizza_types join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details on order_details.Pizza_Id=pizzas.pizza_id
group by pizza_types.name;
