import Foundation

// Problem statement 8 - Modern Swift Generics
// 8.3. Write two versions of a function that checks whether a passed-in value equals a stored
// constant: One using some Equatable in the parameter. One using any Equatable.


let storedConstant: Int = 42

// Using `some Equatable`
func checkUsingSome(_ value: some Equatable) -> Bool {
    guard let value = value as? Int else {
        return false
    }

    return value == storedConstant
}

// Using `any Equatable`
func checkUsingAny(_ value: any Equatable) -> Bool {
    guard let value = value as? Int else {
        return false
    }

    return value == storedConstant
}

// `some Equatable` is useful when the concrete type is known but should remain hidden.
// `any Equatable` is useful when the value can be any type conforming to Equatable.

// Test Input:

print(checkUsingSome(42))       // true
print(checkUsingSome(10))       // false
print(checkUsingSome("42"))     // false

print(checkUsingAny(42))        // true
print(checkUsingAny(10))        // false
print(checkUsingAny("42"))      // false
