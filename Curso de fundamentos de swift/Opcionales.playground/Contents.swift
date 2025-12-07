var intOptional: Int? = nil
intOptional = 42

// Operador ternario
let value = intOptional ?? 0

// No se puede hacer un unwrap si el valor es nulo. Siempre tiene que haber un valor
print(value)

func saludar(nombre: String?) {
    let saludo = nombre != nil ? "Hola \(nombre!)" : "Hola humano"
    
    print(saludo)
}


saludar(nombre: "Tiago")
saludar(nombre: nil)

func suma(n1: Double?, n2: Double?){
    let mensaje = (n1 != nil && n2 != nil) ? "La suma es: \(n1! + n2!)" : "Faltan argumentos"
    
    print(mensaje)
}

suma(n1: 10, n2: 30)
suma(n1: nil, n2: 30)
suma(n1: 10, n2: nil)
suma(n1: nil, n2: nil)
