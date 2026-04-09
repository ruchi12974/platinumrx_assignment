-- 1. For every user in the system, get the user_id and last booked room_no 
SELECT
  u.user_id,
  b.room_no
FROM
  users u
  LEFT JOIN bookings b ON u.user_id = b.user_id
  AND b.booking_date = (
    SELECT
      MAX(booking_date)
    FROM
      bookings
    WHERE
      user_id = u.user_id
  );


-- 2. Get booking_id and total billing amount of every booking created in November, 2021
SELECT
  b.booking_id,
  COALESCE(SUM(bc.item_quantity * i.item_rate), 0) AS total_billing_amount
FROM
  bookings b
  LEFT JOIN booking_commercials bc ON b.booking_id = bc.booking_id
  LEFT JOIN items i ON bc.item_id = i.item_id
WHERE
  b.booking_date >= '2021-11-01' AND b.booking_date < '2021-12-01'
GROUP BY
  b.booking_id;


-- 3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT 
    bc.bill_id, 
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM 
    booking_commercials bc
JOIN 
    items i ON bc.item_id = i.item_id
WHERE 
    bc.bill_date >= '2021-10-01' AND bc.bill_date < '2021-11-01'
GROUP BY 
    bc.bill_id
HAVING 
    SUM(bc.item_quantity * i.item_rate) > 1000;


--4. Determine the most ordered and least ordered item of each month of year 2021 
WITH MonthlyItemTotals AS (
    SELECT 
        strftime('%m', bc.bill_date) AS order_month,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE bc.bill_date >= '2021-01-01' AND bc.bill_date <= '2021-12-31'
    GROUP BY order_month, i.item_name
),
RankedItems AS (
    SELECT 
        order_month,
        item_name,
        total_qty,
        RANK() OVER(PARTITION BY order_month ORDER BY total_qty DESC) as most_ordered_rank,
        RANK() OVER(PARTITION BY order_month ORDER BY total_qty ASC) as least_ordered_rank
    FROM MonthlyItemTotals
)
SELECT 
    order_month,
    item_name,
    total_qty,
    CASE 
        WHEN most_ordered_rank = 1 THEN 'Most Ordered'
        WHEN least_ordered_rank = 1 THEN 'Least Ordered'
    END AS status
FROM RankedItems
WHERE most_ordered_rank = 1 OR least_ordered_rank = 1
ORDER BY order_month, status DESC;



-- 5. Find the customers with the second highest bill value of each month of year 2021
WITH MonthlyCustomerTotals AS (
    SELECT 
        strftime('%m', bc.bill_date) AS order_month,
        u.user_id,
        u.name,
        SUM(bc.item_quantity * i.item_rate) AS total_bill_value
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u ON b.user_id = u.user_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE bc.bill_date >= '2021-01-01' AND bc.bill_date <= '2021-12-31'
    GROUP BY order_month, u.user_id, u.name
),
RankedCustomers AS (
    SELECT 
        order_month,
        name,
        total_bill_value,
        DENSE_RANK() OVER(PARTITION BY order_month ORDER BY total_bill_value DESC) as rnk
    FROM MonthlyCustomerTotals
)
SELECT 
    order_month,
    name,
    total_bill_value
FROM RankedCustomers
WHERE rnk = 2
ORDER BY order_month;