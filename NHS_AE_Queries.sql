-- Query 1: Monthly performance summary
SELECT 
    Month_Name,
    SUM(Total_Attendances) AS Total_Attendances,
    SUM(Within_4hrs) AS Seen_Within_4hrs,
    SUM(Over_4hrs) AS Waited_Over_4hrs,
    ROUND(SUM(Within_4hrs) * 100.0 / SUM(Total_Attendances), 1) AS Performance_Pct
FROM nhs_ae_data
GROUP BY Month_Name
ORDER BY Month_Name;

--Query 2 — Trust Performance Ranking (Worst 20)
SELECT 
    "Org name",
    SUM(Total_Attendances) AS Total_Attendances,
    ROUND(SUM(Within_4hrs) * 100.0 / SUM(Total_Attendances), 1) AS Performance_Pct,
    RANK() OVER (ORDER BY SUM(Within_4hrs) * 100.0 / SUM(Total_Attendances)) AS Performance_Rank
FROM nhs_ae_data
WHERE Total_Attendances > 0
GROUP BY "Org name"
ORDER BY Performance_Pct ASC
LIMIT 20;

--Query 3 — 12-Hour Trolley Waits Trend
WITH ordered_data AS (
    SELECT 
        Month_Name,
        SUM(Over_12hrs_Trolley) AS Total_12hr_Waits,
        CASE Month_Name
            WHEN 'APRIL-2024' THEN 1
            WHEN 'MAY-2024' THEN 2
            WHEN 'JUNE-2024' THEN 3
            WHEN 'SEPTEMBER-2024' THEN 4
            WHEN 'JANUARY-2025' THEN 5
        END AS Month_Order
    FROM nhs_ae_data
    GROUP BY Month_Name
)
SELECT 
    Month_Name,
    Total_12hr_Waits,
    LAG(Total_12hr_Waits) OVER (ORDER BY Month_Order) AS Prev_Month,
    Total_12hr_Waits - LAG(Total_12hr_Waits) OVER (ORDER BY Month_Order) AS MoM_Change
FROM ordered_data
ORDER BY Month_Order;

--Query 4 — Emergency Admissions Rate
SELECT 
    Month_Name,
    SUM(Total_Attendances) AS Attendances,
    SUM(Emergency_Admissions) AS Admissions,
    ROUND(SUM(Emergency_Admissions) * 100.0 / SUM(Total_Attendances), 1) AS Admission_Rate_Pct
FROM nhs_ae_data
GROUP BY Month_Name
ORDER BY Month_Name;

--Query 5 — Type 1 vs Type 2 vs Other Breakdown
SELECT 
    Month_Name,
    SUM("A&E attendances Type 1") + SUM("A&E attendances Booked Appointments Type 1") AS Type1_Total,
    SUM("A&E attendances Type 2") + SUM("A&E attendances Booked Appointments Type 2") AS Type2_Total,
    SUM("A&E attendances Other A&E Department") + SUM("A&E attendances Booked Appointments Other Department") AS Other_Total,
    SUM(Total_Attendances) AS Grand_Total,
    ROUND((SUM("A&E attendances Type 1") + SUM("A&E attendances Booked Appointments Type 1")) * 100.0 / SUM(Total_Attendances), 1) AS Type1_Pct
FROM nhs_ae_data
GROUP BY Month_Name
ORDER BY Month_Name;