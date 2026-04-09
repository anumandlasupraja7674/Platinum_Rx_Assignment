-- Q1: Revenue by Channel
SELECT sales_channel, SUM(amount) as total_revenue
FROM clinic_sales
GROUP BY sales_channel
ORDER BY total_revenue DESC;

-- Q2: Monthly Revenue vs Expenses (Profit/Loss)
WITH monthly_summary AS (
    SELECT 
        YEAR(sale_date) as year,
        MONTH(sale_date) as month,
        COALESCE(SUM(cs.amount), 0) as revenue,
        COALESCE(SUM(e.amount), 0) as expenses
    FROM clinic_sales cs
    FULL OUTER JOIN expenses e ON DATE(cs.sale_date) = DATE(e.expense_date)
    GROUP BY YEAR(sale_date), MONTH(sale_date)
)
SELECT 
    year, month,
    revenue,
    expenses,
    (revenue - expenses) as profit_loss
FROM monthly_summary
ORDER BY year, month;