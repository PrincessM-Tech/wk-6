-- Select employee details and their office code
SELECT e.firstName,     -- Employee's first name
       e.lastName,      -- Employee's last name
       e.email,         -- Employee's email
       e.officeCode     -- Office code (foreign key)
FROM employees e
-- Use INNER JOIN because we only want employees that have a valid office
INNER JOIN offices o
    ON e.officeCode = o.officeCode;
-- Select product details including product line
SELECT p.productName,   -- Name of the product
       p.productVendor, -- Vendor supplying the product
       p.productLine    -- The product line it belongs to
FROM products p
-- Use LEFT JOIN so that all products are shown,
-- even if they don’t have a matching product line
LEFT JOIN productlines pl
    ON p.productLine = pl.productLine;
-- Select order details for the first 10 orders
SELECT o.orderDate,     -- Date the order was placed
       o.shippedDate,   -- Date the order was shipped
       o.status,        -- Current status of the order
       o.customerNumber -- Customer who made the order
FROM customers c
-- Use RIGHT JOIN so we get all orders, even if
-- the customer record is missing or unmatched
RIGHT JOIN orders o
    ON c.customerNumber = o.customerNumber
LIMIT 10; -- Limit results to the first 10 orders
