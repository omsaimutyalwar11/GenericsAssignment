// Problem statement 2 - Generic Structs

// 2.2 Implement a generic LinkedList<Element> struct that supports inserting, deleting, and searching for elements. Searching should work for any element type.

// Node class for LinkedList.
private class Node<Element> {
    var value: Element
    var next: Node<Element>?

    init(value: Element) {
        self.value = value
        self.next = nil
    }
}

struct LinkedList<Element: Equatable> {
    private var head: Node<Element>?

    // Check if the linked list is empty.
    var isEmpty: Bool {
        return head == nil
    }

    // Get the count of elements in the linked list.
    var count: Int {
        var current = head
        var count = 0
        while current != nil {
            count += 1
            current = current?.next
        }
        return count
    }

    // Insert element at the beginning.
    mutating func insertAtBeginning(_ value: Element) {
        let newNode = Node(value: value)
        newNode.next = head
        head = newNode
    }

    // Insert element at the end.
    mutating func insertAtEnd(_ value: Element) {
        let newNode = Node(value: value)

        if head == nil {
            head = newNode
            return
        }

        var current = head
        while current?.next != nil {
            current = current?.next
        }
        current?.next = newNode
    }

    // Insert element at a specific index
    mutating func insert(_ value: Element, at index: Int) {
        guard index >= 0 else { return }

        if index == 0 {
            insertAtBeginning(value)
            return
        }

        let newNode = Node(value: value)
        var current = head
        var position = 0

        while current != nil && position < index - 1 {
            current = current?.next
            position += 1
        }

        if position == index - 1 {
            newNode.next = current?.next
            current?.next = newNode
        }
    }

    // Delete the first occurrence of an element.
    mutating func delete(_ value: Element) {
        if head?.value == value {
            head = head?.next
            return
        }

        var current = head
        while current?.next != nil {
            if current?.next?.value == value {
                current?.next = current?.next?.next
                return
            }
            current = current?.next
        }
    }

    // Delete element at a specific index.
    mutating func deleteAt(index: Int) {
        guard index >= 0, head != nil else { return }

        if index == 0 {
            head = head?.next
            return
        }

        var current = head
        var position = 0

        while current != nil && position < index - 1 {
            current = current?.next
            position += 1
        }

        if position == index - 1 {
            current?.next = current?.next?.next
        }
    }

    // Search for an element (returns true if found).
    func search(_ value: Element) -> Bool {
        var current = head
        while current != nil {
            if current?.value == value {
                return true
            }
            current = current?.next
        }
        return false
    }

    // Display all elements
    func display() {
        var current = head
        var elements: [String] = []

        while current != nil {
            elements.append(String(describing: current!.value))
            current = current?.next
        }

        if elements.isEmpty {
            print("LinkedList: []")
        } else {
            print("LinkedList: [\(elements.joined(separator: " -> "))]")
        }
    }
}

// Test Input:
var intList = LinkedList<Int>()

print("Inserting elements at the end:")
intList.insertAtEnd(10)
intList.insertAtEnd(20)
intList.insertAtEnd(30)
intList.insertAtEnd(40)
intList.display()

print("\nInserting at beginning:")
intList.insertAtBeginning(5)
intList.display()

print("\nInserting 15 at specific index (index 2):")
intList.insert(15, at: 2)
intList.display()

print("\nLinkedList count: \(intList.count)")

print("\nSearching for element 20:")
let found20 = intList.search(20)
print("Found 20: \(found20)")

print("\nSearching for element 99:")
let found99 = intList.search(99)
print("Found 99: \(found99)")

print("\nDeleting element 15:")
intList.delete(15)
intList.display()

print("\nDeleting element at index 0:")
intList.deleteAt(index: 0)
intList.display()

// Test Output:
/*
 Inserting elements at the end:
 LinkedList: [10 -> 20 -> 30 -> 40]
 
 Inserting at beginning:
 LinkedList: [5 -> 10 -> 20 -> 30 -> 40]
 
 Inserting 15 at specific index (index 2):
 LinkedList: [5 -> 10 -> 15 -> 20 -> 30 -> 40]
 
 LinkedList count: 6
 
 Searching for element 20:
 Found 20: true
 
 Searching for element 99:
 Found 99: false
 
 Deleting element 15:
 LinkedList: [5 -> 10 -> 20 -> 30 -> 40]
 
 Deleting element at index 0:
 LinkedList: [10 -> 20 -> 30 -> 40]
 */
