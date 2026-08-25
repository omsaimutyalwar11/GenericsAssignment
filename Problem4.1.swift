import Foundation

// Problem statement 4 - Generic enums
// 4.1 Define your own generic MyOptional<Wrapped> enum with two cases: some(Wrapped) and none. Add a map method that transforms the wrapped value if present.

enum MyOptional<Wrapped> {
    case some(Wrapped)
    case none

    func map<T>(_ transform: (Wrapped) -> T) -> MyOptional<T> {
        switch self {
        case .some(let value):
            return .some(transform(value))
        case .none:
            return .none
        }
    }
}

// Test Input:
let optionalNumber = MyOptional.some(5)
let optionalString = MyOptional.some("hello")
let noValue: MyOptional<Int> = .none

print("optionalNumber: \(optionalNumber)")
print("optionalString: \(optionalString)")
print("noValue: \(noValue)")
print("--------------Calling Transform map method------------------")

let doubledNumber = optionalNumber.map { $0 * 2 }
let uppercasedString = optionalString.map { $0.uppercased() }
let mappedNone = noValue.map { $0 * 3 }

print("Doubled: \(doubledNumber)")
print("Uppercased: \(uppercasedString)")
print("Mapped none: \(mappedNone)")

// Test Output:
/*
 optionalNumber: some(5)
 optionalString: some("hello")
 noValue: none
 --------------Calling Transform map method------------------
 Doubled: some(10)
 Uppercased: some("HELLO")
 Mapped none: none
 */
