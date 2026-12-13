# Write your MySQL query statement below
with cte as (

    select *,
    case when order_date=customer_pref_delivery_date then 1 else 0 end as immidiate,
    dense_rank() over(partition by customer_id order by order_date asc) as order_dr
    from Delivery 
)

select round(sum(immidiate)/count(immidiate)*100,2)  as immediate_percentage from cte where order_dr =1