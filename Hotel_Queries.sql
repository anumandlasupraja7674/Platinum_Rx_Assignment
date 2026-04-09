-- Q1: Last booked room
SELECT room_id, date 
FROM bookings 
ORDER BY date DESC 
LIMIT 1;

-- Q2: Billing in Nov 2021
SELECT b.date, SUM(bc.quantity * i.rate) as total_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(b.date) = 11 AND YEAR(b.date) = 2021
GROUP BY b.date;

-- Q3: Bills > 1000
SELECT b.date, SUM(bc.quantity * i.rate) as total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
GROUP BY b.date
HAVING total_bill > 1000;

-- Q4: Most/Least ordered items per month
WITH monthly_items AS (
    SELECT 
        YEAR(b.date) as year,
        MONTH(b.date) as month,
        i.name,
        SUM(bc.quantity) as total_quantity,
        ROW_NUMBER() OVER (PARTITION BY YEAR(b.date), MONTH(b.date) ORDER BY SUM(bc.quantity) DESC) as most_ordered_rank,
        ROW_NUMBER() OVER (PARTITION BY YEAR(b.date), MONTH(b.date) ORDER BY SUM(bc.quantity) ASC) as least_ordered_rank
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY YEAR(b.date), MONTH(b.date), i.name
)
SELECT year, month, name, total_quantity,
       CASE WHEN most_ordered_rank = 1 THEN 'Most Ordered' END as most_ordered,
       CASE WHEN least_ordered_rank = 1 THEN 'Least Ordered' END as least_ordered
FROM monthly_items
WHERE most_ordered_rank = 1 OR least_ordered_rank = 1;

-- Q5: 2nd Highest Bill
WITH ranked_bills AS (
    SELECT b.date, SUM(bc.quantity * i.rate) as total_bill,
           ROW_NUMBER() OVER (ORDER BY SUM(bc.quantity * i.rate) DESC) as bill_rank
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY b.date
)
SELECT date, total_bill
FROM ranked_bills
WHERE bill_rank = 2;