var frutas: [String] = ["Aguacate", "Banana", "Naranja"]
var frutas2 = [String]()

let contadorFrutas = frutas.count
let contadorFrutas2 = frutas2.count

if !frutas.isEmpty {
    let primeraFruta = frutas[0]
    print(primeraFruta)
}

let segundaFruta = frutas[1]
let terceraFruta = frutas[2]

print(frutas)

// Inserta nuevos elementos
frutas.append("Fresa")
print(frutas)
print(frutas.last!)

frutas.insert("Uva", at: 1)
print(frutas)

var nuevasFrutas = ["Manzana", "Mora"]
frutas.append(contentsOf: nuevasFrutas)
print(frutas)

var existeFresa = frutas.contains("Fresa")
var existeCereza = frutas.contains("Cereza")

frutas.remove(at: 2)
print(frutas)

frutas.removeLast()
print(frutas)

frutas.removeAll()
print(frutas)
