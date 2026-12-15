-------------------------------------
-- DATA CLEANING 
-------------------------------------

-- Remove trailing spaces from recipe categories

SELECT category,
'[' || category || ']' AS category_check,
LENGTH(category) AS category_length
FROM recipes
GROUP BY category;


UPDATE Recipes 
SET category = TRIM(category)
WHERE category <> TRIM(category);

---------------------------------------
-- QUESTIONS
---------------------------------------

--Question 1: Which platform generated the highest save rate relative to total reach?

SELECT po.platform,
SUM(p.Saves) AS Total_saves,
SUM(p.Reach) AS Total_reach,
ROUND(100.0 * SUM(p.saves) / SUM(p.reach), 2) AS Save_rate_percent
From Performance p 
JOIN Posts po 
	ON p.post_id = po."Post_ID " 
GROUP BY po.platform; 


-- Question 2: Which platform generated the highest share rate relative to total reach?

SELECT po.platform,
SUM(p.Shares) AS Total_shares,
SUM(p.Reach) AS Total_reach,
ROUND(100.0 * SUM(p.shares) / SUM(p.reach), 2) AS Share_rate_percent
FROM Performance p
JOIN Posts po
	ON p.post_id = po."Post_ID " 
GROUP BY po.platform; 



-- Question 3: Which platform generated the highest engagement rate relative to total reach?

SELECT po.platform,
SUM(p.likes) + SUM(p.comments) + SUM(p.shares) + SUM(p.saves) AS Total_engagement,
SUM(p.reach) AS Total_reach,
ROUND(100.0 * (SUM(p.likes) + SUM(p.comments) + SUM(p.shares) + SUM(p.saves)) / SUM(p.reach), 2) AS Engagement_rate_percent
FROM Performance p
JOIN Posts po 
	ON p.post_id = po."Post_ID "  
GROUP BY po.platform; 



-- Question 4: Which platform generated the most views?

SELECT po.platform,
SUM(p.views) AS Total_views
FROM Performance p
JOIN Posts po
	ON p.post_id = po."Post_ID " 
GROUP BY po.platform;


-- Question 5: How many followers were gained directly from posts across both platforms?

SELECT po.platform,
SUM(p.followers_gained) AS Total_follows_gained_via_post
FROM Performance p
JOIN Posts po
	ON p.post_id = po."Post_ID " 
GROUP BY po.platform;


-- Question 6: What is the average number of views and likes per post across each platform?

SELECT po.platform,
AVG(p.views) AS Avg_views,
AVG(p.likes) AS Avg_likes
FROM Performance p
JOIN Posts po 
	ON p.post_id = po."Post_ID " 
GROUP BY po.platform;

-- Question 7: Which platform had the higher average like-to-view rate?

SELECT po.platform,
ROUND(100.0 * AVG(p.likes) / AVG(p.views), 2) AS Avg_like_to_view_rate_percent
FROM Performance p
JOIN Posts po
	ON p.post_id = po."Post_ID " 
GROUP BY po.platform;

-- Question 8: Which recipe generated the most and fewest views across both platforms?

SELECT r.recipe_name,
SUM(p.views) AS Total_views
FROM Recipes r
JOIN Posts po 
	ON r.Recipe_ID = po.Recipe_ID 
JOIN Performance p
	ON p.Post_ID = po."Post_ID " 
GROUP BY r.recipe_name 
ORDER BY Total_views DESC;

-- Question 8a: Which recipe generated the most and fewest views on each platform?

SELECT r.recipe_name,
SUM(p.views) AS Total_views,
po.platform
FROM Recipes r
JOIN Posts po
	ON r.Recipe_ID = po.Recipe_ID 
JOIN Performance p
	ON p.Post_ID = po."Post_ID " 
GROUP BY po.platform, recipe_name
ORDER BY po.platform, Total_views DESC;

-- Question 9: Which recipe category generated the highest average engagement rate?

SELECT r.category,
AVG(p.engagement_rate) AS Avg_engagement_rate
FROM Recipes r
JOIN Posts po 
	ON r.Recipe_ID = po.Recipe_ID 
JOIN Performance p
	ON p.Post_ID = po."Post_ID " 
GROUP BY r.category 
ORDER BY Avg_engagement_rate DESC;

-- Question 9a: Which individual recipes generated the highest and lowest average engagement rates?

SELECT r.recipe_name,
AVG(p.engagement_rate) AS Avg_engagement_rate
FROM Recipes r
JOIN Posts po
	ON r.Recipe_ID = po.Recipe_ID 
JOIN Performance p 
	ON p.Post_ID = po."Post_ID " 
GROUP BY r.Recipe_Name 
ORDER BY Avg_engagement_rate DESC;

-- Question 10: Which recipe category generated the highest average save rate?

SELECT r.category,
AVG(p.save_rate) AS Avg_save_rate
FROM Recipes r
JOIN Posts po 
	ON r.Recipe_ID = po.Recipe_ID 
JOIN Performance p
	ON p.Post_ID = po."Post_ID " 
GROUP BY r.category 
ORDER BY Avg_save_rate DESC;

-- Question 11: Which visual style generated the highest average engagement rate?

SELECT c.visual_style, 
AVG(engagement_rate) AS Avg_engagement_rate
FROM Content c
JOIN Posts po
	ON c.Content_ID = po.Content_id 
JOIN Performance p 
	ON p.Post_ID = po."Post_ID " 
GROUP BY c.Visual_Style 
ORDER BY Avg_engagement_rate DESC;





