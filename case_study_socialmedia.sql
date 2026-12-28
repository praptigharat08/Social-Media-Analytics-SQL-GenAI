USE Social_Media;

-- First explore the tables 
show tables;
-- explore users table
select * from users;
select count(*) from users;

-- explore posts table
select * from posts;
select count(*) from posts;

-- explore comments table
select * from comments;
select count(*) from comments;

-- explore likes table
select * from likes;
select count(*) from likes;

-- explore followers table
select * from followers;
select count(*) from followers;

-- explore hashtags table
select * from hashtags;
select count(*) from hashtags;

-- explore post_hashtags table
select * from post_hashtags;
select count(*) from post_hashtags;

-- 1.Find the most active users (by posts + comments).
SELECT
    u.user_id,
    u.username,
    COUNT(DISTINCT p.post_id) AS total_posts,
    COUNT(DISTINCT c.comment_id) AS total_comments,
    COUNT(DISTINCT p.post_id) +
    COUNT(DISTINCT c.comment_id) AS total_activity
FROM users u
LEFT JOIN posts p
    ON u.user_id = p.user_id
LEFT JOIN comments c
    ON u.user_id = c.user_id
GROUP BY u.user_id, u.username
ORDER BY total_activity DESC, u.user_id
LIMIT 10;

-- 2.Identify the most liked posts and their creators.

SELECT
    p.post_id,
    u.username,
    COUNT(DISTINCT l.like_id) AS total_likes
FROM users u
JOIN posts p
    ON u.user_id = p.user_id
LEFT JOIN likes l
    ON p.post_id = l.post_id
GROUP BY p.post_id, u.username
ORDER BY total_likes DESC, p.post_id
LIMIT 10;

-- 3.Find top 5 countries by average engagement (likes per post).
SELECT
    u.country,
    COUNT(DISTINCT p.post_id) AS total_posts,
    COUNT(l.like_id) AS total_likes,
    ROUND(
        COUNT(l.like_id) /
        COUNT(DISTINCT p.post_id), 2
    ) AS avg_likes_per_post
FROM users u
JOIN posts p
    ON u.user_id = p.user_id
LEFT JOIN likes l
    ON p.post_id = l.post_id
GROUP BY u.country
HAVING COUNT(DISTINCT p.post_id) >= 3
ORDER BY avg_likes_per_post DESC, u.country
LIMIT 5;

-- 4.Discover trending hashtags (used in >20 posts).
select * from hashtags;
select * from posts;

SELECT
    h.tag_name,
    COUNT(DISTINCT ph.post_id) AS post_count
FROM hashtags h
JOIN post_hashtags ph
    ON h.hashtag_id = ph.hashtag_id
GROUP BY h.hashtag_id, h.tag_name
HAVING COUNT(DISTINCT ph.post_id) > 20
ORDER BY post_count DESC, h.tag_name;

SELECT
    h.tag_name,
    COUNT(DISTINCT ph.post_id) AS post_count
FROM hashtags h
JOIN post_hashtags ph
    ON h.hashtag_id = ph.hashtag_id
GROUP BY h.hashtag_id, h.tag_name
ORDER BY post_count DESC, h.tag_name, h.hashtag_id
LIMIT 10;

-- 5.Identify top influencers (users with most followers).
SELECT
    u.username,
    COUNT(DISTINCT f.follower_user_id) AS follower_count
FROM users u
JOIN followers f
    ON u.user_id = f.user_id
GROUP BY u.user_id, u.username
ORDER BY follower_count DESC, u.username, u.user_id
LIMIT 10;

-- 6.Find users who follow others but never like or comment.
select u.user_id,u.username
from users u
where exists(
select * from followers f
where f.follower_user_id = u.user_id
)
and not exists(
select * from likes l
where l.user_id = u.user_id
)
and not exists(
select * from comments c
where c.user_id = u.user_id
);

-- 7.Find hashtags with the highest engagement (likes + comments).
select h.tag_name,
count(distinct l.like_id)+count(distinct c.comment_id) as total_engagement
from hashtags h 
join post_hashtags ph
on h.hashtag_id = ph.hashtag_id 
join posts p
on ph.post_id = p.post_id 
left join likes l
on p.post_id = l.post_id 
left join comments c 
on p.post_id = c.post_id
group by h.hashtag_id,h.tag_name
order by total_engagement desc;

-- 8.Find the busiest hours or days for posting activity.
-- Hour-wise posting activity
SELECT
    HOUR(created_at) AS posting_hour,
    COUNT(*) AS total_posts
FROM posts
GROUP BY HOUR(created_at)
ORDER BY total_posts DESC, posting_hour;

-- Day-wise posting activity
SELECT
    DAYNAME(created_at) AS posting_day,
    COUNT(*) AS total_posts
FROM posts
GROUP BY DAYNAME(created_at)
ORDER BY total_posts DESC, posting_day;

-- 9.Identify inactive users (no posts, likes, or comments).
select u.user_id,u.username inactive_users
from users u left join posts p
on u.user_id = p.user_id
left join likes l
on u.user_id = l.user_id
left join comments c
on u.user_id = c.user_id
where p.post_id is null 
and l.like_id is null
and c.comment_id is null;

-- 10.List top 5 countries with most influencers.
SELECT
    u.country,
    COUNT(*) AS total_influencers
FROM users u
JOIN (
    SELECT user_id
    FROM followers
    GROUP BY user_id
    HAVING COUNT(DISTINCT follower_user_id) >= 2
) AS influencers
ON u.user_id = influencers.user_id
GROUP BY u.country
ORDER BY total_influencers DESC, u.country
LIMIT 5;

-- BONUS Challenges
 
 -- 1.Calculate engagement rate = (likes + comments) / posts.
 select 
       (count( distinct l.like_id)+count( distinct c.comment_id))/
       count(distinct p.post_id) engagement_rate
 from posts p left join likes l
 on p.post_id = l.post_id
 left join comments c
 on p.post_id = c.post_id;
 
 -- 2.Identify mutual followers.
SELECT DISTINCT
    f1.user_id,
    f1.follower_user_id
FROM followers f1
JOIN followers f2
    ON f1.user_id = f2.follower_user_id
    AND f1.follower_user_id = f2.user_id
WHERE f1.user_id < f1.follower_user_id;
 
 -- 3.Find most used hashtags by top 5 influencers.
 SELECT
    h.tag_name,
    COUNT(DISTINCT p.post_id) AS used_count
FROM hashtags h
JOIN post_hashtags ph
    ON h.hashtag_id = ph.hashtag_id
JOIN posts p
    ON ph.post_id = p.post_id
JOIN (
    SELECT user_id
    FROM followers
    GROUP BY user_id
    ORDER BY COUNT(DISTINCT follower_user_id) DESC,
             user_id
    LIMIT 5
) AS top_influencers
    ON p.user_id = top_influencers.user_id
GROUP BY h.hashtag_id, h.tag_name
ORDER BY used_count DESC, h.tag_name
LIMIT 5;
 
 -- 4.Create a country-wise engagement leaderboard.
 SELECT
    u.country,
    COUNT(DISTINCT l.like_id) AS total_likes,
    COUNT(DISTINCT c.comment_id) AS total_comments,
    COUNT(DISTINCT l.like_id) +
    COUNT(DISTINCT c.comment_id) AS total_engagement
FROM users u
JOIN posts p
    ON u.user_id = p.user_id
LEFT JOIN likes l
    ON p.post_id = l.post_id
LEFT JOIN comments c
    ON p.post_id = c.post_id
GROUP BY u.country
ORDER BY total_engagement DESC, u.country;
 