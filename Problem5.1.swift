import Foundation

// Problem statement 5 - Type Constraints
// 5.1 Write a generic function that finds the maximum value in an array. Constrain the type parameter to Comparable so it works for any comparable type (Int, Double, String, custom types).

func findMaximum<T: Comparable>(in array: [T]) -> T? {
    guard !array.isEmpty else { return nil }

    var currentMax = array[0]
    for value in array {
        if value > currentMax {
            currentMax = value
        }
    }
    return currentMax
}

// Custom comparable type for testing.
struct Person: Comparable {
    let name: String
    let age: Int

    static func < (lhs: Person, rhs: Person) -> Bool {
        return lhs.age < rhs.age
    }

    static func == (lhs: Person, rhs: Person) -> Bool {
        return lhs.age == rhs.age && lhs.name == rhs.name
    }
}

// Test Input:
// Test with integers.
let numbers = [9, 4, 7, 1, 3, 8, 2, 6]
print("Numbers: \(numbers)")
if let max = findMaximum(in: numbers) {
    print("Maximum: \(max)")
}

// Test with doubles.
let doubles = [3.14, 2.71, 1.41, 9.99, 5.55]
print("\nDoubles: \(doubles)")
if let max = findMaximum(in: doubles) {
    print("Maximum: \(max)")
}

// Test with strings.
let strings = ["apple", "zebra", "banana", "cherry"]
print("\nStrings: \(strings)")
if let max = findMaximum(in: strings) {
    print("Maximum: \(max)")
}

// Test with custom type (Person) - finds oldest person.
let people = [
    Person(name: "Alice", age: 30),
    Person(name: "Bob", age: 25),
    Person(name: "Charlie", age: 35),
    Person(name: "Diana", age: 28)
]
print("\nPeople: ")
for person in people {
    print("  \(person.name) - age \(person.age)")
}
if let oldest = findMaximum(in: people) {
    print("Oldest person: \(oldest.name) (age \(oldest.age))")
}

// Test Output:
/*
 Numbers: [9, 4, 7, 1, 3, 8, 2, 6]
 Maximum: 9
 
 Doubles: [3.14, 2.71, 1.41, 9.99, 5.55]
 Maximum: 9.99
 
 Strings: ["apple", "zebra", "banana", "cherry"]
 Maximum: zebra
 
 People:
 Alice - age 30
 Bob - age 25
 Charlie - age 35
 Diana - age 28
 Oldest person: Charlie (age 35)
 */
