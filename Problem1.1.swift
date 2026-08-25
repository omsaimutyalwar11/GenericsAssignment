import Foundation
// Problem statement 1 - Generic Classes
// 1.1 Implement a generic Pair class that can hold two values of any types. Add methods to set and retrieve both values.

class Pair<T, U> {
    private var first: T
    private var second: U

    init(first: T, second: U) {
        self.first = first
        self.second = second
    }

    // Method to set both values at once.
    func setValues(first: T, second: U) {
        self.first = first
        self.second = second
    }

    // Method to set the first value.
    func setFirst(_ value: T) {
        self.first = value
    }

    // Method to set the second value.
    func setSecond(_ value: U) {
        self.second = value
    }

    // Method to retrieve the first value.
    func getFirst() -> T {
        return self.first
    }

    // Method to retrieve the second value.
    func getSecond() -> U {
        return self.second
    }

    // Helper method to display pair contents.
    func display() {
        print("Pair: (\(first), \(second))")
    }
}

// Test Input:
let pair1 = Pair(first: 10, second: "ten")
print("pair1: ")
pair1.display()
print("First value: \(pair1.getFirst())")
print("Second value: \(pair1.getSecond())")

// Updating the values.
print("Updating pair1 values...")
pair1.setFirst(20)
pair1.setSecond("twenty")
pair1.display()

print("------------")

let pair2 = Pair(first: "ten", second: 10)
print("pair2: ")
pair2.display()
print("First value: \(pair2.getFirst())")
print("Second value: \(pair2.getSecond())")

// Updating the values.
print("Updating pair2 values...")
pair2.setFirst("twenty")
pair2.setSecond(20)
pair2.display()

// Test Output:
/*
 pair1:
 Pair: (10, ten)
 First value: 10
 Second value: ten
 Updating pair1 values...
 Pair: (20, twenty)
 ------------
 pair2:
 Pair: (ten, 10)
 First value: ten
 Second value: 10
 Updating pair2 values...
 Pair: (twenty, 20)
 **/

