let map: [String: Any] = ["key": "value",
                          "key2": "value2",
                          "key3": 12]

var producto: [String: Any] = [
    "id": 1,
    "nombre": "MacBook Pro",
    "precio": 1000.0,
    "moneda": "USD",
    "stock": 10,
    "disponible": true,
    "promocion": true
]

let nombre = producto["nombre"] as! String
print(nombre)

producto["calificacion"] = 4.5
print(producto)

producto["stock"] = 1
producto["precio"] = 2000.0
print(producto)

producto.removeValue(forKey: "promocion")
print(producto)

producto["stock"] = nil
print(producto)

producto.removeAll()
print(producto)

/* TODO: Ejercicio
    Hacer una funcion que retorne la cantidad de habitantes por pais en el formato: En (Pais) hay (cantidad) habitantes.
    Si el diccionario no contiene la informacion de ese pais, debe retornar: No tengo datos suficientes.
    Recibiras el pais como parametro como string.
 
    Pista: Usar la funcion contains (diccionario.keys.contains)
 */
let habitantesPorPais: [String: Int] = [
    "Argentina": 45195777,
    "Brasil": 212559417,
    "Chile": 19416201,
    "Peru": 32913775,
    "Ecuador": 17643060,
    "Colombia": 50882883
]

func getHabitantesPorPais(pais: String) -> String {
    
    let contienePais = habitantesPorPais.keys.contains(pais) ? true : false
    let cantidad = habitantesPorPais[pais] ?? nil
    
    return (contienePais && cantidad != nil) ? "En \(pais) hay \(habitantesPorPais[pais]!) habitantes" : "No tengo datos suficientes"
}

print(getHabitantesPorPais(pais: "Argentina"))
print(getHabitantesPorPais(pais: "Mexico"))
