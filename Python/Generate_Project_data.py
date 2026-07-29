from pathlib import Path
import pandas as pd
import random
from datetime import datetime, timedelta

# --------------------------------------------------------
# Project Paths
# --------------------------------------------------------

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "Data"

# ==========================================
# Read Master Data
# ==========================================

categories = pd.read_csv(DATA_DIR / "categories.csv")
brands = pd.read_csv(DATA_DIR / "brands.csv")
uom = pd.read_csv(DATA_DIR / "uom.csv")
vendors = pd.read_csv(DATA_DIR / "vendors.csv")
customers = pd.read_csv(DATA_DIR / "customers.csv")

# ==========================================
# Product Catalog
# ==========================================

product_catalog = {
    "CAT001": ["Hammer","Screwdriver","Plier","Adjustable Spanner","Pipe Wrench","Allen Key","Chisel"],
    "CAT002": ["Impact Drill","Angle Grinder","Rotary Hammer","Circular Saw","Heat Gun","Orbital Sander","Jigsaw"],
    "CAT003": ["Hex Bolt","Hex Nut","Spring Washer","Flat Washer","Threaded Rod","Anchor Bolt","U Bolt"],
    "CAT004": ["Bearing 6204","Bearing 6205","Bearing 6206","Bearing 6305","Bearing 6306","Pillow Block"],
    "CAT005": ["Safety Helmet","Safety Gloves","Safety Goggles","Ear Plug","Reflective Jacket","Safety Shoes"],
    "CAT006": ["HSS Drill Bit","End Mill","Carbide Insert","Hole Saw","Reamer","Countersink"],
    "CAT007": ["Grinding Wheel","Cutting Wheel","Flap Disc","Sand Paper","Wire Brush","Polishing Pad"],
    "CAT008": ["Vernier Caliper","Micrometer","Steel Scale","Measuring Tape","Dial Gauge","Height Gauge"],
    "CAT009": ["MCB","Contactor","Relay","Copper Cable","PVC Cable","Push Button"],
    "CAT010": ["Air Blow Gun","Pneumatic Cylinder","FRL Unit","Air Hose","Quick Coupler","Air Impact Wrench"],
    "CAT011": ["Hydraulic Hose","Hydraulic Pump","Pressure Gauge","Ball Valve","Elbow Fitting","Hydraulic Jack"],
    "CAT012": ["Door Hinge","Door Lock","Tower Bolt","Drawer Handle","Caster Wheel","Cable Tie"],
    "CAT013": ["Rubber Sheet","O Ring","Oil Seal","Rubber Bush","Rubber Pad","Rubber Gasket"],
    "CAT014": ["SS Pipe","SS Elbow","SS Tee","SS Union","SS Nipple","SS Flange"],
    "CAT015": ["Welding Rod","Welding Cable","Earth Clamp","Electrode Holder","Welding Helmet","Contact Tip"],
    "CAT016": ["Grease","Hydraulic Oil","Cutting Oil","Engine Oil","Gear Oil","Lubricant Spray"]
}

# ==========================================
# Generate Items
# ==========================================

def generate_items():

    items = []
    item_no = 1

    category_ids = categories["category_id"].tolist()
    brand_ids = brands["brand_id"].tolist()

    while len(items) < 100:

        category = random.choice(category_ids)

        if category not in product_catalog:
            continue

        product = random.choice(product_catalog[category])

        buying = random.randint(100,5000)
        selling = buying + random.randint(100,1500)

        items.append({

            "item_id":f"ITM{item_no:03}",

            "item_name":product,

            "category_id":category,

            "brand_id":random.choice(brand_ids),

            "uom_id":"UOM001",

            "buying_price":buying,

            "selling_price":selling,

            "reorder_level":random.randint(5,50)

        })

        item_no += 1

    df = pd.DataFrame(items)

    df.to_csv(DATA_DIR / "items.csv",index=False)

    print("✔ Items Generated :",len(df))

    return df

# ==========================================
# Generate Inventory
# ==========================================

def generate_inventory(items):

    inventory=[]

    for _,item in items.iterrows():

        stock=random.randint(20,500)

        inventory.append({

            "inventory_id":f"INV{len(inventory)+1:03}",

            "item_id":item["item_id"],

            "current_stock":stock,

            "reserved_stock":random.randint(0,20),

            "minimum_stock":item["reorder_level"],

            "maximum_stock":random.randint(100,600),

            "warehouse_location":random.choice([
                "A-01","A-02","A-03",
                "B-01","B-02","B-03",
                "C-01","C-02","C-03"
            ])

        })

    df=pd.DataFrame(inventory)

    df.to_csv(DATA_DIR / "inventory.csv",index=False)

    print("✔ Inventory Generated :",len(df))

    return df


# ==========================================
# Generate Purchase Orders
# ==========================================

