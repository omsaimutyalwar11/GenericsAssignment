import Foundation

// Problem statement 8 - Modern Swift Generics
// 8.2 Model a small zoo. Define an Animal protocol with a describe() method. Create three
// conforming types (Dog, Cat, Bird). Store all three in a single array using [any Animal], and
// loop over them printing each animal's description.

protocol Animal {
    func describe()
}

struct Dog: Animal {
    func describe() {
        print("I am a Dog")
    }
}

struct Cat: Animal {
    func describe() {
        print("I am a Cat")
    }
}

struct Bird: Animal {
    func describe() {
        print("I am a Bird")
    }
}

// Test Input:

let animals: [any Animal] = [Dog(), Cat(), Bird()]

for animal in animals {
    animal.describe()
}

// Test Output:
/*
 I am a Dog
 I am a Cat
 I am a Bird
 */
