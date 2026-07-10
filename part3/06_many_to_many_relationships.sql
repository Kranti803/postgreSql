

-- one post can have multiple tags
-- one tag can be associated with multiple posts

-- posts.id === post_tags.post_id
-- tags.id === post_tags.tag_id


-- show me every post with it's tag

SELECT 
   posts.title AS post_title,
   tags.name AS tag_name
FROM posts
INNER JOIN post_tags
  ON posts.id = post_tags.post_id
INNER JOIN tags
  ON post_tags.tag_id = tags.id
ORDER BY posts.title, tags.name;
   
   --REMBER, WHEN WE USE THE LEFT JOIN, THE ROWS FROM THE LEFT TABLE (posts) WILL BE RETURNED EVEN IF THERE IS NO MATCH IN THE RIGHT TABLE (post_tags or tags). THIS IS USEFUL WHEN WE WANT TO SEE ALL POSTS, INCLUDING THOSE WITHOUT ANY TAGS. 
   -- WE CAN SAY LEFT TABLE AS A 'VIP' AND RIGHT TABLE AS A 'GUEST'. THE VIP WILL ALWAYS BE INVITED TO THE PARTY, BUT THE GUEST MAY OR MAY NOT BE INVITED.