CREATE TABLE salesRecords (
	region VARCHAR(50),
	country VARCHAR(50),
	item_type VARCHAR(50),
	sales_channel VARCHAR(50),
	order_priority VARCHAR(1),
	order_date DATE,
	order_id INT,
	ship_date DATE,
	units_sold INT,
	unit_price DECIMAL(10,2),
	unit_cost DECIMAL(10,2),
	total_revenue DECIMAL(12,2),
	total_cost DECIMAL(12,2),
	total_profit DECIMAL(12,2),
	PRIMARY KEY(order_id)
);

CREATE TABLE productCategory (
	categoryID SERIAL PRIMARY KEY,
	categoryName VARCHAR(50) NOT NULL UNIQUE,
	description VARCHAR(100)
);

CREATE TABLE products (
	productID SERIAL PRIMARY KEY,
	categoryID INT NOT NULL,
	productName VARCHAR(50) NOT NULL UNIQUE,
	description VARCHAR(100),
	unitPrice DECIMAL(10,2) NOT NULL CHECK (unitPrice >= 0),
	unitCost DECIMAL(10,2) NOT NULL CHECK (unitCost >= 0),
	volume DECIMAL(6,2) CHECK (volume >= 0),
	weight DECIMAL(6,2) CHECK (weight >= 0),
	
	FOREIGN KEY (categoryID)
		REFERENCES productCategory(categoryID)
);

CREATE TABLE customers (
	customerID SERIAL PRIMARY KEY,
	customerName VARCHAR(50) NOT NULL,
	streetAddress VARCHAR(100) NOT NULL,
	city VARCHAR(50) NOT NULL,
	state VARCHAR(50) NOT NULL,
	postalCode VARCHAR(10) NOT NULL,
	country VARCHAR(50) NOT NULL,
	region VARCHAR(50) NOT NULL,
	email VARCHAR(50) NOT NULL UNIQUE,
	phone VARCHAR(20) NOT NULL
);

CREATE TABLE orderPriority (
	priorityID SERIAL PRIMARY KEY,
	priorityName VARCHAR(1) NOT NULL UNIQUE,
	description VARCHAR(100)
);

CREATE TABLE orders (
	orderID SERIAL PRIMARY KEY,
	customerID INT NOT NULL,
	priorityID INT NOT NULL,
	orderDate DATE NOT NULL DEFAULT CURRENT_DATE,
	shipDate DATE CHECK (shipDate >= orderDate),
	salesChannel VARCHAR(50) NOT NULL,
	
	FOREIGN KEY (customerID)
		REFERENCES customers(customerID),
	FOREIGN KEY (priorityID)
		REFERENCES orderPriority(priorityID)
);

CREATE TABLE orderItems (
	orderItemID SERIAL PRIMARY KEY,
	orderID INT NOT NULL,
	productID INT NOT NULL,
	quantity INT NOT NULL CHECK (quantity > 0),
	unitPrice DECIMAL(10,2) NOT NULL CHECK (unitPrice >= 0),
	unitCost DECIMAL(10,2) NOT NULL CHECK (unitCost >=0),
	orderTotal DECIMAL(10,2) NOT NULL,
	orderCost DECIMAL(10,2) NOT NULL,
	orderProfit DECIMAL(12,2) NOT NULL,
	
	FOREIGN KEY (orderID)
		REFERENCES orders(orderID),
	FOREIGN KEY (productID)
		REFERENCES products(productID)

);

CREATE TABLE certifications (
	certificationID SERIAL PRIMARY KEY,
	certificationName VARCHAR(50) NOT NULL UNIQUE,
	issueDate DATE NOT NULL,
	description VARCHAR(100)
);

CREATE TABLE productCertification (
	productCertificationID SERIAL PRIMARY KEY,
	productID INT NOT NULL,
	certificationID INT NOT NULL,
	
	UNIQUE (productID, certificationID),
	
	FOREIGN KEY (productID)
		REFERENCES products(productID),
	FOREIGN KEY (certificationID)
		REFERENCES certifications(certificationID)
);

CREATE TABLE reviews (
	reviewID SERIAL PRIMARY KEY,
	productID INT NOT NULL,
	customerID INT NOT NULL,
	rating INT NOT NULL CHECK (rating BETWEEN 1 and 5),
	review TEXT,
	reviewDate DATE NOT NULL DEFAULT CURRENT_DATE,
	
	FOREIGN KEY (productID)
		REFERENCES products(productID),
	FOREIGN KEY (customerID)
		REFERENCES customers(customerID)
);