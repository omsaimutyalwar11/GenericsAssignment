import Foundation

// Problem statement 7 - Protocols with Associated Types
// 7.1 Define a protocol Displayable with an associated type Value and a method display(_ value: Value). Implement it for at least two concrete types.

protocol Displayable {
    associatedtype Value

    func display(_ value: Value) -> Value
}

// Int type.
struct cars: Displayable {
    func display(_ value: String) -> String {
        return "Car: \(value)"
    }
}

// String type.
struct age: Displayable {
    func display(_ value: Int) -> Int {
        return value
    }
}

// Test Input:

let car = cars()
let carName = "Toyota"
let displayedCar = car.display(carName)
print("displayedCar - \(displayedCar)")

let ageInstance = age()
let ageValue = 25
let displayedAge = ageInstance.display(ageValue)
print("displayedAge - \(displayedAge)")

// Test Output:

/*
 displayedCar - Car: Toyota
 displayedAge - 25
 */
