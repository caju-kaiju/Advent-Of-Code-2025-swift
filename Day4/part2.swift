import Foundation

func countRolls(_ map: [[Int]]) -> Int {
    let rows = map.count
    let columns = map.count

    let calcNeighborPositions = { (row: Int, column: Int) -> [(Int, Int)] in
        [
            (row-1, column-1), // Top left
            (row-1, column),   // Top center
            (row-1, column+1), // Top right
            (row,   column-1), // Middle left
            (row,   column+1), // Middle right
            (row+1, column-1), // Bottom left
            (row+1, column),   // Bottom center
            (row+1, column+1), // Bottom right
        ]
    }

    var accessibleRollsCount = 0
    var modifiedMap = map

    var shouldContinue = true
    repeat {
        let previousRollCount = accessibleRollsCount

        for row in 0 ..< rows {
            for column in 0 ..< columns {
                if modifiedMap[row][column] == 1 {
                    let validNeighborsPositions = calcNeighborPositions(row, column)
                        .filter {
                            if ($0.0 < 0 || $0.0 >= rows) ||
                            ($0.1 < 0 || $0.1 >= columns) {
                                false
                            } else {
                                true 
                            } 
                        }

                    let validNeighbors = validNeighborsPositions
                        .map { modifiedMap[$0.0][$0.1] == 1 ? 1 : 0 }
                        .reduce(0, { x, y in x + y })

                    if validNeighbors < 4 {
                        accessibleRollsCount += 1
                        modifiedMap[row][column] = 0
                    }
                }
            }
        }

        if previousRollCount == accessibleRollsCount { shouldContinue = false }
    } while shouldContinue

    return accessibleRollsCount
}

let fileUrl = URL(filePath: "./Day4/day4.txt")
let fileManager = FileManager.default
let fileContent = try! String(contentsOf: fileUrl, encoding: .utf8)
    .split(whereSeparator: \.isNewline)

var map: [[Int]] = []
for line in fileContent {
    map.append(line.map { $0 == "." ? 0 : 1 })
}

print(countRolls(map))
