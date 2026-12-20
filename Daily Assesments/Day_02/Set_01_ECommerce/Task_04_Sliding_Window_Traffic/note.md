
# Task 4 - Sliding Window Traffic Analysis

## 1. Problem Statement

Given requests-per-minute values for 24 hours,
find the busiest continuous three-hour window
using the Sliding Window technique.

## 2. Objective

- Understand the Sliding Window pattern.
- Process continuous array elements.
- Calculate maximum window sum.
- Reduce repeated calculations.
- Understand time and space complexity.

## 3. Business Scenario

An e-commerce platform receives customer requests
throughout the day.

The infrastructure team needs to identify the
three-hour period with the highest request volume.

This helps with capacity planning and server monitoring.

## 4. Input Data

The program generates 1,440 requests-per-minute
values programmatically.

24 hours * 60 minutes = 1,440 minutes.

The window size is:

3 hours * 60 minutes = 180 minutes.

No external CSV file is required.

## 5. Algorithm Implemented

Sliding Window.

### Implementation Logic

1. Calculate the first 180-minute sum.
2. Store the initial sum as the maximum.
3. Remove the outgoing element.
4. Add the incoming element.
5. Compare the new sum with the maximum.
6. Update the maximum and starting index.
7. Continue until all windows are examined.

## 6. Important Formula

New Window Sum = Previous Window Sum
                 - Outgoing Element
                 + Incoming Element

## 7. Data Structures Used

- Python List: Stores requests-per-minute values.
- Integer variables: Maintain window sums and indices.

## 8. Important Python Concepts

- Lists
- List slicing
- sum()
- range()
- Integer division
- Modulo operator
- Functions
- Input validation
- Exception handling
- String formatting

## 9. Edge Cases

- Empty input.
- Invalid window size.
- Window larger than input.
- Negative request values.
- Non-integer request values.
- Equal maximum window sums.
- All-zero input.

## 10. Execution Instructions

Run:

python task4.py

Capture actual program output:

python task4.py | Tee-Object -FilePath output.txt

## 11. Result and Conclusion

The program analyses 24 hours of traffic data
and identifies the continuous three-hour period
with the highest total request volume.

The Sliding Window algorithm achieves O(n)
time complexity by reusing previous calculations.
