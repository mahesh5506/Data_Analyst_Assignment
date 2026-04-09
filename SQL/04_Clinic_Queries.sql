-- 1
SELECT sales_channel,
       SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- 2
SELECT uid,
       SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- 3
SELECT r.m,
       r.rev,
       e.exp,
       (r.rev - e.exp) AS profit,
       CASE 
           WHEN (r.rev - e.exp) > 0 THEN 'Profitable'
           ELSE 'Not Profitable'
       END AS status
FROM 
(
    SELECT MONTH(datetime) m, SUM(amount) rev
    FROM clinic_sales
    GROUP BY MONTH(datetime)
) r
JOIN 
(
    SELECT MONTH(datetime) m, SUM(amount) exp
    FROM expenses
    GROUP BY MONTH(datetime)
) e
ON r.m = e.m;

-- 4
SELECT *
FROM (
    SELECT 
        c.city,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit,
        RANK() OVER (PARTITION BY c.city ORDER BY SUM(cs.amount) - COALESCE(SUM(e.amount),0) DESC) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    GROUP BY c.city, cs.cid
) t
WHERE rnk = 1;

-- 5
SELECT *
FROM (
    SELECT 
        c.state,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit,
        RANK() OVER (PARTITION BY c.state ORDER BY SUM(cs.amount) - COALESCE(SUM(e.amount),0) ASC) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    GROUP BY c.state, cs.cid
) t
WHERE rnk = 2;