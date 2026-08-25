import Foundation

// Problem statement 6 - Type Constraints via where Clauses
// 6.1 Write a generic function that checks whether an array contains a specific element. Use a where clause to constrain the element type to Equatable.

func contains<T>(_ array: [T], _ element: T) -> Bool where T: Equatable {
    for item in array {
        if item == element {
            return true
        }
    }
    return false
}

// Test Input:

// Test with integers.
let numbers = [1, 2, 3, 4, 5]
print("Array: \(numbers)")
print("Contains 3: \(contains(numbers, 3))")
print("Contains 10: \(contains(numbers, 10))")

// Test with strings.
let fruits = ["apple", "banana", "orange", "grape"]
print("\nArray: \(fruits)")
print("Contains 'banana': \(contains(fruits, "banana"))")
print("Contains 'mango': \(contains(fruits, "mango"))")

// Test with doubles.
let prices = [1.99, 5.50, 3.25, 9.99]
print("\nArray: \(prices)")
print("Contains 5.50: \(contains(prices, 5.50))")
print("Contains 7.99: \(contains(prices, 7.99))")

// Test with boolean.
let flags = [true, false, true]
print("\nArray: \(flags)")
print("Contains true: \(contains(flags, true))")
print("Contains false: \(contains(flags, false))")

// Test Output:
/*
 Array: [1, 2, 3, 4, 5]
 Contains 3: true
 Contains 10: false
 
 Array: ["apple", "banana", "orange", "grape"]
 Contains 'banana': true
 Contains 'mango': false
 
 Array: [1.99, 5.5, 3.25, 9.99]
 Contains 5.50: true
 Contains 7.99: false
 
 Array: [true, false, true]
 Contains true: true
 Contains false: true
 */
