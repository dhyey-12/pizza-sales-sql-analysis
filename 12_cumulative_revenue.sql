-- Q12. Analyze the cumulative revenue generated over time.

select order_date , 
round(sum(revenue) over (order by order_date),2) as Cumulative_revenue from
(select orders.order_date,
round(sum(order_details.quantity*pizzas.price),2) as Revenue 
from orders join order_details on
orders.order_id = order_details.order_id 
join pizzas on 
order_details.pizza_id = pizzas.pizza_id
group by orders.order_date) as Sales
;


-- OR

select order_date, Revenue,Nxt_value, 
ifnull(round((Revenue+Nxt_value),2),0) as Cumulative_Revenue from
(select order_date, Revenue, 
ifnull(lag(Revenue) over (order by order_date),0) as Nxt_value
from
(select orders.order_date,
round(sum(order_details.quantity*pizzas.price),2) as Revenue 
from orders join order_details on
orders.order_id = order_details.order_id 
join pizzas on 
order_details.pizza_id = pizzas.pizza_id
group by orders.order_date) as Sales) as Sales_2
;

