import Foundation

func getMaxJoltage(_ batteryBank: String.SubSequence) -> Int {
    let batteryBankCount = batteryBank.count
    print("count: \(batteryBankCount)")
    var maxJolts: [Int] = [0, 0]

    for i in 0 ..< batteryBankCount {
        let index = batteryBank.index(batteryBank.startIndex, offsetBy: i)
        let joltage = batteryBank[index].wholeNumberValue!
        print("\(joltage) (\(i)) ", terminator: "")
 
        if joltage > maxJolts[0] && i != batteryBankCount-1 {
            maxJolts[0] = joltage
            maxJolts[1] = 0
        } else if joltage > maxJolts[1] {
            maxJolts[1] = joltage
        }
    }

    let joltage = Int(String(maxJolts[0]) + String(maxJolts[1]))!
    print()
    print("Joltage: \(joltage)")
    print()

    return joltage
}

let fileUrl = URL(filePath: "./Day3/day3.txt")
let fileManager = FileManager.default
let fileContent = try! String(contentsOf: fileUrl, encoding: .utf8)
    .split(whereSeparator: \.isNewline)

var sum = 0
for line in fileContent {
    print(line)
    let joltage = getMaxJoltage(line)
    sum += joltage
}

print(sum)
