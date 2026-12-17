# Write your MySQL query statement below
with cte as (
    select  machine_id , process_id , activity_type , timestamp ,
    lag(timestamp) over(partition by machine_id,process_id order by timestamp) as lagval
    from Activity
    
)
, cte2 as (select machine_id , process_id , activity_type , timestamp ,    timestamp-lagval as runtime
 from cte where activity_type = 'end')

 select machine_id,round(avg(runtime),3) as processing_time from cte2 group by machine_id
