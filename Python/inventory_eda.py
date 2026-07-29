from pathlib import Path
import pandas as pd
import numpy as np

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "Data"
OUTPUT_DIR = BASE_DIR / "Output"

items = pd.read_csv(DATA_DIR / "items.csv")
inventory = pd.read_csv(DATA_DIR / "inventory.csv")
customers = pd.read_csv(DATA_DIR / "customers.csv")
vendors = pd.read_csv(DATA_DIR / "vendors.csv")
categories = pd.read_csv(DATA_DIR / "categories.csv")
purchase_orders = pd.read_csv(DATA_DIR / "purchase_orders.csv")
purchase_order_items = pd.read_csv(DATA_DIR / "purchase_order_items.csv")
purchase_bills = pd.read_csv(DATA_DIR / "purchase_bills.csv")
sales_orders = pd.read_csv(DATA_DIR / "sales_orders.csv")
sales_order_items = pd.read_csv(DATA_DIR / "sales_order_items.csv")
sales_invoices = pd.read_csv(DATA_DIR / "sales_invoices.csv")
sales_invoice_items = pd.read_csv(DATA_DIR / "sales_invoice_items.csv")

print("="*60)
print("ITEMS")
print("="*60)

print(items.head())

print("\nShape :", items.shape)

print("\nColumns")
print(items.columns)

print("\nData Types")
print(items.dtypes)

print("\nSummary")
print(items.describe())

print("\nMissing Values")
print(items.isnull().sum())

print("\nDuplicate Records :", items.duplicated().sum())



inventory_summary = inventory.merge(
    items,
    on="item_id"
)

print(inventory_summary.head())


inventory_summary["inventory_value"] = (
    inventory_summary["current_stock"] *
    inventory_summary["buying_price"]
)

print("\nInventory Value")

print(
    inventory_summary[
        ["item_name","current_stock","buying_price","inventory_value"]
    ].head()
)


top_inventory = inventory_summary.sort_values(
    by="inventory_value",
    ascending=False
)

print("\nTop 10 Inventory Value")

print(
    top_inventory[
        ["item_name","inventory_value"]
    ].head(10)
)


top_inventory.to_csv(
    OUTPUT_DIR / "top_inventory_report.csv",
    index=False
)

print("\nTop Inventory Report Exported Successfully")


# Top 10 Customers by Sales
# Merge Sales Invoices with Customers
customer_sales = sales_invoices.merge(
    customers,
    on="customer_id"
)

customer_sales = customer_sales.groupby(
    "customer_name"
)["total_amount"].sum().reset_index()

customer_sales = customer_sales.sort_values(
    by="total_amount",
    ascending=False
)

print("="*60)
print("TOP 10 CUSTOMERS")
print("="*60)

print(customer_sales.head(10))

#Top 10 Selling Products
product_sales = sales_invoice_items.merge(
    items,
    on="item_id"
)

product_sales = product_sales.groupby(
    "item_name"
)["quantity"].sum().reset_index()

product_sales = product_sales.sort_values(
    by="quantity",
    ascending=False
)

print("="*60)
print("TOP 10 SELLING PRODUCTS")
print("="*60)

print(product_sales.head(10))

#Vendor-wise Purchase Summary
vendor_purchase = purchase_bills.merge(
    vendors,
    on="vendor_id"
)

vendor_purchase = vendor_purchase.groupby(
    "vendor_name"
)["total_amount"].sum().reset_index()

vendor_purchase = vendor_purchase.sort_values(
    by="total_amount",
    ascending=False
)

print("="*60)
print("VENDOR PURCHASE SUMMARY")
print("="*60)

print(vendor_purchase.head(10))

#Category-wise Inventory Value
inventory_category = inventory.merge(
    items,
    on="item_id"
)

inventory_category = inventory_category.merge(
    categories,
    on="category_id"
)

inventory_category["inventory_value"] = (
    inventory_category["current_stock"] *
    inventory_category["buying_price"]
)

category_summary = inventory_category.groupby(
    "category_name"
)["inventory_value"].sum().reset_index()

category_summary = category_summary.sort_values(
    by="inventory_value",
    ascending=False
)

print("="*60)
print("CATEGORY-WISE INVENTORY VALUE")
print("="*60)

print(category_summary)

#Monthly Sales Summary
sales_invoices["invoice_date"] = pd.to_datetime(
    sales_invoices["invoice_date"]
)

monthly_sales = sales_invoices.groupby(
    sales_invoices["invoice_date"].dt.month_name()
)["total_amount"].sum().reset_index()

print("="*60)
print("MONTHLY SALES")
print("="*60)

print(monthly_sales)

#Export Reports
customer_sales.to_csv(
    OUTPUT_DIR / "top_customers.csv",
    index=False
)

product_sales.to_csv(
    OUTPUT_DIR / "top_products.csv",
    index=False
)

vendor_purchase.to_csv(
    OUTPUT_DIR / "vendor_purchase_summary.csv",
    index=False
)

category_summary.to_csv(
    OUTPUT_DIR / "category_inventory_value.csv",
    index=False
)

monthly_sales.to_csv(
    OUTPUT_DIR / "monthly_sales.csv",
    index=False
)

print("\nAll Reports Exported Successfully")