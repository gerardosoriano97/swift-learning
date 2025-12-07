import UIKit

//Struct vs Class

struct SomeStruct {
    // definicion de la estructura aqui
}

class SomeClass {
    // defincion de la clase aqui
}

struct Resolution {
    var width: Int = 0
    var height: Int = 0
}

class VideoMode {
    var resolution = Resolution()
    var interlaced: Bool = false
    var frameRate: Double = 0.0
    var name: String?
}

let someResolution = Resolution()
let someVideoMode = VideoMode()

print(someResolution.width)


