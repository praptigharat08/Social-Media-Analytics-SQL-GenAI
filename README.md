# 📊 Social Media Analytics | SQL + GenAI

![MySQL](https://img.shields.io/badge/Database-MySQL-blue) ![JavaScript](https://img.shields.io/badge/JavaScript-Dashboard-yellow) ![Chart.js](https://img.shields.io/badge/Visualization-Chart.js-ff6384)

## 🌐 Live Interactive Dashboard

Explore the interactive Social Media Analytics Dashboard
to visualize user engagement, influencer performance,
hashtag trends and posting activity.

[🚀 View Live Dashboard](https://praptigharat08.github.io/Social-Media-Analytics-SQL-GenAI/)

**Portfolio by Prapti Rukesh Gharat**

## 📌 Project Overview

Social Media Analytics is a data analytics portfolio project that explores user behavior, content performance, audience engagement, influencer activity and hashtag trends using MySQL and an interactive web dashboard. The project addresses marketing questions for a social media startup through 10 business questions and 4 bonus SQL challenges. Generative AI supports query drafting, debugging and interpretation.

## 🎯 Project Objectives

- Identify active users, popular posts and influential accounts.
- Analyze country-wise engagement and posting patterns.
- Discover hashtag usage and engagement trends.
- Identify inactive users and passive followers.
- Translate analytical findings into actionable marketing recommendations.
- Present results through an interactive dashboard.

## 🛠️ Tools and Technologies

| Tool | Purpose |
| --- | --- |
| MySQL | Database creation, exploration and analysis |
| SQL | Joins, aggregations, subqueries and business queries |
| HTML5, CSS3 | Responsive dashboard layout |
| JavaScript | Data processing and interactive filters |
| Chart.js 4.4.1 | Data visualization |
| Generative AI | Query drafting, debugging and explanation |
| PowerPoint | Portfolio presentation and business insights |

## 🗃️ Dataset and Database Structure

Database name: `Social_Media`.

The supplied SQL dataset contains **7,000 records across 7 relational tables**, with 1,000 records in each table.

| Table | Records | Description |
| --- | ---: | --- |
| `users` | 1,000 | User profiles, join dates and countries |
| `posts` | 1,000 | User-generated content and timestamps |
| `comments` | 1,000 | Comments on posts |
| `likes` | 1,000 | User reactions to posts |
| `followers` | 1,000 | User-to-user following relationships |
| `hashtags` | 1,000 | Hashtag names and categories |
| `post_hashtags` | 1,000 | Mapping between posts and hashtags |

### Entity Relationship Diagram

```mermaid
erDiagram
    users ||--o{ posts : creates
    users ||--o{ likes : gives
    users ||--o{ comments : writes
    posts ||--o{ likes : receives
    posts ||--o{ comments : receives
    users ||--o{ followers : followed_account
    users ||--o{ followers : follower_account
    posts ||--o{ post_hashtags : contains
    hashtags ||--o{ post_hashtags : maps_to
```

Posts and hashtags have a many-to-many relationship through `post_hashtags`. The analysis assumes that `followers.user_id` identifies the followed account and `follower_user_id` identifies the follower.

## 🔍 Business Questions

| No. | Business question |
| --- | --- |
| 1 | Who are the top 10 most active users by posts and comments? |
| 2 | Which posts receive the most likes, and who created them? |
| 3 | Which five countries have the highest average likes per post, considering countries with at least three posts? |
| 4 | Which hashtags are used in more than 20 posts? |
| 5 | Who are the top influencers based on follower counts? |
| 6 | Which users follow others but never like or comment? |
| 7 | Which hashtags generate the highest engagement? |
| 8 | What are the busiest hours and days for posting? |
| 9 | Which users have no posts, likes or comments? |
| 10 | Which five countries have the most influencers with at least two followers? |

### Bonus Challenges

1. Calculate engagement per post: `(likes + comments) / posts`.
2. Identify mutual followers using a self-join.
3. Find the most-used hashtags among the top five influencers.
4. Create a country-wise engagement leaderboard.



## 💻 SQL Concepts Demonstrated

- `INNER JOIN`, `LEFT JOIN` and self-joins
- `COUNT`, `COUNT(DISTINCT ...)` and `ROUND`
- `GROUP BY`, `HAVING`, `ORDER BY` and `LIMIT`
- Subqueries, `EXISTS` and `NOT EXISTS`
- Date functions: `HOUR()` and `DAYNAME()`
- Arithmetic operations and engagement calculations
- Primary keys, foreign keys and relational modeling
- Duplicate prevention and data validation

### Example: Identify inactive users

```sql
SELECT u.user_id, u.username AS inactive_users
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
LEFT JOIN likes l ON u.user_id = l.user_id
LEFT JOIN comments c ON u.user_id = c.user_id
WHERE p.post_id IS NULL
  AND l.like_id IS NULL
  AND c.comment_id IS NULL;
```

## 📈 Key Findings

The portfolio presentation reports the following results for the dataset:

| Metric | Finding |
| --- | --- |
| Most active user | `whitney74` — 9 actions |
| Top influencer | `vthomas` — 6 followers |
| Average likes per post | 1.00 |
| Posts without likes | 364 (36.4%) |
| Users who never posted | 363 |
| Fully inactive users | 47 |
| Passive followers | 85 |
| Highest-engagement hashtag | `#population` — 13 interactions |
| Hashtags used in more than 20 posts | 0 |
| Busiest posting hour | 5 AM — 54 posts |
| Busiest posting day | Tuesday — 153 posts |

The dataset contains 1,000 likes and 1,000 comments across 1,000 posts, equivalent to 2 interactions per post overall. Country-level rankings should be interpreted carefully because of small sample sizes.

## 📊 Interactive Dashboard

[Open dashboard source](dashboard.html)

The HTML dashboard includes KPI cards for users, posts, likes, comments and follows, along with charts and tables covering the 10 business questions.

- User activity and most-liked posts
- Country-wise engagement and influencer distribution
- Hashtag popularity and engagement
- Hourly and weekday posting activity
- Inactive-user and passive-follower watchlists
- Year, hashtag category and country filters, plus a reset option

The dashboard uses embedded data and client-side JavaScript rather than a live MySQL connection. Internet access is needed to load Chart.js from its CDN. Hashtag category filters affect post-based metrics rather than all user-based metrics. The dashboard uses a minimum of two followers to define influencers for Q10, and displays the top 10 hashtags for Q4 instead of the original greater-than-20 threshold.

## 💡 Business Recommendations

| Observation | Recommended action |
| --- | --- |
| Low post engagement | Improve content discovery and recommendations. |
| Inactive users | Introduce onboarding and reactivation campaigns. |
| Passive followers | Encourage reactions and comments through prompts. |
| Limited hashtag adoption | Suggest relevant and popular hashtags. |
| Posting activity peaks | Test publishing schedules around observed activity peaks. |

## 🤖 GenAI-Assisted Workflow

1. Understand the database schema and relationships.
2. Draft SQL queries with GenAI assistance.
3. Execute and debug queries in MySQL.
4. Cross-check results and avoid duplicate counting.
5. Interpret findings and present them visually.

## 📁 Repository Structure

```text
Social-Media-Analytics-SQL-GenAI/
├── social_media_analytics_dataset.sql
├── case_study_socialmedia.sql
├── dashboard.html
├── Social_Media_Analytics_Portfolio.pptx
└── README.md
```

| File | Purpose |
| --- | --- |
| [Dataset SQL](social_media_analytics_dataset.sql) | Creates and populates the database |
| [Case Study SQL](case_study_socialmedia.sql) | Business questions and SQL queries |
| [Dashboard](dashboard.html) | Interactive visual analysis |
| [Presentation](Social_Media_Analytics_Portfolio.pptx) | Project summary and business insights |

## 🚀 How to Run the Project

### 1. Set up the database

- Install MySQL Server and a SQL client such as MySQL Workbench.
- Download or clone this repository using its GitHub Code menu.
- Open `social_media_analytics_dataset.sql` and execute it in a fresh MySQL database environment.
- Confirm the database and tables using:

```sql
USE Social_Media;
SHOW TABLES;
SELECT COUNT(*) FROM users;
```

### 2. Run the analysis

Open `case_study_socialmedia.sql` in your SQL client and execute the queries individually. Review the validation notes below before relying on the results.

### 3. View the dashboard

Download `dashboard.html` and open it in a modern web browser. Use the available filters to explore the dataset. No backend server is required.

### 4. View the presentation

Open `Social_Media_Analytics_Portfolio.pptx` in PowerPoint or a compatible presentation viewer.


## ✅ Data Validation and Quality Assurance

- Corrected SQL joins to ensure accurate user activity analysis.
- Calculated average likes per post using actual like counts and post counts.
- Defined influencers as users with at least two followers for country-wise influencer analysis.
- Restricted influencer hashtag analysis to the top five influencers.
- Used `COUNT(DISTINCT ...)` to prevent duplicate counting.
- Removed duplicate mutual follower pairs using a self-join.
- Added hourly and daily posting activity analysis.
- Included both trending hashtags and top 10 hashtag analysis.
- Tested the corrected SQL queries in MySQL Workbench.

### Analysis Limitations

- Country-wise average engagement analysis includes countries with at least three posts.
- Country-level rankings may be affected by small sample sizes.
- The dashboard uses embedded data rather than a live database connection.
- Dashboard and presentation findings require comparison with the corrected SQL results.
- The engagement metric represents interactions per post rather than a percentage.



## 🔮 Future Enhancements

- Connect the interactive dashboard to a live MySQL database through a backend API.
- Develop an advanced Power BI dashboard for social media analytics.
- Implement customer segmentation and user retention analysis.
- Apply SQL window functions and Common Table Expressions (CTEs) for advanced analytics.
- Expand the dashboard with additional time-series visualizations.
- Automate data processing and reporting workflows.

## 🏁 Conclusion

This project demonstrates relational database modeling, SQL-based business analysis, GenAI-assisted problem solving, interactive visualization and data storytelling. It highlights how social media data can support marketing and user engagement decisions.

## 👤 Portfolio Author

**Prapti Rukesh Gharat**

This repository presents my individual portfolio showcase of the Social Media Analytics SQL + GenAI project.

Dataset credit: Devdatta Supnekar (as credited in the supplied SQL dataset). Project background: originally collaborative.
