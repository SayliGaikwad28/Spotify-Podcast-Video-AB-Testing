
-- 1. Experiment group overview
SELECT
    Variant,
    COUNT(*) AS Total_Users,
    ROUND(AVG(Total_Podcast_Minutes), 2) AS Avg_Podcast_Minutes,
    ROUND(AVG(Total_Music_Minutes), 2) AS Avg_Music_Minutes,
    ROUND(AVG(Active_Days), 2) AS Avg_Active_Days,
    ROUND(AVG(Total_App_Crashes), 3) AS Avg_App_Crashes
FROM user_level
GROUP BY Variant;


-- 2. Podcast conversion rate
SELECT
    Variant,
    COUNT(*) AS Total_Users,
    SUM(CASE WHEN Total_Podcast_Minutes > 0 THEN 1 ELSE 0 END)
        AS Podcast_Converters,
    ROUND(
        100.0 * SUM(CASE WHEN Total_Podcast_Minutes > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS Conversion_Rate_Percent
FROM user_level
GROUP BY Variant;


-- 3. Discovery feed clicks
SELECT
    Variant,
    ROUND(AVG(Total_Discovery_Clicks), 2) AS Avg_Discovery_Clicks,
    ROUND(SUM(Total_Discovery_Clicks), 0) AS Total_Discovery_Clicks
FROM user_level
GROUP BY Variant;


-- 4. Crash incidence
SELECT
    Variant,
    COUNT(*) AS Total_Users,
    SUM(CASE WHEN Total_App_Crashes > 0 THEN 1 ELSE 0 END)
        AS Users_With_Crashes,
    ROUND(
        100.0 * SUM(CASE WHEN Total_App_Crashes > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS Crash_Incidence_Percent
FROM user_level
GROUP BY Variant;


-- 5. Region-level podcast engagement
SELECT
    Region,
    Variant,
    COUNT(*) AS Total_Users,
    ROUND(AVG(Total_Podcast_Minutes), 2) AS Avg_Podcast_Minutes
FROM user_level
GROUP BY Region, Variant
ORDER BY Region, Variant;


-- 6. Daily engagement trends from activity
SELECT
    Date,
    u.Variant,
    ROUND(AVG(a.Podcast_Minutes_Listened), 2) AS Avg_Daily_Podcast_Minutes,
    ROUND(AVG(a.Music_Minutes_Listened), 2) AS Avg_Daily_Music_Minutes,
    ROUND(AVG(a.Discovery_Feed_Clicks), 2) AS Avg_Discovery_Clicks
FROM activity a
JOIN users u ON a.User_ID = u.User_ID
GROUP BY Date, u.Variant
ORDER BY Date, u.Variant;
