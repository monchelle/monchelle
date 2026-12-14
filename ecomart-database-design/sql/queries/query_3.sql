/* What are total sales by year? */

SELECT
    EXTRACT(YEAR FROM o.orderDate) AS salesYear,
    SUM(oi.quantity * oi.unitPrice) AS totalRevenue
FROM orderItems oi
JOIN orders o
    ON oi.orderID = o.orderID
GROUP BY salesYear
ORDER BY salesYear