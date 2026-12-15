# Consumer-Engagement-Platform-Performance-Analysis
Conducted a cross-content experiment on both Instagram and TikTok to analyze performance metrics and audience engagement using SQL, Excel, and Power BI.

Project Overview

Conducted an independent cross-platform content experiment on Instagram and TikTok to analyze content performance, audience engagement, and platform differences. The project involved collecting and analyzing performance metrics across 10 pieces of content (20 total posts across both platforms) with each post's metrics recorded after a seven-day measurement period. Engagement metrics were calculated at both the individual post and platform levels.

Tools & Technologies

* SQL (SQLite): Data cleaning, querying, joins, aggregations, GROUP BY, ORDER BY, and performance analysis.
* Excel: Data organization, calculation of post-level engagement, share, and save rate, and preliminary analysis.
* Power BI: Interactive dashboard development and data visualization.
* DBeaver: SQL database management and query execution.

[View Excel Workbook](./Consumer%20Engagement%20Data.xlsx) 

Methodology

1. Designed and published baking and latte content across Instagram and TikTok.
2. Used Excel to organize the data into four tables: Content, Performance, Posts, and Recipes.
3. Collected post-level performance metrics seven days after each post's publication and calculated share rate, save rate, and engagement rate using reach as the denominator.
4. Used SQL to analyze platform performance, engagement rates, and content characteristics through platform-level comparisons and content-level analysis.
5. Documented findings, potential implications, and identified existing limitations.
6. Developed an interactive Power BI dashboard to visualize key metrics and findings.

Key Findings

Platform Performance

* Instagram generated 14,465 total views, compared to 5,489 on TikTok.
* Instagram generated higher overall saves and stronger save/share performance.
* TikTok demonstrated a higher weighted engagement rate (9.31%) compared to Instagram (6.34%).

Content Performance

* Overhead-style videos achieved a higher average engagement rate (8.91%) than parallel-style videos (7.19%).
* Carrot cupcake content generated the highest views and engagement among the published content.

Key Takeaway

The analysis revealed key differences in content performance and audience engagement across both platforms. Instagram generated a greater overall view count, while TikTok had a stronger weighted engagement rate. These findings demonstrate the importance of evaluating platform performances relative to total reach rather than relying strictly on raw view counts and engagement totals.

Dashboard Preview

<img width="1114" height="635" alt="Power BI Dashboard" src="https://github.com/user-attachments/assets/5dcdc9e8-76d7-40c3-81db-fc71a39fe616" />

Data Model

<img width="1437" height="820" alt="Data Model" src="https://github.com/user-attachments/assets/7bf49f97-3d32-40a9-9493-deb345cb3e9e" />

SQL Analysis

The project includes 13 SQL queries exploring:

* Platform performance comparisons
* Weighted engagement rate calculations
* Content performance and rankings
* Visual style comparisons
* Aggregated performance metrics using joins, aggregations, ORDER BY, and GROUP BY statements

[View SQL Analysis](./consumer_engagement_analysis.sql) 

Project Scope

This independent project was developed to apply data analysis techniques to a self-designed content experiment, combining practical data collection, SQL querying, and dashboard development.
