# Write your MySQL query statement below
with counting as (
    select  actor_id,
            director_id,
            count(*) as ct
    from ActorDirector
    group by actor_id,director_id
)
select  actor_id,
        director_id
from counting
where ct >=3