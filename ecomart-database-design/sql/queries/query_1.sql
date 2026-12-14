/* What is the  total revenue for Q1 2014? */

SELECT
	SUM(oi.unitPrice * oi.quantity) as q1Revenue
FROM orderItems oi
JOIN orders o
	ON oi.orderID = o.orderID
WHERE o.orderDate BETWEEN '2014-01-01' AND '2014-03-31'