def generate_purchase_orders():

    purchase_orders = []

    start_date = datetime(2024,1,1)

    vendor_ids = vendors["vendor_id"].tolist()

    status_list = ["Pending","Received","Cancelled"]

    for i in range(1,151):

        order_date = start_date + timedelta(days=random.randint(0,365))
        delivery_date = order_date + timedelta(days=random.randint(2,15))

        purchase_orders.append({

    "purchase_order_id":f"PO{i:03}",

    "po_number":f"PON{i:03}",

    "vendor_id":random.choice(vendor_ids),

    "order_date":order_date.strftime("%Y-%m-%d"),

    "expected_delivery_date":delivery_date.strftime("%Y-%m-%d"),

    "status":random.choices(
        status_list,
        weights=[15,80,5],
        k=1
    )[0],

    "total_amount":0

})

    df = pd.DataFrame(purchase_orders)

    df.to_csv(DATA_DIR / "purchase_orders.csv",index=False)

    print("✔ Purchase Orders Generated :",len(df))

    return df


# ==========================================
# Generate Purchase Order Items
# ==========================================

def generate_purchase_order_items(po_df,items_df):

    po_items=[]

    count=1

    for _,po in po_df.iterrows():

        selected_items = items_df.sample(random.randint(2,5))

        for _,item in selected_items.iterrows():

            qty=random.randint(5,100)

            unit_price=item["buying_price"]

            total=qty*unit_price

            po_items.append({

                "purchase_order_id":po["purchase_order_id"],

                "item_id":item["item_id"],

                "quantity":qty,

                "unit_price":unit_price,

                "total_price":total

            })

            count+=1

    df=pd.DataFrame(po_items)

    df.to_csv(DATA_DIR / "purchase_order_items.csv",index=False)

    print("✔ Purchase Order Items Generated :",len(df))

    return df


# ==========================================
# Generate Purchase Bills
# ==========================================

def generate_purchase_bills(po_df,po_items_df):

    bills=[]

    for _,po in po_df.iterrows():

        total = po_items_df[
            po_items_df["purchase_order_id"]==po["purchase_order_id"]
        ]["total_price"].sum()

        bills.append({

            "purchase_bill_id":f"PB{len(bills)+1:03}",

            "bill_number":f"BILL{len(bills)+1:03}",

            "purchase_order_id":po["purchase_order_id"],

            "vendor_id":po["vendor_id"],

            "bill_date":po["expected_delivery_date"],

            "total_amount":total,

            "payment_status":random.choice([
                "Paid",
                "Pending",
                "Partially Paid"
            ])

        })

    df=pd.DataFrame(bills)

    df.to_csv(DATA_DIR / "purchase_bills.csv",index=False)

    print("✔ Purchase Bills Generated :",len(df))

    return df

# --------------------------------------------------------
# Generate Purchase Bill Items
# --------------------------------------------------------
def generate_purchase_bill_items(purchase_bills, items):

    purchase_bill_items = []

    pb_item_counter = 1

    # Get actual IDs from generated data
    purchase_bill_ids = purchase_bills["purchase_bill_id"].tolist()
    item_ids = items["item_id"].tolist()

    for purchase_bill_id in purchase_bill_ids:

        no_of_items = random.randint(2, 6)

        selected_items = random.sample(item_ids, no_of_items)

        for item_id in selected_items:

            quantity = random.randint(1, 50)

            unit_price = round(random.uniform(100, 10000), 2)

            gross_amount = quantity * unit_price

            discount = round(gross_amount * random.uniform(0, 0.10), 2)

            taxable_amount = gross_amount - discount

            gst_percent = random.choice([5, 12, 18])

            tax_amount = round(taxable_amount * gst_percent / 100, 2)

            net_amount = round(taxable_amount + tax_amount, 2)

            purchase_bill_items.append([
                purchase_bill_id,
                item_id,
                quantity,
                unit_price,
                discount,
                tax_amount,
                net_amount
            ])

            pb_item_counter += 1

    df = pd.DataFrame(
        purchase_bill_items,
        columns=[  
            "purchase_bill_id",
            "item_id",
            "quantity",
            "unit_price",
            "discount",
            "tax_amount",
            "net_amount"
        ]
    )

    df.to_csv(DATA_DIR / "purchase_bill_items.csv",index=False )

    print("✔ Purchase Bill Items Generated :", len(df))

    return df
# ==========================================
# Generate Sales Orders
# ==========================================

def generate_sales_orders():

    sales_orders = []

    start_date = datetime(2024,1,1)

    customer_ids = customers["customer_id"].tolist()

    
    status_list = ["Delivered","Pending","Cancelled"]

    for i in range(1,201):

        order_date = start_date + timedelta(days=random.randint(0,365))

        sales_orders.append({

    "sales_order_id":f"SO{i:03}",

    "order_number":f"SON{i:03}",

    "customer_id":random.choice(customer_ids),

    "order_date":order_date.strftime("%Y-%m-%d"),

    "expected_delivery_date":(
        order_date+timedelta(days=random.randint(2,10))
    ).strftime("%Y-%m-%d"),

    "status":random.choices(
        status_list,
        weights=[80,15,5],
        k=1
    )[0],

    "total_amount":0

})
    df = pd.DataFrame(sales_orders)

    df.to_csv(DATA_DIR / "sales_orders.csv",index=False)

    print("✔ Sales Orders Generated :",len(df))

    return df


