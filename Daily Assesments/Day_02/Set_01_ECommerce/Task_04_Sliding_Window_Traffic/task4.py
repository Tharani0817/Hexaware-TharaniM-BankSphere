
"""
Hexaware Python Training - Day 2
Set 1: E-Commerce Catalogue and Traffic Analysis
Task 4: Busiest Continuous 3-Hour Window

Algorithm: Sliding Window

Input:
1440 requests-per-minute values representing 24 hours.

Objective:
Find the continuous 180-minute window having
the highest total number of requests.
"""


def generate_traffic_data():
    """
    Generate deterministic sample traffic data.

    Each hour has a different baseline request count.
    Minute-level variations make the data more realistic.

    Returns:
        list: 1440 requests-per-minute values.
    """

    hourly_traffic = [
        120, 100, 90, 85, 80, 100,
        150, 220, 300, 350, 400, 450,
        500, 650, 700, 680, 550, 450,
        400, 350, 300, 250, 200, 150
    ]

    requests = []

    for minute in range(24 * 60):

        hour = minute // 60
        minute_variation = (minute % 10) * 2

        requests_per_minute = (
            hourly_traffic[hour] + minute_variation
        )

        requests.append(requests_per_minute)

    return requests


def validate_input(requests, window_size):
    """Validate traffic data and window size."""

    if not isinstance(requests, list):
        raise TypeError("Requests must be provided as a list.")

    if not isinstance(window_size, int) or isinstance(
        window_size, bool
    ):
        raise TypeError("Window size must be an integer.")

    if window_size <= 0:
        raise ValueError("Window size must be positive.")

    if not requests:
        raise ValueError("Traffic data cannot be empty.")

    if window_size > len(requests):
        raise ValueError(
            "Window size cannot exceed the traffic data length."
        )

    for value in requests:

        if not isinstance(value, int) or isinstance(value, bool):
            raise TypeError(
                "Every requests-per-minute value must be an integer."
            )

        if value < 0:
            raise ValueError(
                "Request counts cannot be negative."
            )


def find_busiest_window(requests, window_size):
    """
    Find the maximum-sum continuous window.

    Returns:
        tuple: (maximum_requests, start_index)
    """

    validate_input(requests, window_size)

    # Step 1: Calculate the first window sum.
    current_sum = sum(requests[:window_size])

    maximum_sum = current_sum
    best_start = 0

    # Step 2: Slide the window one position at a time.
    for end in range(window_size, len(requests)):

        # Remove the outgoing element.
        outgoing = requests[end - window_size]

        # Add the incoming element.
        incoming = requests[end]

        current_sum = current_sum - outgoing + incoming

        # Update the maximum when a larger sum is found.
        if current_sum > maximum_sum:

            maximum_sum = current_sum

            # The current window starts here.
            best_start = end - window_size + 1

    return maximum_sum, best_start


def format_time(total_minutes):
    """
    Convert minutes from midnight into HH:MM format.

    Supports 24:00 as the exclusive end of the day.
    """

    hours = total_minutes // 60
    minutes = total_minutes % 60

    return f"{hours:02d}:{minutes:02d}"


def main():
    """Execute the traffic analysis."""

    try:
        print("=" * 60)
        print("E-COMMERCE TRAFFIC ANALYSIS")
        print("=" * 60)

        # Generate 24 hours of traffic data.
        requests = generate_traffic_data()

        window_size = 3 * 60

        print(f"\nTotal minutes analysed : {len(requests)}")
        print(f"Window duration        : {window_size} minutes")
        print(f"Total hours            : {len(requests) // 60}")

        # Find the busiest continuous window.
        maximum_requests, start_index = find_busiest_window(
            requests,
            window_size
        )

        end_index = start_index + window_size

        # Convert the indices into clock times.
        start_time = format_time(start_index)
        end_time = format_time(end_index)

        average_requests = maximum_requests / window_size

        print("\nBUSIEST CONTINUOUS 3-HOUR WINDOW")
        print("-" * 45)

        print(f"Starting time          : {start_time}")
        print(f"Ending time            : {end_time}")
        print(f"Total requests         : {maximum_requests}")
        print(f"Average requests/min   : {average_requests:.2f}")

        print("\nWINDOW VERIFICATION")
        print("-" * 45)

        print(
            f"First minute value     : {requests[start_index]}"
        )

        print(
            f"Last minute value      : {requests[end_index - 1]}"
        )

        print(
            f"Number of minutes      : {end_index - start_index}"
        )

        print("\n" + "=" * 60)
        print("TASK 4 EXECUTION COMPLETED")
        print("=" * 60)

    except (ValueError, TypeError) as error:
        print(f"Error: {error}")


if __name__ == "__main__":
    main()
