-- index helps postgres to find rows faster

-- select -> speed it up this particular process

select id, title, status 
from posts
where status = 'published';

--creating index on status column of posts table
create index if not exists idx_posts_status on posts(status);
-- post(status)-> post is table and status is column name, so we are creating index on status column of posts table


select title, status, views
from posts
where status = 'published'  
order by views desc;

-- composite index on status and views columns of posts table
create index if not exists idx_posts_status_views on posts(status, views);


--/user/:id/posts -> get all posts of a particular user, so we can create index on user_id(foreign key) column of posts table
select title, status, views 
from posts
where user_id = (
    select id from users where username = 'john_doe'
);

create index if not exists idx_posts_user_id on posts(user_id);