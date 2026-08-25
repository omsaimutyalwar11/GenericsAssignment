// Problem statement 3 - Generic Structs
// 3.2 Write a generic function mergeSort that sorts an array of any comparable type using the merge sort algorithm.
import Foundation

func mergeSort<T: Comparable>(_ array: [T]) -> [T] {
    guard array.count > 1 else { return array }

    let middle = array.count / 2
    let left = Array(array[..<middle])
    let right = Array(array[middle...])

    let sortedLeft = mergeSort(left)
    let sortedRight = mergeSort(right)

    return merge(left: sortedLeft, right: sortedRight)
}

private func merge<T: Comparable>(left: [T], right: [T]) -> [T] {
    var merged: [T] = []
    var leftIndex = 0
    var rightIndex = 0

    while leftIndex < left.count && rightIndex < right.count {
        if left[leftIndex] <= right[rightIndex] {
            merged.append(left[leftIndex])
            leftIndex += 1
        } else {
            merged.append(right[rightIndex])
            rightIndex += 1
        }
    }

    while leftIndex < left.count {
        merged.append(left[leftIndex])
        leftIndex += 1
    }

    while rightIndex < right.count {
        merged.append(right[rightIndex])
        rightIndex += 1
    }

    return merged
}

// Test Input:
let numbers = [9, 4, 7, 1, 3, 8, 2, 6]
let strings = ["banana", "apple", "orange", "grape"]

print("Original numbers: \(numbers)")
print("Sorted numbers: \(mergeSort(numbers))")

print("\nOriginal strings: \(strings)")
print("Sorted strings: \(mergeSort(strings))")

// Test Ouput:
/*
 Original numbers: [9, 4, 7, 1, 3, 8, 2, 6]
 Sorted numbers: [1, 2, 3, 4, 6, 7, 8, 9]
 
 Original strings: ["banana", "apple", "orange", "grape"]
 Sorted strings: ["apple", "banana", "grape", "orange"]
 */
