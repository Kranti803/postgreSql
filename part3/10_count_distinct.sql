-- count unique values

--how many uniques posts are conneted to each tag

select t.tag_name, count(distinct pt.post_id) as unique_posts_count
from tags as t
left join post_tags as pt   
  on t.id = pt.tag_id
group by t.id, t.tag_name;  
