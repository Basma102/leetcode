# Write your MySQL query statement below
with counting as ( 
    select author_id as id,
           count(viewer_id) as ct
    from Views
    where (article_id,author_id) in (select article_id,viewer_id from Views ) 
    group by viewer_id,article_id
)
SELECT distinct(id) from counting 
where ct>=1
order by id asc
 
