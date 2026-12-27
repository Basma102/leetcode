# Write your MySQL query statement below
with calculating as (
    select person_name,
           weight,
           sum(weight) over(order by turn asc
                       range between unbounded preceding and
                       current row ) as total 
    from   Queue                  
           )
select  person_name
from calculating 
where total=(select max(total) from calculating where total<=1000)


