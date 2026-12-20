
import csv
import time
import statistics
import random
import os


# ==========================================
# TASK 1: LINEAR SEARCH AND BINARY SEARCH
# ==========================================


# 1. LOAD ORDERS FROM CSV FILE

def load_orders(filename):

    orders = []

    try:
        with open(filename, "r", newline="") as file:

            reader = csv.DictReader(file)

            for row in reader:

                order = {
                    "orderId": int(row["orderId"]),
                    "customerId": row["customerId"],
                    "amount": float(row["amount"]),
                    "createdAt": row["createdAt"]
                }

                orders.append(order)

        print("\nCSV file loaded successfully!")
        print("Total orders loaded:", len(orders))

        return orders

    except FileNotFoundError:
        print("Error: orders.csv file not found!")
        return []

    except (ValueError, KeyError) as error:
        print("Invalid CSV data:", error)
        return []


# 2. LINEAR SEARCH

def linear_search(orders, target):

    comparisons = 0

    for i in range(len(orders)):

        comparisons += 1

        if orders[i]["orderId"] == target:

            return orders[i], comparisons

    return None, comparisons


# 3. BINARY SEARCH

def binary_search(orders, target):

    low = 0
    high = len(orders) - 1
    comparisons = 0

    while low <= high:

        mid = (low + high) // 2

        comparisons += 1

        if orders[mid]["orderId"] == target:

            return orders[mid], comparisons

        elif orders[mid]["orderId"] < target:

            low = mid + 1

        else:

            high = mid - 1

    return None, comparisons


# 4. DISPLAY SEARCH RESULT

def display_result(name, result, comparisons):

    print("\n", name)

    if result is not None:

        print("Order found!")
        print("Order Details:", result)

    else:

        print("Order not found!")

    print("Number of comparisons:", comparisons)


# 5. GENERATE 50,000 TEST RECORDS

def generate_test_orders():

    orders = []

    for order_id in range(1, 50001):

        order = {
            "orderId": order_id,
            "customerId": f"C{order_id:05d}",
            "amount": random.randint(500, 10000),
            "createdAt": "2026-12-20"
        }

        orders.append(order)

    return orders


# 6. BENCHMARK LINEAR SEARCH AND BINARY SEARCH

def benchmark_search(orders, target):

    # Linear Search Benchmark

    linear_times = []

    for _ in range(5):

        start = time.perf_counter()

        linear_result, linear_comparisons = linear_search(
            orders, target
        )

        end = time.perf_counter()

        linear_times.append(end - start)

    linear_time = statistics.median(linear_times)


    # Binary Search Benchmark

    binary_times = []

    for _ in range(5):

        start = time.perf_counter()

        binary_result, binary_comparisons = binary_search(
            orders, target
        )

        end = time.perf_counter()

        binary_times.append(end - start)

    binary_time = statistics.median(binary_times)


    # Display Benchmark Results

    print("\n========== BENCHMARK RESULTS ==========")

    print("\nTotal records:", len(orders))
    print("Target Order ID:", target)

    print("\nLINEAR SEARCH")
    print("Comparisons:", linear_comparisons)
    print("Execution Time:", linear_time, "seconds")

    print("\nBINARY SEARCH")
    print("Comparisons:", binary_comparisons)
    print("Execution Time:", binary_time, "seconds")

    print("\n========== PERFORMANCE COMPARISON ==========")

    if linear_time > binary_time:

        print("Binary Search is faster in this benchmark.")

    elif linear_time < binary_time:

        print("Linear Search is faster in this benchmark.")

    else:

        print("Both searches have similar execution times.")


# ==========================================
# MAIN PROGRAM
# ==========================================

def main():

    print("======================================")
    print("       RETAIL ORDER DESK SYSTEM")
    print("======================================")


    # Load CSV file

    orders = load_orders("orders.csv")

    if not orders:

        print("\nPlease provide a valid orders.csv file.")
        return


    # Sort records by orderId for Binary Search

    sorted_orders = sorted(
        orders,
        key=lambda order: order["orderId"]
    )


    # Search for an order

    target = int(input("\nEnter Order ID to search: "))


    # Linear Search

    linear_result, linear_comparisons = linear_search(
        orders, target
    )

    display_result(
        "LINEAR SEARCH RESULT",
        linear_result,
        linear_comparisons
    )


    # Binary Search

    binary_result, binary_comparisons = binary_search(
        sorted_orders, target
    )

    display_result(
        "BINARY SEARCH RESULT",
        binary_result,
        binary_comparisons
    )


    # Benchmark using exactly 50,000 records

    print("\nPreparing 50,000 benchmark records...")

    benchmark_orders = generate_test_orders()

    benchmark_target = 49999

    benchmark_search(
        benchmark_orders,
        benchmark_target
    )


    print("\n========== PROGRAM COMPLETED ==========")


if __name__ == "__main__":

    main()
