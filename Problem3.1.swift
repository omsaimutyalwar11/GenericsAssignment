// Problem statement 3 - Generic Structs
// 3.1 Write a generic function printArray that takes an array of any type and prints each element.

import Foundation

func printArray<T>(_ array: [T]) {
    for element in array {
        print(element)
    }
}

// Test Input:
let numbers = [1, 2, 3, 4, 5]
let names = ["Ram", "Shyam", "Balram"]
let doubles = [1.5, 2.5, 3.5]

print("\nInteger array:")
printArray(numbers)

print("\nString array:")
printArray(names)

print("\nDouble array:")
printArray(doubles)

// Test Output:
/*
 Integer array:
 1
 2
 3
 4
 5
 
 String array:
 Ram
 Shyam
 Balram
 
 Double array:
 1.5
 2.5
 3.5
 */
