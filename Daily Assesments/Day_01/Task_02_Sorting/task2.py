
import csv
import random
import time
import statistics


# ==========================================
# TASK 2: SORTING ALGORITHMS
# RETAIL ORDER DESK
# ==========================================


# 1. LOAD ORDERS FROM CSV


def load_orders(filename):

    orders = []

    try:
        with open(
            filename,
            "r",
            newline="",
            encoding="utf-8-sig"
        ) as file:

            reader = csv.DictReader(file)

            # Clean CSV column names
            reader.fieldnames = [
                name.strip() for name in reader.fieldnames
            ]

            required_columns = {
                "orderId",
                "customerId",
                "amount",
                "createdAt"
            }

            if not required_columns.issubset(reader.fieldnames):
                raise ValueError(
                    f"Missing columns. Found: {reader.fieldnames}"
                )

            for row in reader:

                orders.append({
                    "orderId": int(row["orderId"].strip()),
                    "customerId": row["customerId"].strip(),
                    "amount": float(row["amount"].strip()),
                    "createdAt": row["createdAt"].strip()
                })

        print("Orders loaded successfully!")
        print("Total orders:", len(orders))

        return orders

    except FileNotFoundError:
        print("Error: CSV file not found!")
        return []

    except (ValueError, KeyError, AttributeError) as error:
        print("Invalid CSV data:", error)
        return []


# 2. BUBBLE SORT - O(n^2)

def bubble_sort(orders):

    arr = orders.copy()
    n = len(arr)

    for i in range(n):

        swapped = False

        for j in range(0, n - i - 1):

            if arr[j]["amount"] < arr[j + 1]["amount"]:

                arr[j], arr[j + 1] = arr[j + 1], arr[j]

                swapped = True

        if not swapped:
            break

    return arr


# 3. BUBBLE SORT WITH FIRST THREE PASS TRACE

def bubble_sort_trace(orders):

    arr = orders.copy()
    n = len(arr)

    print("\n========== BUBBLE SORT TRACE ==========")

    for i in range(n):

        swapped = False

        for j in range(0, n - i - 1):

            if arr[j]["amount"] < arr[j + 1]["amount"]:

                arr[j], arr[j + 1] = arr[j + 1], arr[j]

                swapped = True

        if i < 3:

            amounts = [order["amount"] for order in arr]

            print("Pass", i + 1, ":", amounts)

        if not swapped:
            break

    return arr


# 4. MERGE SORT - O(n log n)

def merge_sort(orders):

    if len(orders) <= 1:
        return orders.copy()

    mid = len(orders) // 2

    left = merge_sort(orders[:mid])

    right = merge_sort(orders[mid:])

    return merge(left, right)


# 5. MERGE TWO SORTED ARRAYS

def merge(left, right):

    result = []

    i = 0
    j = 0

    while i < len(left) and j < len(right):

        if left[i]["amount"] >= right[j]["amount"]:

            result.append(left[i])
            i += 1

        else:

            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result


# 6. BUILT-IN SORT

def builtin_sort(orders):

    return sorted(
        orders,
        key=lambda order: order["amount"],
        reverse=True
    )


# 7. DISPLAY SORTED ORDERS

def display_orders(title, orders):

    print("\n==========", title, "==========")

    for order in orders[:10]:

        print(
            "Order ID:", order["orderId"],
            "| Amount:", order["amount"]
        )


# 8. GENERATE 10,000 TEST ORDERS

def generate_test_orders():

    orders = []

    for i in range(1, 10001):

        orders.append({
            "orderId": i,
            "customerId": f"C{i:05d}",
            "amount": random.randint(500, 50000),
            "createdAt": "2026-12-20"
        })

    return orders


# 9. BENCHMARK SORTING ALGORITHMS

def benchmark_sorting(orders):

    bubble_times = []
    merge_times = []
    builtin_times = []

    print("\n========== BENCHMARKING ==========")

    # Run each algorithm five times

    for _ in range(5):

        # Bubble Sort

        start = time.perf_counter()

        bubble_result = bubble_sort(orders)

        end = time.perf_counter()

        bubble_times.append(end - start)


        # Merge Sort

        start = time.perf_counter()

        merge_result = merge_sort(orders)

        end = time.perf_counter()

        merge_times.append(end - start)


        # Built-in Sort

        start = time.perf_counter()

        builtin_result = builtin_sort(orders)

        end = time.perf_counter()

        builtin_times.append(end - start)


    # Median execution time

    bubble_time = statistics.median(bubble_times)

    merge_time = statistics.median(merge_times)

    builtin_time = statistics.median(builtin_times)


    print("\n========== PERFORMANCE RESULTS ==========")

    print("Number of records:", len(orders))

    print("\nBubble Sort:", bubble_time, "seconds")

    print("Merge Sort:", merge_time, "seconds")

    print("Built-in Sort:", builtin_time, "seconds")


    # Verify that all algorithms give the same result

    bubble_amounts = [
        order["amount"] for order in bubble_result
    ]

    merge_amounts = [
        order["amount"] for order in merge_result
    ]

    builtin_amounts = [
        order["amount"] for order in builtin_result
    ]

    print("\n========== RESULT VALIDATION ==========")

    print(
        "Bubble Sort correct:",
        bubble_amounts == builtin_amounts
    )

    print(
        "Merge Sort correct:",
        merge_amounts == builtin_amounts
    )


# ==========================================
# MAIN PROGRAM
# ==========================================

def main():

    print("======================================")
    print("       RETAIL ORDER SORTING SYSTEM")
    print("======================================")


    # Load actual CSV data

    orders = load_orders("orders.csv")

    if not orders:
        return


    # Show first three Bubble Sort passes

    bubble_result = bubble_sort_trace(orders)


    # Merge Sort

    merge_result = merge_sort(orders)


    # Built-in Sort

    builtin_result = builtin_sort(orders)


    # Display results

    display_orders("BUBBLE SORT RESULT", bubble_result)

    display_orders("MERGE SORT RESULT", merge_result)

    display_orders("BUILT-IN SORT RESULT", builtin_result)


    # Generate exactly 10,000 records for benchmarking

    print("\nGenerating 10,000 test orders...")

    test_orders = generate_test_orders()


    # Benchmark all three algorithms

    benchmark_sorting(test_orders)


    print("\n========== TASK 2 COMPLETED ==========")


if __name__ == "__main__":

    main()
