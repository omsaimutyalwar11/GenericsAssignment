import Foundation

// Problem statement 4 - Generic enums
// 4.2 Define your own generic MyResult<Success, Failure: Error> enum with success(Success) and failure(Failure) cases. Add a map method that transforms the
// success value.

enum MyResult<Success, Failure: Error> {
    case success(Success)
    case failure(Failure)

    func map<T>(_ transform: (Success) -> T) -> MyResult<T, Failure> {
        switch self {
        case .success(let value):
            return .success(transform(value))
        case .failure(let error):
            return .failure(error)
        }
    }
}

enum NetworkError: Error {
    case error1
    case error2
}

// Test Input:
let successResult = MyResult<Int, NetworkError>.success(42)
let failureResult = MyResult<Int, NetworkError>.failure(.error1)

print("Success cases--------->\n")
print("successResult: \(successResult)")

//Transforming.
let doubledSuccess = successResult.map { $0 * 2 }
print("doubledSuccess: \(doubledSuccess)")

//Transforming.
let stringResult = successResult.map { "Value: \($0)" }
print("stringResult: \(stringResult)")

let result1 = MyResult<String, NetworkError>.success("hello")
print("\nresult1: \(result1)")
//Transforming.
let uppercased = result1.map { $0.uppercased() }
print("String uppercases result1: \(uppercased)")

print("\nFailure cases--------->\n")
print("failureResult: \(failureResult)")

//Transforming.
let doubledFailure = failureResult.map { $0 * 2 }
print("Failure (still has error): \(doubledFailure)")

let result2 = MyResult<String, NetworkError>.failure(.error2)
print("\nresult2: \(result2)")
//Transforming.
let transformed = result2.map { $0.count }
print("Failure transformed result2: \(transformed)")


// Test Output:
/*
 Success cases--------->
 
 successResult: success(42)
 doubledSuccess: success(84)
 stringResult: success("Value: 42")
 
 result1: success("hello")
 String uppercases result1: success("HELLO")
 
 Failure cases--------->
 
 failureResult: failure(GenericsAssignment.NetworkError.error1)
 Failure (still has error): failure(GenericsAssignment.NetworkError.error1)
 
 result2: failure(GenericsAssignment.NetworkError.error2)
 Failure transformed result2: failure(GenericsAssignment.NetworkError.error2)
 */
