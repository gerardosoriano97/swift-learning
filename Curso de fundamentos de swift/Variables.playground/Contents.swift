// let son constantes, no se modifican
let firstConstant = 10

// var si puede variar durante la ejecucion
var secondVariable = 20
secondVariable = 10

var myFirstString = "Hello, World!"

var myFirstDouble = 3.14

var myFirstBool = true

// Se puede especificar el tipo de dato agregando un : Tipo
var otherString: String = "Hello, World! 2"
var otherInt: Int = 10
var otherDouble: Double = 2.0
var otherBool: Bool = true

var n1 = 10
var n2 = 20

var sum = n1 + n2
var resta = n1 - n2
var multi = n1 * n2
// En este caso, la division da cero por aproximacion, ya que las variables son enteros
var divi = n1 / n2

// Si se especifica el tipo de dato, no es necesario poner el punto flotante
var n3: Double = 10
var n4: Double = 20

var division2 = n3 / n4

var s1 = "Hola"
var s2 = "Mundo"

var concatenacion = s1 + " " + s2

var b1 = true
var b2 = false

var disjuntiva = b1 || b2
var conjuntiva = b1 && b2
var negacion = !b1

let name = "Juan"
let greeting = "Hola, \(name)! ¿Cómo estás?"

print(greeting)

// El numero de caracteres en el nombre es: 5
// Tip: .count en string

print("El numero de caracteres en \(name) es: \(name.count)")
