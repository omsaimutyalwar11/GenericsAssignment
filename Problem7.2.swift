import Foundation

// Problem statement 7 - Protocols with Associated Types
// 7.2 Define a protocol Container with an associated type Item. It should support adding an item,
// removing an item at an index, retrieving an item via subscript, and reporting its count. Implement
// it for at least one concrete type.

protocol Container {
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

// Test Input:
var container = IntContainer()

container.add(10)
container.add(20)
container.add(30)

print("container count :- \(container.count)")
print("Element at index 1: \(container[1])")

let removedItem = container.remove(at: 1)
print("removedItem at index 1: \(removedItem)")

print("container count :- \(container.count)")
print("Element at index 0: \(container[0])")

// Test Output:
/*
 container count :- 3
 Element at index 1: 20
 removedItem at index 1: 20
 container count :- 2
 Element at index 0: 10
 */
