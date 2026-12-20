
# Set 01 – Retail Inventory and Product Reviews

## Overview
This case study implements a retail inventory management database using SQL Server and MongoDB.

## Task 1 – Normalisation
- Identified insertion, update and deletion anomalies.
- Normalised the spreadsheet to 3NF.
- Designed Supplier, Category, Product, Warehouse and Inventory tables.
- Prepared an ER diagram.

## Task 2 – Database Creation
Created RetailInventoryDB with five tables.

Implemented:
- Primary Key
- Foreign Key
- UNIQUE
- CHECK
- DEFAULT
- NOT NULL
- Referential actions

## Task 3 – Data Insertion
Inserted ten sample records into each table.

Demonstrated:
1. Duplicate primary key.
2. Missing parent record.
3. Negative quantity.
4. NULL in mandatory column.

## Task 4 – Data Modification
- Updated ABC Traders supplier phone number.
- Deleted discontinued product P110.
- Displayed records before and after modifications.
- Verified cascading deletion.

## Task 5 – MongoDB
Created reviews collection with JSON Schema validation.

Implemented:
- insertMany()
- find()
- updateOne()
- deleteOne()

## SQL Server vs MongoDB

| SQL Server | MongoDB |
|---|---|
| Relational database | Document database |
| Tables | Collections |
| Rows | Documents |
| Primary keys | _id |
| UPDATE | updateOne() |
| DELETE | deleteOne() |
| SELECT | find() |

## Why MongoDB?

Product reviews are flexible, semi-structured documents. Search activity can also contain variable event attributes, making document storage suitable.

## Conclusion
This case study demonstrates relational database normalisation, SQL constraints, CRUD operations and MongoDB document validation.
