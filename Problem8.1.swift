import Foundation

// Problem statement 8 - Modern Swift Generics
// 8.1 Write a function makeSequence(from:) that returns numbers from 1 to n. The return type
// must use some Sequence<Int>, not a concrete type like [Int] or Range<Int>.

func makeSequence(from n: Int) -> some Sequence<Int> {
    1...n
}

// Test Input:
let numbers = makeSequence(from: 5)

for number in numbers {
    print(number)
}

// Test Output:
/*
 1
 2
 3
 4
 5
 */