# ==========================================
# Generate Sales Order Items
# ==========================================

def generate_sales_order_items(so_df,items_df):

    sales_items=[]

    count=1

    for _,so in so_df.iterrows():

        selected_items = items_df.sample(random.randint(2,5))

        for _,item in selected_items.iterrows():

            qty=random.randint(1,30)

            price=item["selling_price"]

            total=qty*price

            sales_items.append({

                

                "sales_order_id":so["sales_order_id"],

                "item_id":item["item_id"],

                "quantity":qty,

                "unit_price":price,

                "total_price":total

            })

            count+=1

    df=pd.DataFrame(sales_items)

    df.to_csv(DATA_DIR / "sales_order_items.csv",index=False)

    print("✔ Sales Order Items Generated :",len(df))

    return df


# ==========================================
# Generate Sales Invoices
# ==========================================

def generate_sales_invoices(so_df,so_items_df):

    invoices=[]

    for _,so in so_df.iterrows():

        total=so_items_df[
            so_items_df["sales_order_id"]==so["sales_order_id"]
        ]["total_price"].sum()

        invoices.append({

            "sales_invoice_id":f"SI{len(invoices)+1:03}",

            "invoice_number":f"INV{len(invoices)+1:03}",

            "sales_order_id":so["sales_order_id"],

            "customer_id":so["customer_id"],

            "invoice_date":so["order_date"],

            "total_amount":total,

            "payment_status":random.choice([
                "Paid",
                "Pending",
                "Partially Paid"
            ])

        })

    df=pd.DataFrame(invoices)

    df.to_csv(DATA_DIR / "sales_invoices.csv",index=False)

    print("✔ Sales Invoices Generated :",len(df))

    return df


# ==========================================
# Generate Sales Invoice Items
# ==========================================

def generate_sales_invoice_items(so_items_df,invoices_df):

    invoice_items=[]

    count=1

    for _,invoice in invoices_df.iterrows():

        order_id=invoice["sales_order_id"]

        items=so_items_df[
            so_items_df["sales_order_id"]==order_id
        ]

        for _,row in items.iterrows():

            invoice_items.append({

                

                "sales_invoice_id":invoice["sales_invoice_id"],

                "item_id":row["item_id"],

                "quantity":row["quantity"],

                "unit_price":row["unit_price"],

                "total_price":row["total_price"]

            })

            count+=1

    df=pd.DataFrame(invoice_items)

    df.to_csv(DATA_DIR / "sales_invoice_items.csv",index=False)

    print("✔ Sales Invoice Items Generated :",len(df))

    return df

# ==========================================
# Main
# ==========================================

def main():

    print("\n========== GENERATING PROJECT DATA ==========\n")

    # ----------------------------
    # Items & Inventory
    # ----------------------------
    items = generate_items()

    inventory = generate_inventory(items)

    # ----------------------------
    # Purchase Orders
    # ----------------------------
    purchase_orders = generate_purchase_orders()

    purchase_order_items = generate_purchase_order_items(
        purchase_orders,
        items
    )

    # Update Purchase Order Total Amount
    po_totals = (
        purchase_order_items.groupby("purchase_order_id")["total_price"]
        .sum()
        .reset_index()
    )

    purchase_orders = purchase_orders.merge(
        po_totals,
        on="purchase_order_id",
        how="left"
    )

    purchase_orders["total_amount"] = purchase_orders["total_price"].fillna(0)

    purchase_orders.drop(columns=["total_price"], inplace=True)

    purchase_orders.to_csv(DATA_DIR /"purchase_orders.csv",
        index=False
    )

    # ----------------------------
    # Purchase Bills
    # ----------------------------
    purchase_bills = generate_purchase_bills(
        purchase_orders,
        purchase_order_items
    )

    purchase_bill_items = generate_purchase_bill_items(
        purchase_bills,
        items
    )

    # ----------------------------
    # Sales Orders
    # ----------------------------
    sales_orders = generate_sales_orders()

    sales_order_items = generate_sales_order_items(
        sales_orders,
        items
    )

    # Update Sales Order Total Amount
    so_totals = (
        sales_order_items.groupby("sales_order_id")["total_price"]
        .sum()
        .reset_index()
    )

    sales_orders = sales_orders.merge(
        so_totals,
        on="sales_order_id",
        how="left"
    )

    sales_orders["total_amount"] = sales_orders["total_price"].fillna(0)

    sales_orders.drop(columns=["total_price"], inplace=True)

    sales_orders.to_csv(
        DATA_DIR /"sales_orders.csv",
        index=False
    )

    # ----------------------------
    # Sales Invoices
    # ----------------------------
    sales_invoices = generate_sales_invoices(
        sales_orders,
        sales_order_items
    )

    sales_invoice_items = generate_sales_invoice_items(
        sales_order_items,
        sales_invoices
    )

    print("\n===================================")
    print(" ALL PROJECT DATA GENERATED ")
    print("===================================\n")


if __name__ == "__main__":
    main()