/* Optimizing Query 2 with a materialized view*/

CREATE MATERIALIZED VIEW mv_category_sales AS
SELECT
    p.categoryID,
    SUM(oi.quantity) AS totalUnitsSold
FROM orderItems oi
JOIN products p
    ON oi.productID = p.productID
GROUP BY p.categoryID