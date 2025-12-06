import UIKit

struct TimesTable {
    let multiplier: Int
    
    subscript (index: Int) -> Int {
        return multiplier * index
    }
}

let threeTimesTable = TimesTable(multiplier: 3)
print("6x3 = \(threeTimesTable[6])")

for idx in 0...10 {
    print("\(idx)x3 = \(threeTimesTable[idx])")
}

enum Planet: Int {
    case mercury = 1, venus, earth, mars, jupiter, saturn, uranus, neptune
    
    static subscript (n: Int) -> Planet {
        return Planet(rawValue: n)!
    }
}

let mars = Planet[4]
mars

struct Matrix {
    let rows: Int, columns: Int
    var grid: [Double]
    
    init(rows: Int, columns: Int) {
        self.rows = rows
        self.columns = columns
        grid = Array(repeating: 0.0, count: rows * columns)
    }
    
    func indexIsValid(_ row: Int, _ column: Int) -> Bool {
        return row >= 0 && row < rows && column >= 0 && column < columns
    }
    
    subscript (row: Int, column: Int) -> Double {
        get {
            assert(indexIsValid(row, column), "Index out of bounds")
            return grid[(row * columns) + column]
        }
        set {
            assert(indexIsValid(row, column), "Index out of bounds")
            grid[(row * columns) + column] = newValue
        }
    }
}

var matrix = Matrix(rows: 2, columns: 2)
matrix[0, 1] = 1.5
matrix[1, 0] = 2.5
matrix

for row in 0..<matrix.rows {
    for column in 0..<matrix.columns {
        print("matrix[\(row), \(column)] = \(matrix[row, column])", terminator: " ")
    }
    print()
}
