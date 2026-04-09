-- 1. Find the revenue we got from each sales channel in a given year
SELECT 
    sales_channel, 
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2024'
GROUP BY sales_channel;

--2. Find top 10 the most valuable customers for a given year 
SELECT 
    c.uid, 
    c.name, 
    SUM(s.amount) AS total_spent
FROM customers c
JOIN clinic_sales s ON c.uid = s.uid
WHERE strftime('%Y', s.datetime) = '2024'
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

--3. Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year
WITH MonthlyRevenue AS (
    SELECT 
        strftime('%m', datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2024'
    GROUP BY 1
),
MonthlyExpenses AS (
    SELECT 
        strftime('%m', datetime) AS month,
        SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2024'
    GROUP BY 1
)
SELECT 
    r.month,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expense, 0) AS expense,
    (COALESCE(r.revenue, 0) - COALESCE(e.expense, 0)) AS profit,
    CASE 
        WHEN (COALESCE(r.revenue, 0) - COALESCE(e.expense, 0)) > 0 THEN 'Profitable'
        ELSE 'Not-Profitable'
    END AS status
FROM MonthlyRevenue r
LEFT JOIN MonthlyExpenses e ON r.month = e.month
ORDER BY r.month;


--4. For each city find the most profitable clinic for a given month
WITH ClinicProfit AS (
    SELECT 
        c.city,
        c.clinic_name,
        (COALESCE((SELECT SUM(amount) FROM clinic_sales WHERE cid = c.cid AND strftime('%m', datetime) = '01'), 0) - 
         COALESCE((SELECT SUM(amount) FROM expenses WHERE cid = c.cid AND strftime('%m', datetime) = '01'), 0)) AS profit
    FROM clinics c
),
RankedClinics AS (
    SELECT *,
           RANK() OVER(PARTITION BY city ORDER BY profit DESC) as rnk
    FROM ClinicProfit
)
SELECT city, clinic_name, profit
FROM RankedClinics
WHERE rnk = 1;


--5. For each state find the second least profitable clinic for a given month
WITH StateClinicProfit AS (
    SELECT 
        c.state,
        c.clinic_name,
        (COALESCE((SELECT SUM(amount) FROM clinic_sales WHERE cid = c.cid AND strftime('%m', datetime) = '01'), 0) - 
         COALESCE((SELECT SUM(amount) FROM expenses WHERE cid = c.cid AND strftime('%m', datetime) = '01'), 0)) AS profit
    FROM clinics c
),
RankedByState AS (
    SELECT *,
           DENSE_RANK() OVER(PARTITION BY state ORDER BY profit ASC) as rnk
    FROM StateClinicProfit
)
SELECT state, clinic_name, profit
FROM RankedByState
WHERE rnk = 2;