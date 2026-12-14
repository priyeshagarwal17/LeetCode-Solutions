# Write your MySQL query statement below

-- Write a solution to calculate the number of unique subjects each teacher teaches in the university.

with cte as (

    select teacher_id,
    dense_rank() over(partition by teacher_id order by subject_id) as dr
    from Teacher
)

select teacher_id, max(dr) AS cnt from cte group by teacher_id