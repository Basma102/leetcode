# Write your MySQL query statement below
with counting as
(
    select num,
           count(num) as total
    from MyNumbers
    group by num       
)
select max(num) as num
from counting
where total=1


