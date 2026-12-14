/* Map data from original CSV to newly proposed schema and load into tables */

INSERT INTO productCategory (categoryName)
SELECT DISTINCT item_type
FROM salesRecords
ORDER BY item_type;

INSERT INTO customers (
    customerName,
    streetAddress,
    city,
    state,
    postalCode,
    country,
    region,
    email,
    phone
)
SELECT
    'Customer ' || order_id,
    'Unknown Address',
    'Unknown City',
    'Unknown State',
    '00000',
    country,
    region,
    'customer' || order_id || '@ecomart.com',
    '555-' || LPAD(order_id::text, 7, '0')
FROM salesRecords;

INSERT INTO products (
    categoryID,
    productName,
    unitPrice,
    unitCost
)
SELECT DISTINCT
    pc.categoryID,
    sr.item_type,
    sr.unit_price,
    sr.unit_cost
FROM salesRecords sr
JOIN productCategory pc
    ON sr.item_type = pc.categoryName;

INSERT INTO orderPriority (
    priorityName
)
SELECT DISTINCT order_priority
FROM salesRecords;

INSERT INTO orders (
    orderID,
    customerID,
    priorityID,
    orderDate,
    shipDate,
    salesChannel
)
SELECT
    sr.order_id,
    c.customerID,
    op.priorityID,
    sr.order_date,
    sr.ship_date,
    sr.sales_channel
FROM salesRecords sr
JOIN customers c
    ON c.email = 'customer' || sr.order_id || '@ecomart.com'
JOIN orderPriority op
    ON op.priorityName = sr.order_priority;
	
SELECT setval(
    pg_get_serial_sequence('orders', 'orderid'),
    (SELECT MAX(orderID) FROM orders)
);

INSERT INTO orderItems (
    orderID,
    productID,
    quantity,
    unitPrice,
	unitCost,
	orderTotal,
	orderCost,
	orderProfit
)
SELECT
    sr.order_id,
    p.productID,
    sr.units_sold,
    sr.unit_price,
	sr.unit_cost,
	sr.total_revenue,
	sr.total_cost,
	sr.total_profit
FROM salesRecords sr
JOIN products p
    ON sr.item_type = p.productName;