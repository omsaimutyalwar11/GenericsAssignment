import Foundation

// Problem statement 6 - Type Constraints via where Clauses
// 6.2 Write a generic binary search function that returns the index of a target value in a sorted array, or nil if not found. Use a where clause to constrain the element type to Comparable.

func binarySearch<T>(_ array: [T], _ target: T) -> Int? where T: Comparable {
    var left = 0
    var right = array.count - 1

    while left <= right {
        let mid = (left + right) / 2

        if array[mid] == target {
            return mid
        } else if array[mid] < target {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }

    return nil
}

// Test Input:

// Test with integers.
let numbers = [1, 3, 5, 7, 9, 11, 13, 15, 17, 19]
print("Integer array: \(numbers)")
print("Search for 7: Index \(binarySearch(numbers, 7) ?? -1)")
print("Search for 1: Index \(binarySearch(numbers, 1) ?? -1)")
print("Search for 19: Index \(binarySearch(numbers, 19) ?? -1)")
print("Search for 10: Index \(binarySearch(numbers, 10) ?? -1) (not found)")

// Test with doubles.
let prices = [1.5, 2.5, 3.5, 4.5, 5.5, 6.5, 7.5]
print("\nDouble array: \(prices)")
print("Search for 4.5: Index \(binarySearch(prices, 4.5) ?? -1)")
print("Search for 1.5: Index \(binarySearch(prices, 1.5) ?? -1)")
print("Search for 8.5: Index \(binarySearch(prices, 8.5) ?? -1) (not found)")

// Test with strings (alphabetically sorted).
let words = ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape"]
print("\nString array: \(words)")
print("Search for 'cherry': Index \(binarySearch(words, "cherry") ?? -1)")
print("Search for 'apple': Index \(binarySearch(words, "apple") ?? -1)")
print("Search for 'mango': Index \(binarySearch(words, "mango") ?? -1) (not found)")

// Test Output:
/*
 Integer array: [1, 3, 5, 7, 9, 11, 13, 15, 17, 19]
 Search for 7: Index 3
 Search for 1: Index 0
 Search for 19: Index 9
 Search for 10: Index -1 (not found)
 
 Double array: [1.5, 2.5, 3.5, 4.5, 5.5, 6.5, 7.5]
 Search for 4.5: Index 3
 Search for 1.5: Index 0
 Search for 8.5: Index -1 (not found)
 
 String array: ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape"]
 Search for 'cherry': Index 2
 Search for 'apple': Index 0
 Search for 'mango': Index -1 (not found)
 */
