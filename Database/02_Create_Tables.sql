-- ==========================================================
-- Inventory Management Analytics Project
-- Table Creation Script
-- ==========================================================

USE inventory_management_analysis;

-- ==========================================================
-- Table: Categories
-- Purpose: Stores product categories
-- ==========================================================

CREATE TABLE categories (
    category_id VARCHAR(10) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================================
-- Table: Brands
-- Purpose: Stores product brand information
-- ==========================================================

CREATE TABLE brands (
    brand_id VARCHAR(10) PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================================
-- Table: UOM (Unit of Measure)
-- Purpose: Stores units used for inventory items
-- ==========================================================

CREATE TABLE uom (
    uom_id VARCHAR(10) PRIMARY KEY,
    uom_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ==========================================================
-- Table: Vendors
-- Purpose: Stores supplier/vendor information
-- ==========================================================

CREATE TABLE vendors (
    vendor_id VARCHAR(10) PRIMARY KEY,
    vendor_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    gst_number VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================================
-- Table: Customers
-- Purpose: Stores customer information
-- ==========================================================

CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    gst_number VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================================
-- Table: Items
-- Purpose: Stores product master information
-- ==========================================================

CREATE TABLE items (
    item_id VARCHAR(10) PRIMARY KEY,
    item_name VARCHAR(150) NOT NULL,
    item_description VARCHAR(255),

    category_id VARCHAR(10) NOT NULL,
    brand_id VARCHAR(10) NOT NULL,
    uom_id VARCHAR(10) NOT NULL,

    buying_price DECIMAL(10,2) NOT NULL,
    selling_price DECIMAL(10,2) NOT NULL,
    reorder_level INT DEFAULT 10,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_items_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id),

    CONSTRAINT fk_items_brand
        FOREIGN KEY (brand_id)
        REFERENCES brands(brand_id),

    CONSTRAINT fk_items_uom
        FOREIGN KEY (uom_id)
        REFERENCES uom(uom_id)
);

-- ==========================================================
-- Table: Inventory
-- Purpose: Stores current stock details for each item
-- ==========================================================

CREATE TABLE inventory (
    inventory_id VARCHAR(10) PRIMARY KEY,
    item_id VARCHAR(10) NOT NULL UNIQUE,

    current_stock INT NOT NULL,
    reserved_stock INT DEFAULT 0,
    minimum_stock INT NOT NULL,
    maximum_stock INT NOT NULL,

    warehouse_location VARCHAR(20),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (item_id)
        REFERENCES items(item_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
-- ==========================================================
-- Table: Purchase Orders
-- Purpose: Stores purchase order details
-- ==========================================================

CREATE TABLE purchase_orders (
    purchase_order_id VARCHAR(10) PRIMARY KEY,
    po_number VARCHAR(20) NOT NULL UNIQUE,
    vendor_id VARCHAR(10) NOT NULL,
    order_date DATE NOT NULL,
    expected_delivery_date DATE,
    status ENUM('Pending','Approved','Received','Cancelled') DEFAULT 'Pending',
    total_amount DECIMAL(12,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_po_vendor
        FOREIGN KEY (vendor_id)
        REFERENCES vendors(vendor_id)
);

-- ==========================================================
-- Table: Purchase Order Items
-- Purpose: Stores item-level details for each purchase order
-- ==========================================================

CREATE TABLE purchase_order_items (
    purchase_order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    purchase_order_id VARCHAR(10) NOT NULL,
    item_id VARCHAR(10) NOT NULL,

    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    total_price DECIMAL(12,2) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_poi_purchase_order
        FOREIGN KEY (purchase_order_id)
        REFERENCES purchase_orders(purchase_order_id),

    CONSTRAINT fk_poi_item
        FOREIGN KEY (item_id)
        REFERENCES items(item_id)
);

-- ==========================================================
-- Table: Purchase Bills
-- Purpose: Stores supplier purchase bill details
-- ==========================================================

CREATE TABLE purchase_bills (
    purchase_bill_id VARCHAR(10) PRIMARY KEY,
    bill_number VARCHAR(20) NOT NULL UNIQUE,
    purchase_order_id VARCHAR(10) NOT NULL,
    vendor_id VARCHAR(10) NOT NULL,
    bill_date DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    payment_status ENUM('Pending','Paid','Partially Paid') DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_pb_purchase_order
        FOREIGN KEY (purchase_order_id)
        REFERENCES purchase_orders(purchase_order_id),

    CONSTRAINT fk_pb_vendor
        FOREIGN KEY (vendor_id)
        REFERENCES vendors(vendor_id)
);

-- ==========================================================
-- Table: Purchase Bills Items
-- Purpose: Stores supplier purchase bill Items details
-- ==========================================================


CREATE TABLE purchase_bill_items (
    pb_item_id INT AUTO_INCREMENT PRIMARY KEY,
    purchase_bill_id VARCHAR(10) NOT NULL,
    item_id VARCHAR(10) NOT NULL,

    quantity DECIMAL(10,2) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(10,2) DEFAULT 0,
    tax_amount DECIMAL(10,2) DEFAULT 0,
    net_amount DECIMAL(10,2) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

CONSTRAINT fk_pb_purchase_bills
    FOREIGN KEY (purchase_bill_id) 
    REFERENCES purchase_bills(purchase_bill_id),
CONSTRAINT fk_pb_items
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- ==========================================================
-- Table: Sales Orders
-- Purpose: Stores customer sales order details
-- ==========================================================

CREATE TABLE sales_orders (
    sales_order_id VARCHAR(10) PRIMARY KEY,
    order_number VARCHAR(20) NOT NULL UNIQUE,
    customer_id VARCHAR(10) NOT NULL,
    order_date DATE NOT NULL,
    expected_delivery_date DATE,
    status ENUM('Pending','Confirmed','Delivered','Cancelled') DEFAULT 'Pending',
    total_amount DECIMAL(12,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_so_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- ==========================================================
-- Table: Sales Order Items
-- Purpose: Stores item-level details for each sales order
-- ==========================================================

CREATE TABLE sales_order_items (
    sales_order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    sales_order_id VARCHAR(10) NOT NULL,
    item_id VARCHAR(10) NOT NULL,

    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    total_price DECIMAL(12,2) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_soi_sales_order
        FOREIGN KEY (sales_order_id)
        REFERENCES sales_orders(sales_order_id),

    CONSTRAINT fk_soi_item
        FOREIGN KEY (item_id)
        REFERENCES items(item_id)
);

-- ==========================================================
-- Table: Sales Invoices
-- Purpose: Stores finalized sales invoice details
-- ==========================================================

CREATE TABLE sales_invoices (
    sales_invoice_id VARCHAR(10) PRIMARY KEY,
    invoice_number VARCHAR(20) NOT NULL UNIQUE,
    sales_order_id VARCHAR(10) NOT NULL,
    customer_id VARCHAR(10) NOT NULL,
    invoice_date DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    payment_status ENUM('Pending','Paid','Partially Paid') DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_si_sales_order
        FOREIGN KEY (sales_order_id)
        REFERENCES sales_orders(sales_order_id),

    CONSTRAINT fk_si_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- ==========================================================
-- Table: Sales Invoice Items
-- Purpose: Stores item-level details for each sales invoice
-- ==========================================================

CREATE TABLE sales_invoice_items (
    sales_invoice_item_id INT AUTO_INCREMENT PRIMARY KEY,
    sales_invoice_id VARCHAR(10) NOT NULL,
    item_id VARCHAR(10) NOT NULL,

    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    total_price DECIMAL(12,2) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_sii_sales_invoice
        FOREIGN KEY (sales_invoice_id)
        REFERENCES sales_invoices(sales_invoice_id),

    CONSTRAINT fk_sii_item
        FOREIGN KEY (item_id)
        REFERENCES items(item_id)
);
