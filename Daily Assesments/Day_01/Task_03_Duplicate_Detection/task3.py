
import csv
from datetime import datetime
from decimal import Decimal, InvalidOperation


# ==========================================
# TASK 3: HASH-BASED DUPLICATE DETECTION
# RETAIL ORDER DESK
# ==========================================


# 1. LOAD ORDERS FROM CSV

def load_orders(filename):

    orders = []

    try:

        with open(filename, "r", newline="") as file:

            reader = csv.DictReader(file)

            for row in reader:

                order = {
                    "orderId": int(row["orderId"]),
                    "customerId": row["customerId"],
                    "amount": Decimal(row["amount"]),
                    "createdAt": row["createdAt"]
                }

                orders.append(order)

        print("Orders loaded successfully!")
        print("Total orders:", len(orders))

        return orders

    except FileNotFoundError:

        print("Error: CSV file not found!")
        return []

    except (ValueError, KeyError, InvalidOperation) as error:

        print("Invalid CSV data:", error)
        return []


# 2. EXTRACT THE MINUTE FROM TIMESTAMP

def extract_minute(timestamp):

    date_time = datetime.fromisoformat(timestamp)

    # Remove seconds and microseconds

    minute = date_time.replace(
        second=0,
        microsecond=0
    )

    return minute


# 3. DETECT DUPLICATE ORDERS USING SET

def detect_duplicates(orders):

    seen = set()

    duplicates = []

    for order in orders:

        customer_id = order["customerId"]

        amount = order["amount"]

        created_at = order["createdAt"]

        minute = extract_minute(created_at)

        # Create unique combination

        key = (
            customer_id,
            amount,
            minute
        )

        # Check whether combination already exists

        if key in seen:

            duplicates.append(order)

        else:

            seen.add(key)

    return duplicates


# 4. DISPLAY DUPLICATE ORDERS

def display_duplicates(duplicates):

    print("\n========== DUPLICATE ORDERS ==========")

    if not duplicates:

        print("No duplicate orders found!")

    else:

        print("Total duplicate orders:", len(duplicates))

        for order in duplicates:

            print("\nDuplicate Order Found")

            print("Order ID:", order["orderId"])

            print("Customer ID:", order["customerId"])

            print("Amount:", order["amount"])

            print("Created At:", order["createdAt"])


# 5. MAIN PROGRAM

def main():

    print("======================================")

    print("    RETAIL ORDER DUPLICATE DETECTOR")

    print("======================================")


    # Load CSV

    orders = load_orders("orders.csv")

    if not orders:

        return


    # Detect duplicates

    duplicates = detect_duplicates(orders)


    # Display results

    display_duplicates(duplicates)


    print("\n========== COMPLEXITY ANALYSIS ==========")

    print("Average Time Complexity: O(n)")

    print("Space Complexity: O(n)")

    print("Data Structure Used: Python Set")


    print("\n========== TASK 3 COMPLETED ==========")


if __name__ == "__main__":

    main()
