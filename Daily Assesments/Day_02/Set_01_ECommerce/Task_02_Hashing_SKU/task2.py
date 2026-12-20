
"""
Hexaware Python Training - Day 2
Set 1: E-Commerce Catalogue and Traffic Analysis
Task 2: Custom Hash Table with Chaining vs Python Dictionary

Requirements:
1. Implement custom hash table using chaining.
2. Demonstrate a collision.
3. Implement SKU lookup using Python dictionary.
4. Compare lookup time for 100,000 SKUs.
"""

from time import perf_counter


class HashTable:
    """Custom hash table using separate chaining."""

    def __init__(self, capacity=101):
        if not isinstance(capacity, int) or capacity <= 0:
            raise ValueError("Capacity must be a positive integer.")

        self.capacity = capacity

        # Each bucket is a list to support chaining.
        self.buckets = [[] for _ in range(capacity)]

        self.size = 0

    def _hash(self, key):
        """Generate a deterministic bucket index."""

        if not isinstance(key, str):
            raise TypeError("SKU must be a string.")

        hash_value = 0

        for character in key:
            hash_value = (
                hash_value * 31 + ord(character)
            ) % self.capacity

        return hash_value

    def insert(self, key, value):
        """Insert or update a key-value pair."""

        if not isinstance(key, str) or not key.strip():
            raise ValueError("SKU cannot be empty.")

        index = self._hash(key)

        # Check whether the key already exists.
        for position, (existing_key, _) in enumerate(
            self.buckets[index]
        ):
            if existing_key == key:
                self.buckets[index][position] = (key, value)
                return

        # Add new key-value pair to the bucket.
        self.buckets[index].append((key, value))
        self.size += 1

    def search(self, key):
        """Search for a key and return its value."""

        if not isinstance(key, str):
            raise TypeError("SKU must be a string.")

        index = self._hash(key)

        # Search inside the selected bucket.
        for existing_key, value in self.buckets[index]:
            if existing_key == key:
                return value

        return None

    def __len__(self):
        return self.size


def find_collision():
    """
    Find two different keys that map to the same bucket
    in a small hash table.
    """

    small_table = HashTable(capacity=5)

    seen = {}

    for number in range(1000):
        sku = f"SKU-COLLISION-{number:03d}"

        index = small_table._hash(sku)

        if index in seen:
            return small_table, seen[index], sku, index

        seen[index] = sku

    raise RuntimeError("Could not find a collision.")


def demonstrate_collision():
    """Demonstrate separate chaining."""

    print("\n" + "=" * 60)
    print("COLLISION DEMONSTRATION")
    print("=" * 60)

    table, first_sku, second_sku, index = find_collision()

    table.insert(first_sku, "Laptop")
    table.insert(second_sku, "Mobile")

    print(f"Hash table capacity : {table.capacity}")
    print(f"First SKU           : {first_sku}")
    print(f"Second SKU          : {second_sku}")
    print(f"Common bucket index : {index}")

    print("\nBucket contents:")

    for key, value in table.buckets[index]:
        print(f"{key} -> {value}")

    print("\nSearching colliding SKUs:")

    print(f"{first_sku} : {table.search(first_sku)}")
    print(f"{second_sku} : {table.search(second_sku)}")

    print("\nBoth products are preserved using chaining.")


def generate_sku_data(count):
    """Generate SKU keys and corresponding product names."""

    if not isinstance(count, int) or count < 0:
        raise ValueError("Count must be a non-negative integer.")

    products = {}

    for number in range(count):
        sku = f"SKU{number:06d}"
        products[sku] = f"Product-{number:06d}"

    return products


def benchmark_lookup():
    """Compare custom hash table and dictionary lookup times."""

    print("\n" + "=" * 60)
    print("LOOKUP PERFORMANCE COMPARISON")
    print("=" * 60)

    number_of_skus = 100_000

    # Generate 100,000 identical records for both structures.
    products = generate_sku_data(number_of_skus)

    # Custom hash table.
    custom_table = HashTable(capacity=200_003)

    for sku, product in products.items():
        custom_table.insert(sku, product)

    # Built-in Python dictionary.
    python_map = dict(products)

    # Use the same lookup keys for both structures.
    lookup_keys = list(products.keys())

    # Custom hash table benchmark.
    start_time = perf_counter()

    for sku in lookup_keys:
        custom_table.search(sku)

    custom_time = perf_counter() - start_time

    # Python dictionary benchmark.
    start_time = perf_counter()

    for sku in lookup_keys:
        python_map.get(sku)

    dictionary_time = perf_counter() - start_time

    # Verify lookup correctness.
    sample_sku = "SKU050000"

    custom_result = custom_table.search(sample_sku)
    dictionary_result = python_map.get(sample_sku)

    print(f"Total SKUs             : {number_of_skus}")
    print(f"Custom table entries   : {len(custom_table)}")
    print(f"Dictionary entries     : {len(python_map)}")

    print("\nSample lookup verification:")
    print(f"Custom hash table      : {custom_result}")
    print(f"Python dictionary      : {dictionary_result}")

    print("\nLookup benchmark:")

    print(f"Custom hash table time : {custom_time:.6f} seconds")
    print(f"Python dict time       : {dictionary_time:.6f} seconds")

    if dictionary_time > 0:
        speed_ratio = custom_time / dictionary_time

        print(f"\nCustom / Dictionary time ratio: {speed_ratio:.2f}x")

        if custom_time > dictionary_time:
            print("Python dictionary was faster in this run.")
        elif dictionary_time > custom_time:
            print("Custom hash table was faster in this run.")
        else:
            print("Both lookup times were approximately equal.")

    print("\nNote: Benchmark results depend on hardware,")
    print("Python version and system load.")


def main():
    """Run all Task 2 demonstrations."""

    try:
        demonstrate_collision()
        benchmark_lookup()

        print("\n" + "=" * 60)
        print("TASK 2 EXECUTION COMPLETED")
        print("=" * 60)

    except (ValueError, TypeError, RuntimeError) as error:
        print(f"Error: {error}")


if __name__ == "__main__":
    main()
