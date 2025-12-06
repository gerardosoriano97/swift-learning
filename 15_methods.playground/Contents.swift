import UIKit

class Counter {
    var count: Int = 0
    
    func increment() {
        self.count += 1
    }
    
    func increment(by amount: Int) {
        self.count += amount
    }
    
    func reset() {
        self.count = 0
    }
}

let counter = Counter()
counter.increment()
counter.increment(by: 8)
counter.reset()

struct Point {
    var x: Double = 0.0, y: Double = 0.0
    
    func isTotRight(of x: Double) -> Bool {
        return self.x > x
    }
    
    mutating func moveBy(x deltaX: Double, y deltaY: Double) {
        //self.x += deltaX
        //self.y += deltaY
        self =  Point(x: x + deltaX, y: y + deltaY)
    }
}

var somePoint = Point(x: 4.0, y: 2.0)
somePoint.isTotRight(of: 3.0)
somePoint.isTotRight(of: 54.0)

somePoint.moveBy(x: 10.0, y: 20.0)

enum DifferentStateSwitch {
    case off, low, high
    
    mutating func next() {
        switch self {
        case .off:
            self = .low
        case .low:
            self = .high
        case .high:
            self = .off
        }
    }
}

var controllerStatus = DifferentStateSwitch.off
controllerStatus.next()
controllerStatus.next()

class SomeClass {
    class func someMethod() {
        print("Hola")
    }
}

SomeClass.someMethod()

struct LevelTracker {
    nonisolated(unsafe) static var highestUnlockedLevel: Int = 1
    
    var currentLevel: Int = 1
    
    static func unlock(_ level: Int) {
        if level > highestUnlockedLevel {
            highestUnlockedLevel = level
        }
    }
    
    static func isUnlocked(_ level: Int) -> Bool {
        return level <= highestUnlockedLevel
    }
    
    mutating func advance(to level: Int) -> Bool{
        if LevelTracker.isUnlocked(level) {
            currentLevel = level
            return true
        } else {
            return false
        }
    }
}

class Player {
    var tracker = LevelTracker()
    let playerName: String
    
    func complete(level: Int){
        LevelTracker.unlock(level + 1)
        tracker.advance(to: level + 1)
    }
    
    init(name: String){
        self.playerName = name
    }
}

var player = Player(name: "Adrian")
player.complete(level: 1)
player.complete(level: 7)
if player.tracker.advance(to: 7) {
    print("Podemos avanzar hasta el nivel 7")
} else {
    print("El nivel 7 sigue bloqueado por ahora")
}
