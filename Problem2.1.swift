import Foundation
// Problem statement 2 - Generic Structs

// 2.1 Design a generic Point<T> struct where T: FloatingPoint, representing a 2D point with x and y coordinates. Add a method that calculates the Euclidean distance between two points.

struct Point<T: FloatingPoint> {
    var x: T
    var y: T

    init(x: T, y: T) {
        self.x = x
        self.y = y
    }

    // Calculate Euclidean distance between this point and another point.
    func calculateEuclideanDistance(to other: Point<T>) -> T {
        let dx = self.x - other.x
        let dy = self.y - other.y
        return (dx * dx + dy * dy).squareRoot()
    }

    // Display point.
    func display() {
        print("(\(x), \(y))")
    }
}

// Test Input:
let p1 = Point(x: 0.0, y: 0.0)
let p2 = Point(x: 3.0, y: 4.0)
let p3 = Point(x: 1.5, y: 2.5)

print("Point 1: ")
p1.display()
print("Point 2: ")
p2.display()
print("Point 3: ")
p3.display()

print("\nDistance between p1 and p2:")
let dist1 = p1.calculateEuclideanDistance(to: p2)
print("Distance: \(dist1)")

print("\nDistance between p2 and p3:")
let dist2 = p2.calculateEuclideanDistance(to: p3)
print("Distance: \(dist2)")

// Test Output:
/*
 Point 1:
 (0.0, 0.0)
 Point 2:
 (3.0, 4.0)
 Point 3:
 (1.5, 2.5)
 
 Distance between p1 and p2:
 Distance: 5.0
 
 Distance between p2 and p3:
 Distance: 2.1213203435596424
 */
