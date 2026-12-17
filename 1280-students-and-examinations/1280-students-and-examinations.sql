with cte as (
select * from Students s cross join subjects )
,cte2 as  (


select s.student_id , s.student_name , s.subject_name,
case  
when e.subject_name is null then 0
else
row_number() over (partition by   s.student_id, s.subject_name  order by  e.subject_name ) 
end as rn 
from cte s
left join Examinations e on s.student_id = e.student_id  and s.subject_name=e.subject_name
) 

select s.student_id , s.student_name , s.subject_name, max(rn) as attended_exams  from cte2 s group by s.student_id , s.student_name , s.subject_name