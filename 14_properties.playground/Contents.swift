import UIKit

struct fixedLengthRange {
    var firstValue: Int
    let length: Int
}

var rangeOfThreeItems = fixedLengthRange(firstValue: 0, length: 3)

rangeOfThreeItems.firstValue = 6
let rangeOfFourItems = fixedLengthRange(firstValue: 0, length: 4)

// rangeOfFourItems.firstValue = 10 ESTO DA ERROR

class DataImporter {
    var fileName = "data.txt"
}

class DataManager {
    lazy var importer = DataImporter()
    var data = [String]()
}

let manager = DataManager()
manager.data.append("Algo de datos")
manager.data.append("Otro dato")
manager
// Hasta esta linea el importer no ha sido creado
manager.importer.fileName
// Aqui la variable importer ya ha sido creada
manager

struct Point {
    var x = 0.0, y = 0.0
}

struct Size {
    var width = 0.0, height = 0.0
}

struct Rect {
    var origin = Point()
    var size = Size()
    var center: Point {
        get {
            Point(x: origin.x + (size.width / 2), y: origin.y + (size.height / 2))
        }
        set {
            // No es necesario recibir un newCenter, por defecto, el set recibe por defecto un newValue
            // set(newCenter) { } -> set { }
            origin.x = newValue.x - (size.width / 2)
            origin.y = newValue.y - (size.height / 2)
        }
    }
}

var square = Rect(origin: Point(x: 0.0, y: 0.0), size: Size(width: 10.0, height: 10.0))
square.center
let initialSquareCenter = square.center
square.center = Point(x: 20.0, y: 20.0)
square.center
initialSquareCenter

struct Cuboid {
    var width = 0.0, height = 0.0, depth = 0.0
    var volume: Double {
        // Para variables de solo lectura no es necesario declarar el get
        return width * height * depth
    }
}

let cube = Cuboid(width: 4.0, height: 5.0, depth: 2.0)
cube.volume
// cube.volume = 10.0, Error puesto que la variable es de solo lectura

// Generar una clase Saludo, cuyo propiedad saludo sea una computed property dependiendo del genero de la persona, idioma, etc
class User {
    var name: String
    var lastName: String
    var gender : String?
    
    init(name: String, lastName: String, gender: String?) {
        self.name = name
        self.lastName = lastName
        self.gender = gender
    }
}

class Saludo {
    var user: User
    var greeting : String {
        guard let gender = user.gender else {
            return "Hola, \(user.name) \(user.lastName)!"
        }
        return (gender == "female") ? "Hola, Ms. \(user.name)!" : "Hola, Mr. \(user.lastName)!"
    }
    
    init(user: User) {
        self.user = user
    }
}

let soriano = User(name: "Gerardo", lastName: "Soriano", gender: "male")
let saludo = Saludo(user: soriano)
saludo.greeting

// Observers

// willSet se manda a llamar antes de cambiar el valor de una property
// didSet se va a ejeucar despues de cambiar el valor de una property

class StepCounter {
    var totalSteps: Int = 0 {
        willSet { // en el willSet siempre se tiene referencia a newValue
            print("El numeor de pasos va a subir hasta \(newValue)")
        }
        didSet { // en el didSet siempre se tiene referencia a oldValue
            if totalSteps > oldValue {
                print("El numero de pasos ha incrementado en \(totalSteps - oldValue)")
            }
        }
    }
}

var counter = StepCounter()
counter.totalSteps = 200
counter.totalSteps = 100

struct SomeStruct {
    var counter = 0
    static let storedTypeProperty = "Some value"
    static var computedTypeProperty: Int {
        return 1
    }
}

var instanceStr = SomeStruct()
var otherInstanceStr = SomeStruct()

SomeStruct.computedTypeProperty


enum SomenEnum {
    static let storedTypeProperty = "Some value"
    static var computedTypeProperty: Int {
        return 5
    }
}

SomenEnum.computedTypeProperty

class SomeClass {
    static let storedTypeProperty = "Some value"
    static var computedTypeProperty: Int {
        return 10
    }
    class var overrideableComputedTypeProperty: Int {
        return 100
    }
}

class FamilyMember {
    var name: String
    
    nonisolated(unsafe) static var presupuestoInicial: Double = 10000.0
    
    func gastarPresupuesto(monto: Double) -> Void {
        FamilyMember.presupuestoInicial -= monto
    }
    
    init(name: String) {
        self.name = name
    }
}

let jose = FamilyMember(name: "Jose")
let maria = FamilyMember(name: "Maria")

FamilyMember.presupuestoInicial

jose.gastarPresupuesto(monto: 500.0)

FamilyMember.presupuestoInicial

maria.gastarPresupuesto(monto: 200.0)

FamilyMember.presupuestoInicial
