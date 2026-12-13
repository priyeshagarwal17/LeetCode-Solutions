# Write your MySQL query statement below
-- Write a solution to find the percentage of the users registered in each contest rounded to two decimals.

-- Return the result table ordered by percentage in descending order. In case of a tie, order it by contest_id in ascending order.

-- The result format is in the following example.


with cte as (
select u.user_id,r.contest_id     from  Register r right join Users u on r.user_id=u.user_id 
)

select contest_id,
round(count(user_id)*100/(select (count(distinct user_id)) from cte),2)
as percentage
from cte
where contest_id is not null
group by contest_id
order by percentage desc,contest_id asc