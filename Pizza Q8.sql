-- Join relevant tables to find the category-wise distribution of pizzas.

SELECT 
    category as Category, COUNT(name) as Pizza_Name
FROM
    Pizza_types
GROUP BY category;