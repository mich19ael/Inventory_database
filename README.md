# Inventory Database

SQL Server inventory management database for tracking products, suppliers, customers, orders, employees, and billing.

## Database: `inventory`

### Tables
- **Employee** — staff records and assigned selling products
- **Supplier** — vendor information
- **Stock** — product inventory with pricing and quantities
- **Customer** — customer contact details
- **Orders** — product orders
- **Bill** — billing records with auto-increment bill numbers
- **product_discreption** — mobile/laptop specifications (RAM, ROM, graphics, etc.)
- **Supplier_Stock** — supplier-to-product mapping

### Features
- Foreign key constraints across all related tables
- Triggers for automatic stock updates on orders
- Stored procedures for bulk data insertion
- Views for order/stock comparison, employee sales, and supplier data
- Role-based security (customer, phonesaler, accountant, item manager, laptopsaler)

## Setup

Run the SQL scripts in order from the `sql/` folder:

1. `schema/01_create_database_and_tables.sql`
2. `schema/02_constraints.sql`
3. `triggers/03_stock_triggers.sql`
4. `procedures/04_insert_procedures.sql`
5. `views/05_views_and_analytics.sql`
6. `security/06_users_and_permissions.sql`

Or run the full script: `sql/full_inventory_database.sql`

## Alternative Schema

The `database-project/` folder contains a modular schema for a sales/inventory system with parts, assembling, and supplier relationships.

## Requirements

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
