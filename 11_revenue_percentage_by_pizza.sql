-- Q11. Calculate the percentage contributed of each pizza types of total revenue

SELECT 
    pizzas.pizza_type_id AS Pizza_Types,
    ROUND(SUM(pizzas.price * order_details.quantity),
            2) AS Revenue,
    CONCAT(ROUND(SUM(pizzas.price * order_details.quantity) / (SELECT 
                            ROUND(SUM(order_details.quantity * pizzas.price),
                                        2) AS Total_Revenue
                        FROM
                            order_details
                                JOIN
                            pizzas ON pizzas.pizza_id = order_details.pizza_id) * 100,
                    2),
            '%') AS Revenue_in_Percent
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.pizza_type_id
ORDER BY Revenue DESC
;

