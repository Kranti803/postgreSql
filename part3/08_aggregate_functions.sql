


-- calculate one result from many rows 
-- COUNT() -> number of rows 
-- SUM() -> total value
-- AVG() -> average value
-- MIN() -> smallest value
-- MAX() -> largest/max value

-- admin dashboard, reports, analytics, admin panels

-- COUNT(*)-> means count all rows, including those with NULL values in any column  
-- COUNT(column_name) -> means count all rows where the specified column is not NULL.
SELECT 
  COUNT(*) AS total_posts,
  COUNT(*) FILTER (WHERE status = 'published') AS published_posts,
  SUM(views) AS total_views,
  AVG(views) AS average_views,
  MIN(views) AS lowest_views,
  MAX(views) AS highest_views
FROM posts;