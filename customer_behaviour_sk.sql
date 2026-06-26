select * from customer_shopping_behavior

SELECT gender, SUM(purchase_amount) AS revenue FROM customer_shopping_behavior
GROUP BY gender

SELECT customer_id,purchase_amount FROM customer_shopping_behavior
WHERE discount_applied = 'Yes' and purchase_amount >= (SELECT AVG(purchase_amount) from customer_shopping_behavior)

SELECT top 5 item_purchased, ROUND(AVG(review_rating),2) as "Average Product Rating" from customer_shopping_behavior
group by item_purchased
order by AVG(review_rating) desc

SELECT  shipping_type,
AVG(purchase_amount) from customer_shopping_behavior 
WHERE shipping_type in('Standard','Express')
GROUP BY shipping_type

SELECT subscription_status ,
SUM(purchase_amount) AS tot_revenue,
AVG(purchase_amount) AS avg_spent
from customer_shopping_behavior
group by subscription_status
order by tot_revenue,avg_spent desc

select top 5 item_purchased ,
100 * SUM(CASE WHEN discount_applied='YES' THEN 1 ELSE 0 END)/COUNT(*) as discount_rate
from  customer_shopping_behavior
group by  item_purchased
order by discount_rate desc

with customer_type as(
SELECT customer_id, previous_purchases,
CASE 
	WHEN previous_purchases=1 THEN 'New'
	WHEN previous_purchases BETWEEN 2 and 10 THEN 'Returning'
	ELSE 'Loyal'
	END AS customer_segment
from  customer_shopping_behavior
)
select customer_segment ,count(*) as 'Number of Customers' from customer_type
group by customer_segment

with item_counts as (
select category,
item_purchased,
COUNT(customer_id) as total_orders,
ROW_NUMBER() over(partition by category order by count(customer_id) DESC) as item_rank
from  customer_shopping_behavior
group by category,
item_purchased
)

select item_rank,category,item_purchased, total_orders
from item_counts
where item_rank <=3;


select subscription_status,
count(customer_id) as repeat_buyers from customer_shopping_behavior
WHERE previous_purchases > 5
group by subscription_status

select age_group,
SUM(purchase_amount) as tot_revenue
from customer_shopping_behavior
group by age_group
order by tot_revenue desc;