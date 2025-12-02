			--QUESTION 1

SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;


			--QUESTION 2
SELECT
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM customer c
JOIN clinic_sales cs ON c.uid = cs.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

			
			--QUESTION 3
SELECT
    m.month_num,
    m.month_name,
    IFNULL(m.revenue, 0) AS revenue,
    IFNULL(e.expense, 0) AS expense,
    (IFNULL(m.revenue, 0) - IFNULL(e.expense, 0)) AS profit,
    CASE
        WHEN (IFNULL(m.revenue, 0) - IFNULL(e.expense, 0)) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM (
    SELECT
        MONTH(datetime) AS month_num,
        DATE_FORMAT(datetime, '%b') AS month_name,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime), DATE_FORMAT(datetime, '%b')
) m
LEFT JOIN (
    SELECT
        MONTH(datetime) AS month_num,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
) e
ON m.month_num = e.month_num;


			--QUESTION 4

WITH ClinicMonthProfit AS (
    SELECT
        cl.city,
        cl.cid,
        cl.clinic_name,
        SUM(cs.amount) AS revenue,
        (
            SELECT IFNULL(SUM(e.amount), 0)
            FROM expenses e
            WHERE e.cid = cl.cid
              AND YEAR(e.datetime) = 2021
              AND MONTH(e.datetime) = 9   
        ) AS expense
    FROM clinics cl
    LEFT JOIN clinic_sales cs
        ON cl.cid = cs.cid
       AND YEAR(cs.datetime) = 2021
       AND MONTH(cs.datetime) = 9       
    GROUP BY cl.city, cl.cid, cl.clinic_name
),
ClinicProfitRank AS (
    SELECT
        city,
        cid,
        clinic_name,
        revenue,
        expense,
        (IFNULL(revenue, 0) - IFNULL(expense, 0)) AS profit,
        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY (IFNULL(revenue, 0) - IFNULL(expense, 0)) DESC
        ) AS profit_rank
    FROM ClinicMonthProfit
)
SELECT
    city,
    cid,
    clinic_name,
    revenue,
    expense,
    profit
FROM ClinicProfitRank
WHERE profit_rank = 1;


			--QUESTION 5


WITH ClinicMonthProfit AS (
    SELECT
        cl.state,
        cl.cid,
        cl.clinic_name,
        SUM(cs.amount) AS revenue,
        (
            SELECT IFNULL(SUM(e.amount), 0)
            FROM expenses e
            WHERE e.cid = cl.cid
              AND YEAR(e.datetime) = 2021
              AND MONTH(e.datetime) = 9  
        ) AS expense
    FROM clinics cl
    LEFT JOIN clinic_sales cs
        ON cl.cid = cs.cid
       AND YEAR(cs.datetime) = 2021
       AND MONTH(cs.datetime) = 9     
    GROUP BY cl.state, cl.cid, cl.clinic_name
),
ClinicProfitRank AS (
    SELECT
        state,
        cid,
        clinic_name,
        revenue,
        expense,
        (IFNULL(revenue, 0) - IFNULL(expense, 0)) AS profit,
        DENSE_RANK() OVER (
            PARTITION BY state
            ORDER BY (IFNULL(revenue, 0) - IFNULL(expense, 0)) ASC
        ) AS profit_rank
    FROM ClinicMonthProfit
)
SELECT
    state,
    cid,
    clinic_name,
    revenue,
    expense,
    profit
FROM ClinicProfitRank
WHERE profit_rank = 2;
