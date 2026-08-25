import Foundation

// Problem statement 8 - Modern Swift Generics
// 8.4. Take your Container protocol from question 7.2 and mark Item as a primary associated
// type. Then write a function sum(_ c: some Container<Int>) -> Int, with no where clause.

protocol Container<Item> {
    associatedtype Item

    mutating func add(_ item: Item)
    mutating func remove(at index: Int) -> Item
    subscript(index: Int) -> Item { get }
    var count: Int { get }
}

struct IntContainer: Container {
    private var items: [Int] = []

    mutating func add(_ item: Int) {
        items.append(item)
    }

    mutating func remove(at index: Int) -> Int {
        items.remove(at: index)
    }

    subscript(index: Int) -> Int {
        items[index]
    }

    var count: Int {
        items.count
    }
}

func sum(_ c: some Container<Int>) -> Int {
    var total = 0

    for index in 0..<c.count {
        total += c[index]
    }

    return total
}

// Test Input:
var container = IntContainer()

container.add(10)
container.add(20)
container.add(30)

print("Sum - \(sum(container))")

// Test Output

/*
 Sum - 60
 */
