import UIKit

class Vehicle {
    var currentSpeed: Double = 0.0
    var description: String {
        return "current speed is \(currentSpeed) km/h"
    }
    
    func makeNoise() {
        // do nothing, because each vehicle makes its own noise
        print("El ruido depende del vehiculo")
    }
}

let someVehicle = Vehicle()
someVehicle.description

class Bicycle: Vehicle {
    var hasBasket: Bool = false
    
    override func makeNoise() {
        print("Ring Ring")
    }
}

let bicycle = Bicycle()
bicycle.hasBasket = true
bicycle.currentSpeed = 15.0
bicycle.description

class Tandem: Bicycle {
    var currentNumberOfPassengers: Int = 0
}

let tandem = Tandem()
tandem.hasBasket = true
tandem.currentNumberOfPassengers = 2
tandem.currentSpeed = 22.0
tandem.description

class Train: Vehicle {
    final var numberOfWagons: Int = 0
    
    override func makeNoise() {
        print("Choo Choo")
    }
}

let train = Train()
train.makeNoise()
tandem.makeNoise()

class Car: Vehicle {
    var gear: Int = 1
    override var description: String {
        return super .description + ", gear is \(gear)"
    }
}

let car = Car()
car.currentSpeed = 55.0
car.gear = 3
print(car.description)
print(tandem.description)

class AutomaticCar: Car {
    override var currentSpeed: Double {
        didSet {
            gear = Int(currentSpeed / 15.0) + 1
        }
    }
}

let automaticCar = AutomaticCar()
automaticCar.currentSpeed = 35.0
print(automaticCar.description)
