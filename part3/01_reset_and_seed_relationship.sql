create extension if not exists pgcrypto; 

drop table if exists post_tags;
drop table if exists posts;
drop table if exists tags;  
drop table if exists comments;
drop table if exists users;

create table users (
  id uuid primary key default gen_random_uuid(),
  username text not null unique,
  email text not null unique,
  password text not null,
  created_at timestamp with time zone default now()
);

create table posts(
    id uuid primary key default gen_random_uuid(),
    user_id uuid references users(id) on delete cascade,
    title text not null,
    content text not null,
    status text not null default 'draft' check (status in ('draft', 'published')),
    views integer not null default 0 check (views >= 0),   
    created_at timestamp with time zone default now()
);

create table comments(
    id uuid primary key default gen_random_uuid(),
    post_id uuid references posts(id) on delete cascade,
    user_id uuid references users(id) on delete cascade,
    content text not null,
    created_at timestamp with time zone default now()
);

create table tags(
    id uuid primary key default gen_random_uuid(),
    name text not null unique
);

-- composite primary key for many-to-many relationship between posts and tags
create table post_tags(
    post_id uuid references posts(id) on delete cascade,
    tag_id uuid references tags(id) on delete cascade,
    primary key (post_id, tag_id)
);


--queries to insert sample data into the tables
insert into users (username, email, password) values
('john_doe', 'john.doe@example.com', 'password123'),
('jane_smith', 'jane.smith@example.com', 'password456');

insert into tags (name) values
('technology'),
('programming'),
('database');

--the below queries are also the example of subqueries, where we are using subqueries to get the user_id and tag_id based on the username and tag name respectively. This is useful when we want to insert data into a table that has foreign key constraints.   
insert into posts (user_id, title, content) values
((select id from users where username = 'john_doe'), 'Introduction to PostgreSQL', 'PostgreSQL is a powerful open-source relational database system.'),
((select id from users where username = 'jane_smith'), 'Advanced SQL Techniques', 'Learn advanced SQL techniques for better database performance.');

insert into post_tags (post_id, tag_id) values
((select id from posts where title = 'Introduction to PostgreSQL'), (select id from tags where name = 'technology')),
((select id from posts where title = 'Introduction to PostgreSQL'), (select id from tags where name = 'database')),
((select id from posts where title = 'Advanced SQL Techniques'), (select id from tags where name = 'programming')),
((select id from posts where title = 'Advanced SQL Techniques'), (select id from tags where name = 'database'));