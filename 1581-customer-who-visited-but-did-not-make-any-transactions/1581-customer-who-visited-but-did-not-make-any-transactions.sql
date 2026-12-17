# Write your MySQL query statement below
with cte as (select v.customer_id,v.visit_id,t.visit_id as TVID
from  Visits v left join Transactions t on v.visit_id=t.visit_id)
,cte2 as (select customer_id,
row_number() over(partition by customer_id order by TVID desc)as rn
from cte
where TVID is null
)
select customer_id,max(rn) as count_no_trans from cte2 group by customer_id

