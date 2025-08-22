import UIKit

class A {
    var prop1: Int
    let prop2: Int
    init(prop1: Int, prop2: Int) {
        self.prop1 = prop1
        self.prop2 = prop2
    }
}

let classA = A(prop1: 1, prop2: 2)
classA.prop1 = 3  // dereferencing
print(classA.prop1)
//instanceA.prop2 = 3


struct B {
    var prop1: Int
    let prop2: Int
}

let structB = B(prop1: 1, prop2: 2)
//structB.prop1 = 3

var structB1 = B(prop1: 1, prop2: 2)
structB1.prop1 = 3
//structB1.prop2 = 3


// Helper to check if storage is shared
func printStorageInfo<T>(_ array: Array<T>, name: String) {
    array.withUnsafeBufferPointer { buffer in
        print("\(name) storage address:", buffer.baseAddress)
    }
}

var a = [1, 2, 3]
var b = a   // copy, but no actual duplication yet (both share the same storage)

// At this point, 'a' and 'b' are logically copies, but they share the same storage.
print("Initially:")
printStorageInfo(a, name: "a")
printStorageInfo(b, name: "b")

// Now mutate 'b'
b.append(4)

print("\nAfter mutating b:")
printStorageInfo(a, name: "a")
printStorageInfo(b, name: "b")
print("a =", a) // [1, 2, 3]
print("b =", b) // [1, 2, 3, 4]
