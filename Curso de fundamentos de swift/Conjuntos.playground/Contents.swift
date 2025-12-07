var animales: Set<String> = Set(["Perro", "Gato", "Conejo"])
var otrosAnimales = Set<String>()

print(animales)

let contarAnimales = animales.count
let contarOtrosAnimales = otrosAnimales.count

animales.insert("Caballo")
print(animales)

// Los sets no permiten duplicar elementos
animales.insert("Caballo")
print(animales)

animales.insert("caballo")
print(animales)

animales.remove("caballo")
print(animales)

animales.removeAll()
print(animales)

let matematicas = Set<String>(["Juan", "Pedro", "María", "Ana", "Aitor"])
let espaniol = Set<String>(["Juan", "María", "Sofía", "Laura", "Sara"])

let union = matematicas.union(espaniol)
print(union)

let intersection = matematicas.intersection(espaniol)
print(intersection)

let resta = matematicas.subtracting(espaniol)
print(resta)

let resta2 = espaniol.subtracting(matematicas)
print(resta2)

let diff = matematicas.symmetricDifference(espaniol)
print(diff)
