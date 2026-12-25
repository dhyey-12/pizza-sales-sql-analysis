-- Q10. Determine the top 3 most ordered pizza types based on revenue 
SELECT 
     pizzas.pizza_type_id AS Pizza_Types,
    round(SUM(pizzas.price * order_details.quantity),2) AS Revenue
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.pizza_type_id
ORDER BY Revenue DESC
LIMIT 3;