-- =========================================================
-- Inventory Management Analytics Project
-- Module : Inventory Analytics
-- Author : Priyadharshini
-- Database : inventory_management_analysis
-- =========================================================
-- =========================================================
-- Query 1 : Inventory Summary
-- Business Question:
-- What is the overall inventory position?
-- =========================================================
SELECT
    COUNT(i.item_id) AS total_items,
    SUM(inv.current_stock) AS total_stock,
    ROUND(SUM(inv.current_stock * i.buying_price),2) AS total_buying_value,
    ROUND(SUM(inv.current_stock * i.selling_price),2) AS total_selling_value,
    ROUND(
        SUM(inv.current_stock * i.selling_price) -
        SUM(inv.current_stock * i.buying_price),2
    ) AS expected_profit
FROM inventory inv
JOIN items i
ON inv.item_id = i.item_id;

-- =========================================================
-- Query 2 : Inventory Summary
-- Business Question:
-- Which products hold the highest inventory value?
-- =========================================================

SELECT
    i.item_id,
    i.item_name,
    inv.current_stock,
    i.buying_price,
    ROUND(inv.current_stock * i.buying_price,2) AS inventory_value
FROM inventory inv
JOIN items i
ON inv.item_id = i.item_id
ORDER BY inventory_value DESC;

-- =========================================================
-- Query 3 : Inventory Summary
-- Business Question:
-- Low Stock Items
-- =========================================================

SELECT
    item_id,
    current_stock,
    minimum_stock
FROM inventory
WHERE current_stock <= minimum_stock
ORDER BY current_stock;

-- =========================================================
-- Query 4 : Inventory Summary
-- Business Question:
-- Reorder Required Items
-- =========================================================

SELECT
    i.item_id,
    i.item_name,
    inv.current_stock,
    inv.minimum_stock,
    (inv.minimum_stock - inv.current_stock) AS reorder_quantity
FROM inventory inv
JOIN items i
ON inv.item_id=i.item_id
WHERE inv.current_stock < inv.minimum_stock;

-- =========================================================
-- Query 5 : Inventory Summary
-- Business Question:
-- Warehouse-wise Stock
-- =========================================================

SELECT
    warehouse_location,
    COUNT(item_id) AS total_items,
    SUM(current_stock) AS total_stock
FROM inventory
GROUP BY warehouse_location
ORDER BY total_stock DESC;

-- =========================================================
-- Query 6 : Inventory Summary
-- Business Question:
-- Vendor-wise Purchase Summary
-- =========================================================

SELECT
    v.vendor_name,
    COUNT(pb.purchase_bill_id) AS total_bills,
    ROUND(SUM(pb.total_amount),2) AS total_purchase
FROM purchase_bills pb
JOIN vendors v
ON pb.vendor_id=v.vendor_id
GROUP BY v.vendor_name
ORDER BY total_purchase DESC;

-- =========================================================
-- Query 7 : Inventory Summary
-- Business Question:
-- Monthly Purchase Trend
-- =========================================================

SELECT
    MONTHNAME(bill_date) AS month,
    COUNT(*) AS total_bills,
    ROUND(SUM(total_amount),2) AS purchase_amount
FROM purchase_bills
GROUP BY MONTH(bill_date),MONTHNAME(bill_date)
ORDER BY MONTH(bill_date);

-- =========================================================
-- Query 8 : Inventory Summary
-- Business Question:
-- Top 10 Purchased Items
-- =========================================================

SELECT
    i.item_name,
    SUM(poi.quantity) AS purchased_qty
FROM purchase_order_items poi
JOIN items i
ON poi.item_id=i.item_id
GROUP BY i.item_name
ORDER BY purchased_qty DESC
LIMIT 10;

-- =========================================================
-- Query 9 : Inventory Summary
-- Business Question:
-- Monthly Sales Trend
-- =========================================================

SELECT
    MONTHNAME(invoice_date) AS month,
    COUNT(*) AS invoices,
    ROUND(SUM(total_amount),2) AS sales_amount
FROM sales_invoices
GROUP BY MONTH(invoice_date),MONTHNAME(invoice_date)
ORDER BY MONTH(invoice_date);

-- =========================================================
-- Query 10 : Inventory Summary
-- Business Question:
-- Top 10 Selling Products
-- =========================================================

SELECT
    i.item_name,
    SUM(si.quantity) AS sold_qty
FROM sales_invoice_items si
JOIN items i
ON si.item_id=i.item_id
GROUP BY i.item_name
ORDER BY sold_qty DESC
LIMIT 10;

-- =========================================================
-- Query 11 : Inventory Summary
-- Business Question:
-- Top 10 Customers
-- =========================================================

SELECT
    c.customer_name,
    ROUND(SUM(si.total_price),2) AS total_sales
FROM sales_invoices s
JOIN customers c
    ON s.customer_id = c.customer_id
JOIN sales_invoice_items si
    ON s.sales_invoice_id = si.sales_invoice_id
GROUP BY c.customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- =========================================================
-- Query 12 : Inventory Summary
-- Business Question:
-- Category-wise Sales
-- =========================================================

SELECT
    c.category_name,
    ROUND(SUM(si.total_price),2) AS sales
FROM sales_invoice_items si
JOIN items i
ON si.item_id=i.item_id
JOIN categories c
ON i.category_id=c.category_id
GROUP BY c.category_name
ORDER BY sales DESC;

-- =========================================================
-- Query 13 : Inventory Summary
-- Business Question:
-- Brand-wise Sales
-- =========================================================

SELECT
    b.brand_name,
    ROUND(SUM(si.total_price),2) AS sales
FROM sales_invoice_items si
JOIN items i
ON si.item_id=i.item_id
JOIN brands b
ON i.brand_id=b.brand_id
GROUP BY b.brand_name
ORDER BY sales DESC;

-- =========================================================
-- Query 14 : Inventory Summary
-- Business Question:
-- Payment Status Summary
-- =========================================================

SELECT
    payment_status,
    COUNT(*) AS invoices,
    ROUND(SUM(total_amount),2) AS amount
FROM sales_invoices
GROUP BY payment_status;

-- =========================================================
-- Query 15 : Inventory Summary
-- Business Question:
-- Top 10 Most Profitable Products
-- =========================================================

SELECT
    i.item_name,
    ROUND(
        SUM(
            (si.unit_price-i.buying_price)*si.quantity
        ),2
    ) AS profit
FROM sales_invoice_items si
JOIN items i
ON si.item_id=i.item_id
GROUP BY i.item_name
ORDER BY profit DESC
LIMIT 10;
