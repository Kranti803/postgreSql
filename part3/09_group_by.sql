-- group by -> groups rows that have the same values in specified columns into summary rows
-- where ->filters the rows before they are grouped 
-- having -> filters the groups after they are formed(after grouping)

-- find the author who have written at least 2 posts

SELECT 
  u.username AS author_name,
  COUNT(p.id) AS total_posts,
  SUM(p.views) AS total_views
FROM users AS u
Left JOIN posts AS p
  ON u.id = p.user_id
GROUP BY u.id, u.username
HAVING COUNT(p.id) >= 2;

-- so basically, the  GROUP BY  -> make groups
-- aggregate functions -> calculate something for earch group 
-- having -> filter the groups after the calculations