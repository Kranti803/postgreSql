-- it means running one query inside another query. The inner query is executed first, and its result is used by the outer query. This allows you to perform more complex operations and filter data based on the results of another query. 

-- runs the inner query first and then uses its result in the outer query. This allows you to perform more complex operations and filter data based on the results of another query.

--which post is performig better than the average views

select title, views
from posts
where views > (select avg(views) from posts)
order by views desc;
