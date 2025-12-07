for numero in 1...10 {
    print("El numero es \(numero)")
}

var nombres : [String] = ["Pepe", "Luis", "Maria"]
let nombreABuscar = "maria"

var resultado = String()
for nombre in nombres {
    if nombre.lowercased() == nombreABuscar.lowercased() {
        resultado = "¡Encontramos a \(nombreABuscar)!"
    } else {
        print("Hola \(nombre)")
    }
}

if resultado.isEmpty {
    print("No encontre a nadie llamado \(nombreABuscar)")
} else {
    print(resultado)
}

var texto : String = "Hola me llamo Juan"
for letra in texto {
    print(letra)
}

/* TODO: Ejercicio
    Escribe una funcion que ejecute un bucle que recorra una cadena de texto y cuente cuantas vocales contiene.
 
    Tip: Puedes usar este String "aeiouáéíóúAEIOUÁÉÍÓÚ" como variable para determinar las vocales en español.
    Tambien puedes usar la funcion contains de los strings
 */
func contarVocales(texto: String) -> Int {
    let vocales : String = "aeiouáéíóúAEIOUÁÉÍÓÚ"
    var numeroDeVocales : Int = 0
    for letra in texto {
        if vocales.contains(letra) {
            numeroDeVocales += 1
        }
    }
    return numeroDeVocales
}

print(contarVocales(texto: "Hola mundo!"))
