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
someVideoMode.resolution.width = 1280
print(someVideoMode.resolution.width)

someVideoMode.frameRate = 24.0
print(someVideoMode.frameRate)

let vga = Resolution(width: 640, height: 480)
vga.width
vga.height

let hd = Resolution(width: 1920, height: 1080)

var cinema = hd
print("\(cinema.width) x \(cinema.height)")
cinema.width = 2048
print("\(cinema.width) x \(cinema.height)")
print("\(hd.width) x \(hd.height)")

enum CompassPoint {
    case north, south, east, west
}

var currentDirection: CompassPoint = .north
var oldDirection = currentDirection
currentDirection = .south
print(currentDirection)
print(oldDirection)

let tenEighty = VideoMode()
tenEighty.resolution = hd
tenEighty.interlaced = true
tenEighty.name = "1080i"
tenEighty.frameRate = 25.0

let alsoTenEighty: VideoMode = tenEighty
alsoTenEighty.frameRate = 30.0
tenEighty

if tenEighty === alsoTenEighty {
    print("Son el mismo objecto")
} else {
    print("Son diferentes")
}

