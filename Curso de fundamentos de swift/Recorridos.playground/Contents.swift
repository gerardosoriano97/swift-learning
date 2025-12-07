var contador = 1

while contador <= 10 {
    print("El contador es: \(contador)")
    contador += 1
}

let respuesta = 7
var intento: Int?

while intento != respuesta {
    print("Intenta adivinar el número")
    intento = Int.random(in: 1...10)
    
    print("El valor del intnto es: \(intento!)")
    if intento == respuesta {
        print("¡Enhorabuena!, adivinaste la respuesta")
    } else {
        print("Lo siento, prueba de nuevo")
    }
}
