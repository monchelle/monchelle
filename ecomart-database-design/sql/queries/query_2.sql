/* What are the top 5 product categories by number of units sold? */

SELECT
	p.categoryID AS categoryID,
	pc.categoryName AS category,
	SUM(oi.quantity) AS totalUnitsSold
FROM orderItems oi
JOIN products p
	ON oi.productID = p.productID
JOIN productCategory pc
	ON p.categoryID = pc.categoryID
GROUP BY pc.categoryName, p.categoryID
ORDER BY totalUnitsSold DESC