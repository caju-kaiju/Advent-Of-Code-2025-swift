import Foundation

func isInvalid(_ id: Int) -> Bool {
    let idString = String(id)

    for windowLength in 1...idString.length {
        if idString.length % windowLength != 0 {
            continue
        }

        let pattern = idString.prefix(windowLength)

        var matchCount = 0
        inner: for i in 0...idString.length {
            let windowStartIndex = i * windowLength
            if windowStartIndex + windowLength > idString.length {
                continue
            }

            let substringStartIndex = idString.index(idString.startIndex,
                                                     offsetBy: windowStartIndex)
            let substringEndIndex = idString.index(idString.startIndex,
                                                   offsetBy: windowStartIndex + windowLength)
            let substring = idString[substringStartIndex..<substringEndIndex]

            if pattern == substring {
                matchCount += 1
            } else {
                break inner
            }
        }

        if idString.length / windowLength == matchCount &&
           matchCount >= 2 {
            return true
        }
    }

    return false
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
