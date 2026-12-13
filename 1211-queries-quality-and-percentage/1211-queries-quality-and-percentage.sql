# Write your MySQL query statement below
-- Write a solution to find each query_name, the quality and poor_query_percentage.

-- Both quality and poor_query_percentage should be rounded to 2 decimal places.

-- When rounding to two decimal places, values exactly halfway between two possible results are rounded away from zero. For example, 0.125 is rounded to 0.13


select query_name,



round(avg(rating/position),2) as quality,
round(avg(rating < 3) * 100, 2) as poor_query_percentage
from Queries 
group by query_name