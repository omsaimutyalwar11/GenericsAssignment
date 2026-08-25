import Foundation

// Problem statement 5 - Type Constraints
// 5.2 Write a generic function that computes the dot product of two arrays. Constrain the type parameter to Numeric. The function should crash cleanly (with precondition) if the arrays are different lengths.

func dotProduct<T: Numeric>(_ arr1: [T], _ arr2: [T]) -> T {
    precondition(arr1.count == arr2.count, "Dot product requires arrays of equal length.")

    var result = T.zero
    for i in 0..<arr1.count {
        result = result + (arr1[i] * arr2[i])
    }
    return result
}

// Test Input:

let a = [1, 2, 3]
let b = [4, 5, 6]
print("a: \(a)")
print("b: \(b)")
print("Dot product: \(dotProduct(a, b))")

let doublesA = [1.5, 2.0, 3.5]
let doublesB = [2.0, 1.5, 4.0]
print("doublesA: \(doublesA)")
print("doublesB: \(doublesB)")
print("Double dot product: \(dotProduct(doublesA, doublesB))")

// Uncomment to test the crash condition:
// let mismatch = dotProduct([1, 2], [3])

// Test Output:
/*
 a: [1, 2, 3]
 b: [4, 5, 6]
 Dot product: 32
 doublesA: [1.5, 2.0, 3.5]
 doublesB: [2.0, 1.5, 4.0]
 Double dot product: 20.0
 GenericsAssignment/main.swift:7: Precondition failed: Dot product requires arrays of equal length.
 */
