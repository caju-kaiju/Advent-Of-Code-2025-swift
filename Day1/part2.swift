import Foundation

class Dial {
    public private(set) var position: Int
    public private(set) var timesZeroPassed = 0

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
                self.timesZeroPassed += fullRotations

                let temp = self.position - value

                // If the current position (result of previous spin) is 0, the zero was
                // already counted in the previous spin. Any subtraction here will be
                // less than 0. So, don't count if the current position is 0 otherwise
                // we will double count.
                if self.position != 0 && temp <= 0 {
                    self.timesZeroPassed += 1
                }

                self.position = temp < 0 ? 100 - abs(temp) : temp

            case .right(var value):
                let fullRotations = value / 100
                value -= fullRotations * 100
                self.timesZeroPassed += fullRotations

                let temp = self.position + value
                if temp >= 100 {
                    self.timesZeroPassed += 1
                }

                self.position = temp % 100
        }
    }
}

let fileUrl = URL(filePath: "./Day1/day1.txt")
let fileManager = FileManager.default
let fileContent = try! String(contentsOf: fileUrl, encoding: .utf8).split(whereSeparator: \.isNewline)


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
}

print("Zeros: \(dial.timesZeroPassed)")