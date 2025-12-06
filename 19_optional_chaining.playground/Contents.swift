import UIKit

/*class Person {
    var residence: Residence?
}

class Residence {
    var numberOfRooms: Int = 1
}

let edgar = Person()

// let roomCount = edgar.residence!.numberOfRooms

if let roomCount = edgar.residence?.numberOfRooms {
    print("Edgar has \(roomCount) rooms.")
} else {
    print("Edgar has no residence.")
}

edgar.residence = Residence()

if let roomCount = edgar.residence?.numberOfRooms {
    print("Edgar has \(roomCount) rooms.")
} else {
    print("Edgar has no residence.")
}*/

class Person {
    var residence: Residence?
}

class Residence {
    var rooms = [Room]()
    var numberOfRooms: Int {
        return rooms.count
    }
    subscript (i: Int) -> Room {
        get {
            return rooms[i]
        }
        set {
            rooms[i] = newValue
        }
    }
    var address: Address?
    func printNumberOfRooms() {
        print("Number of rooms: \(numberOfRooms)")
    }
}

class Room {
    let name: String
    
    init(name: String) {
        self.name = name
    }
}

class Address {
    var buildingName: String?
    var buildingNumber: Int?
    var street: String?
    
    func buildingIdentifier() -> String? {
        if let buildingName = buildingName, let street = street {
            return "\(buildingName), \(street)"
        } else if buildingName != nil {
            return buildingName
        } else {
            return nil
        }
    }
}

let edgar = Person()

if let roomCount = edgar.residence?.numberOfRooms {
    print("Edgar has \(roomCount) rooms.")
} else {
    print("Edgar has no residence.")
}

func createAddress() -> Address {
    print("La funcion no ha sido llamada")
    
    let someAddress = Address()
    someAddress.buildingNumber = 13
    someAddress.street = "Maple Street"

    return someAddress
}

edgar.residence?.address = createAddress()
edgar
edgar.residence?.printNumberOfRooms()

if edgar.residence?.printNumberOfRooms() != nil {
    print("He podido obtener el numero de habitaciones")
} else {
    print("No eh piodido obtener el numero de habitaciones")
}

if (edgar.residence?.address = createAddress()) != nil {
    print("Ha sido posible configurar la direccion de Edgar")
} else {
    print("Seguimos sin saber la direccion de Edgar")
}

if let firstRoomName = edgar.residence?[0].name {
    print("First room name: \(firstRoomName)")
} else {
    print("No sabemos de quien es esta habitacion")
}

edgar.residence?[0] = Room(name: "Bedroom")

let edgarHouse = Residence()
edgarHouse.rooms.append(Room(name: "Bedroom"))
edgarHouse.rooms.append(Room(name: "Living Room"))
edgarHouse.rooms.append(Room(name: "Kitchen"))
edgar.residence = edgarHouse

if let firstRoomName = edgar.residence?[0].name {
    print("First room name: \(firstRoomName)")
} else {
    print("No sabemos de quien es esta habitacion")
}

edgar.residence?.address = createAddress()

if let edgarStreet = edgar.residence?.address?.street {
    print("La casa de edgar esta en la calle \(edgarStreet)")
} else {
    print("No se donde vive edgar")
}
edgar

if let buildingIdentifier = edgar.residence?.address?.buildingIdentifier() {
    print("Edgar vive en  \(buildingIdentifier)")
} else {
    print("Quien sabe")
}


