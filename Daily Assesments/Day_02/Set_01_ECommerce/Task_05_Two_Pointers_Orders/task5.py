
"""
Hexaware Python Training - Day 2
Set 1: E-Commerce Catalogue and Traffic Analysis
Task 5: Two Pointers - Gift Card Pair Finder

Objective:
Find all unique pairs in a sorted list whose sum
equals the given gift-card value.

Algorithm:
Two Pointers
"""


def validate_input(order_values, target):
    """Validate the input list and target value."""

    if not isinstance(order_values, list):
        raise TypeError("Order values must be provided as a list.")

    if not isinstance(target, (int, float)) or isinstance(
        target, bool
    ):
        raise TypeError("Target must be a valid number.")

    for value in order_values:

        if not isinstance(value, (int, float)) or isinstance(
            value, bool
        ):
            raise TypeError("All order values must be numeric.")

        if value < 0:
            raise ValueError("Order values cannot be negative.")

    # Two Pointers requires sorted input.
    if any(
        order_values[i] > order_values[i + 1]
        for i in range(len(order_values) - 1)
    ):
        raise ValueError(
            "Order values must be sorted in ascending order."
        )


def find_gift_card_pairs(order_values, target):
    """
    Find all unique value pairs adding up to target.

    The input list must already be sorted.

    Returns:
        list: All unique matching value pairs.
    """

    validate_input(order_values, target)

    pairs = []

    # Initialise the two pointers.
    left = 0
    right = len(order_values) - 1

    while left < right:

        current_sum = (
            order_values[left] + order_values[right]
        )

        if current_sum == target:

            # Store the matching pair.
            pairs.append(
                (order_values[left], order_values[right])
            )

            # Move both pointers.
            left += 1
            right -= 1

            # Skip duplicate values on the left.
            while (
                left < right
                and order_values[left] == order_values[left - 1]
            ):
                left += 1

            # Skip duplicate values on the right.
            while (
                left < right
                and order_values[right] == order_values[right + 1]
            ):
                right -= 1

        elif current_sum < target:

            # Sum is too small.
            # Increase the left value.
            left += 1

        else:

            # Sum is too large.
            # Decrease the right value.
            right -= 1

    return pairs


def display_results(order_values, target, pairs):
    """Display the input and matching gift-card pairs."""

    print("\nORDER VALUE ANALYSIS")
    print("-" * 45)

    print(f"Order values : {order_values}")
    print(f"Gift card    : {target}")

    print("\nMATCHING PAIRS")
    print("-" * 45)

    if not pairs:
        print("No matching pairs found.")

    else:

        for first, second in pairs:
            print(
                f"{first} + {second} = {target}"
            )

    print(f"\nTotal unique pairs found: {len(pairs)}")


def main():
    """Execute the gift-card pair finder."""

    try:
        print("=" * 60)
        print("E-COMMERCE GIFT CARD PAIR FINDER")
        print("=" * 60)

        # Sample sorted order values.
        order_values = [
            100, 200, 300, 400, 500,
            600, 700, 800, 900
        ]

        target = 1000

        # Find matching pairs.
        pairs = find_gift_card_pairs(
            order_values,
            target
        )

        # Display results.
        display_results(
            order_values,
            target,
            pairs
        )

        # Additional duplicate demonstration.
        print("\nDUPLICATE VALUE TEST")
        print("-" * 45)

        duplicate_values = [
            10, 20, 20, 30, 40, 40, 60, 80, 90, 90
        ]

        duplicate_target = 100

        duplicate_pairs = find_gift_card_pairs(
            duplicate_values,
            duplicate_target
        )

        display_results(
            duplicate_values,
            duplicate_target,
            duplicate_pairs
        )

        print("\n" + "=" * 60)
        print("TASK 5 EXECUTION COMPLETED")
        print("=" * 60)

    except (ValueError, TypeError) as error:
        print(f"Error: {error}")


if __name__ == "__main__":
    main()
