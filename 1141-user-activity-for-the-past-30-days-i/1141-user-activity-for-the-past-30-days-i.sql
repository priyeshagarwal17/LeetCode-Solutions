# Write your MySQL query statement below
-- Write a solution to find the daily active user count for a period of 30 days ending 2019-07-27 inclusively. A user was active on someday if they made at least one activity on that day.

with cte as (


    select  activity_date,
    dense_rank() over(partition by activity_date order by user_id) as active_users
    from Activity
    where activity_type in ('open_session', 'end_session', 'scroll_down', 'send_message')
    and datediff('2019-07-27',activity_date)<30
    and activity_date<='2019-07-27'
    )
    select activity_date as 'day',max(active_users)  as 'active_users' from cte group by activity_date
    -- select activity_date,max(active_users) from cte  group by activity_Date