select id,count(*) AS num
from (
    select requester_id as id
    from RequestAccepted
    UNION ALL 
    SELECT accepter_id   as id
    from  RequestAccepted
) AS friends
GROUP BY id
order by num desc 
limit 1