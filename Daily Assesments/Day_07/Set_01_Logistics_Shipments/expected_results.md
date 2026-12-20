
# Set 01 – Logistics Expected Results

| Query | Expected Result |
|---|---|
| Q1 | Shipments delayed by more than two days with carrier and customer details |
| Q2 | Hubs with no outbound shipments |
| Q3 | Employee and supervisor pairs |
| Q4 | All hubs and shipment origins, including unmatched rows |
| Q5 | Customers who shipped to every hub |
| Q6 | Carriers whose average delay exceeds the overall average |
| Q7 | Shipments costing more than all shipments originating from Hub 1 |
| Q8 | Customers with delivered shipments |
| Q9 | Customers with at least one shipment using JOIN |
| Q10 | Carriers whose average delay exceeds overall average using JOIN |
| Nested query | Second-highest distinct shipping cost per hub |

## MongoDB Results

1. Shipment documents with associated delivery events.
2. Customer documents with their shipment arrays.
3. Carrier documents with average delay statistics.

## Join Selection

- INNER JOIN: Matching records only.
- LEFT JOIN: Preserve every record from the left table.
- FULL OUTER JOIN: Preserve matching and unmatched records from both tables.
- SELF JOIN: Relate records within the same table.

## Embedding vs Lookup

Embedding is preferable for tightly related data read together frequently.

$lookup is preferable for separately managed, reusable relationships.
