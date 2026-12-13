# Write your MySQL query statement below
with cte as 
(
    select player_id , device_id ,event_date,
    dense_rank() over(partition by player_id order by event_date ) as dr 
    from Activity order by player_id,dr
)
,cte2 as (
    select player_id , device_id ,event_date,dr,
    lead(event_date) over(partition by player_id order by event_date) as lead_event_date 
    from cte 
)

select round((select count(*) from cte2 where dr=1 and datediff(lead_event_date,event_date)=1)/
                (select count(distinct player_id) from cte2),2) as fraction