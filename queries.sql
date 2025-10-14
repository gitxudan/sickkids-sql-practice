# Write a simple ad-hoc SQL query using the tables above to obtain the ouptut below:
with
r1 AS (
SELECT c.Client_ID,
	c.Client_Name
FROM client c
WHERE c.Client_ID < 1004),

r2 AS(
SELECT cr.Client_ID,
	'Y' AS "Board_Member"
FROM client_role cr
WHERE cr.Client_Role = 'Board Member'),

r3 AS(
SELECT cr.Client_ID,
	'Y' AS "Staff"
FROM client_role cr
WHERE cr.Client_Role = 'Staff'),
r4 AS(
SELECT r.Client_ID,
	SUM(r.Amount) aamount
FROM Revenue r
WHERE r.Fiscal_Year = '2015'
GROUP BY r.Client_ID),
r5 AS(
SELECT r.Client_ID,
	SUM(r.Amount) aamount
FROM Revenue r
WHERE r.Fiscal_Year = '2016'
GROUP BY r.Client_ID),
	
r6 AS(
SELECT r.Client_ID,
	SUM(r.Amount) aamount
FROM Revenue r
WHERE r.Fiscal_Year = '2017'
GROUP BY r.Client_ID),

r7 AS(
SELECT ms.Client_ID,
	ms.Segment_A_Date
FROM Marketing_Segment ms
WHERE ms.Segment_A_Date IS NOT NULL
UNION ALL
SELECT ms.Client_ID,
	ms.Segment_B_Date
FROM Marketing_Segment ms
WHERE ms.Segment_B_Date IS NOT NULL
UNION ALL
SELECT ms.Client_ID,
	ms.Segment_C_Date
FROM Marketing_Segment ms
WHERE ms.Segment_C_Date IS NOT NULL)


SELECT 
	r1.Client_ID,
	r1.Client_Name,
    CASE WHEN r2.Board_Member IS NULL THEN '' ELSE r2.Board_Member END "Board Member",
    CASE WHEN r3.Staff IS NOT NULL THEN r3.Staff ELSE '' END "Staff",
    CASE WHEN r4.aamount IS NOT NULL THEN r4.aamount ELSE '' END "Fiscal Year 2015",
	CASE WHEN r5.aamount IS NOT NULL THEN r5.aamount ELSE '' END "Fiscal Year 2016",
    CASE WHEN r6.aamount IS NOT NULL THEN r6.aamount ELSE '' END "Fiscal Year 2017",
    r7.Segment_A_Date AS "Marketing Segment Date"
FROM r1 
LEFT JOIN r2 ON r1.Client_ID = r2.Client_ID
LEFT JOIN r3 ON r1.Client_ID = r3.Client_ID
LEFT JOIN r4 ON r1.Client_ID = r4.Client_ID
LEFT JOIN r5 ON r1.Client_ID = r5.Client_ID
LEFT JOIN r6 ON r1.Client_ID = r6.Client_ID
LEFT JOIN r7 ON r1.Client_ID = r7.Client_ID