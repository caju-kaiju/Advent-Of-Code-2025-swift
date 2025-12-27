import Foundation

func getMaxJoltage(_ batteryBank: String.SubSequence) -> Int {
    let batteryValues = Array(batteryBank)
    var maxJolts: [Character] = []

    var startPos = 0 
    for k in (0..<12).reversed() {
        var localMax = batteryValues[startPos]
        var localMaxPos = startPos

        for i in startPos ..< batteryValues.count - k {
            if batteryValues[i] > localMax {
                localMax = batteryValues[i]
                localMaxPos = i
            }
        }

        maxJolts.append(localMax)
        startPos = localMaxPos + 1
    }

    let jolts = Int(maxJolts.map{ String($0) }.joined())!
    return jolts
}

let fileUrl = URL(filePath: "./Day3/day3.txt")
let fileManager = FileManager.default
let fileContent = try! String(contentsOf: fileUrl, encoding: .utf8)
    .split(whereSeparator: \.isNewline)

var sum = 0
for line in fileContent {
    let joltage = getMaxJoltage(line)
    sum += joltage
}

print(sum)
