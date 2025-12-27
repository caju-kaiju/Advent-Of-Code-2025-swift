import Foundation

func isInvalid(_ id: Int) -> Bool {
    let idString = String(id)
    if idString.length % 2 != 0 {
        return false
    }

    let midpoint = idString.length / 2

    for index in 0...midpoint - 1 {
        let leftCharIndex = idString.index(idString.startIndex, offsetBy: index)
        let rightCharIndex = idString.index(idString.startIndex, offsetBy: index + midpoint)

        let leftChar = idString[leftCharIndex]
        let rightChar = idString[rightCharIndex]

        if leftChar != rightChar
        {
            return false
        }
    }

    return true
}

let fileUrl = URL(filePath: "./Day2/day2.txt")
let fileManager = FileManager.default
let fileContent = try! String(contentsOf: fileUrl, encoding: .utf8)
    .split(separator: ",")
    .map{ $0.trimmingCharacters(in: .whitespacesAndNewlines) }

var sum = 0
for line in fileContent {
    let idRange = line.split(separator: "-")
    if idRange.count != 2 {
        fatalError("Not length of 2")
    }

    let startId = Int(idRange[0])!
    let endId = Int(idRange[1])!

    for id in startId...endId {
        if(isInvalid(id)) {
            sum += id
        }
    }
}

print(sum)
