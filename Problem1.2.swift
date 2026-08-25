import Foundation
// Problem statement 1 - Generic Classes

// 1.2 Create a generic Cache<Key, Value> class with a maximum capacity. Implement an eviction strategy, either LRU (least recently used) or LFU (least frequently used).

// Implementing LRU cache.
class Cache<Key: Hashable, Value> {
    private let maxCapacity: Int
    private var cache: [Key: Value] = [:]
    private var accessOrder: [Key] = []

    init(capacity: Int) {
        self.maxCapacity = max(1, capacity)
    }

    // Get value for a key (LRU strategy).
    func get(_ key: Key) -> Value? {
        if let value = cache[key] {
            // Update access order.
            updateLRUAccess(key)
            return value
        }
        return nil
    }

    // Set value for a key (LRU strategy).
    func set(_ key: Key, value: Value) {
        // If key already exists, update it.
        if cache[key] != nil {
            cache[key] = value
            updateLRUAccess(key)
        } else {
            // If cache is at capacity, evict the least recently used item.
            if cache.count >= maxCapacity {
                evictLRU()
            }
            cache[key] = value
            accessOrder.append(key)
        }
    }

    // Update access order for LRU.
    private func updateLRUAccess(_ key: Key) {
        // Remove key from current position.
        if let index = accessOrder.firstIndex(of: key) {
            accessOrder.remove(at: index)
        }
        // Add key to the end (most recently used).
        accessOrder.append(key)
    }

    // Evict least recently used item.
    private func evictLRU() {
        if let lruKey = accessOrder.first {
            cache.removeValue(forKey: lruKey)
            accessOrder.removeFirst()
        }
    }

    // Get current cache size.
    func size() -> Int {
        return cache.count
    }

    // Check if key exists.
    func contains(_ key: Key) -> Bool {
        return cache[key] != nil
    }

    // Display cache contents.
    func display() {
        print("Cache contents: \(cache)")
        print("Cache size: \(cache.count) out of \(maxCapacity)")
    }
}

// Test input:
let lruCache = Cache<String, Int>(capacity: 3)

print("\nAdding elements to LRU cache:")
lruCache.set("a", value: 1)
lruCache.set("b", value: 2)
lruCache.set("c", value: 3)
lruCache.display()

print("\nAccessing 'a' (updates LRU order):")
if let val = lruCache.get("a") {
    print("Retrieved 'a': \(val)")
}

print("\nAdding 'd' (should evict 'b', the least recently used):")
lruCache.set("d", value: 4)
lruCache.display()

print("\nAccessing 'c':")
if let val = lruCache.get("c") {
    print("Retrieved 'c': \(val)")
}

print("\nAdding 'e' (should evict 'a', now the least recently used):")
lruCache.set("e", value: 5)
lruCache.display()

// Test Output:
/*
 Adding elements to LRU cache:
 Cache contents: ["c": 3, "b": 2, "a": 1]
 Cache size: 3 out of 3

 Accessing 'a' (updates LRU order):
 Retrieved 'a': 1

 Adding 'd' (should evict 'b', the least recently used):
 Cache contents: ["c": 3, "d": 4, "a": 1]
 Cache size: 3 out of 3

 Accessing 'c':
 Retrieved 'c': 3

 Adding 'e' (should evict 'a', now the least recently used):
 Cache contents: ["e": 5, "c": 3, "d": 4]
 Cache size: 3 out of 3
 */
