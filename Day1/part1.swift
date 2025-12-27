import Foundation

class Dial {
    public private(set) var position: Int

    public enum Direction {
        case left(Int)
        case right(Int)
    }

    init(startingPosition: Int) {
        self.position = startingPosition
    }

    func spin(_ direction: Direction) {
        switch(direction) {
            case .left(var value):
                let fullRotations = value / 100
                value -= fullRotations * 100

                let temp = self.position - value
                self.position = temp < 0 ? 100 - abs(temp) : temp
            case .right(let value):
                self.position = (self.position + value) % 100
        }
    }
}

let fileUrl = URL(filePath: "./Day1/day1.txt")
let fileManager = FileManager.default
let fileContent = try! String(contentsOf: fileUrl, encoding: .utf8).split(whereSeparator: \.isNewline)

var zeros = 0
let dial = Dial(startingPosition: 50)
for line in fileContent {
    let direction = line.first!
    let amount = Int(line.dropFirst())!
    let change: Dial.Direction = switch(direction) {
        case "L":
            .left(amount)
        case "R":
            .right(amount)
        default:
            fatalError("Not L or R")
    }

    dial.spin(change)
    if dial.position == 0 { zeros += 1 }
}

print("Zeros: \(zeros)")