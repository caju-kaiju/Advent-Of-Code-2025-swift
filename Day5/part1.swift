import Foundation
let clock = ContinuousClock()

struct IngredientRange: Equatable, CustomStringConvertible {
    var lower: Int
    var upper: Int

    var description: String {
        return "(\(lower), \(upper))\n"
    }
}

func reduceIngredientRanges(_ ranges: [IngredientRange]) -> [IngredientRange] {
    var sortedRanges = ranges.sorted(by: { (lhs: IngredientRange, rhs: IngredientRange) in
        if lhs.lower == rhs.lower {
            return lhs.upper < rhs.upper
        } else {
            return lhs.lower < rhs.lower
        }
    })

    var indiciesToRemove: [Int] = []

    var i = 0
    while i < sortedRanges.count - 1 {
        let current = sortedRanges[i]
        let next = sortedRanges[i+1]

        if current.upper == (next.lower - 1) {
            /*
             * Adjacent ranges
             * 1. Lengthen next
             * 2. Mark current for removal
             */
            indiciesToRemove.append(i)
            sortedRanges[i+1].lower = current.lower
        } else if current.upper < next.lower {
            /*
             * No intersection. Nothing to do.
             */
        } else if current.lower >= next.lower && current.upper <= next.upper {
            /*
             * current fits within next
             * 1. Mark current for removal
             */
            indiciesToRemove.append(i)
        } else if next.lower >= current.lower && next.upper <= current.upper {
            /*
             * next fits within current
             * 1. Change the data so current fits with next
             * 2. Modify i to rerun this iteration
             *
             * The data for i+1 is not needed but there is an adjacency problem if i+1 is simply skipped.
             * So, the i+1 is modified to trigger the 'current fits within next'
             */
            sortedRanges[i+1] = sortedRanges[i]
            i -= 1
        } else if current.lower < next.lower && current.upper >= next.lower {
            /*
             * Partial coverage
             * 1. Update range of next
             * 2. Mark current for removal
             */
            indiciesToRemove.append(i)
            sortedRanges[i+1].lower = sortedRanges[i].lower
        } else {
            fatalError("Unreachable")
        }

        i += 1
    }

    indiciesToRemove.reverse() // Reverse to avoid issue of shifting elements when calling remove
    for index in indiciesToRemove {
        sortedRanges.remove(at: index)
    }

    return sortedRanges
}

func isFresh(_ ingredient: Int, freshRanges: [IngredientRange]) -> Bool {
    for range in freshRanges {
        if ingredient >= range.lower && ingredient <= range.upper {
            return true
        }
    }

    return false
}

let fileUrl = URL(filePath: "./Day5/day5.txt")
let fileManager = FileManager.default
let fileContent = try! String(contentsOf: fileUrl, encoding: .utf8)
    .split(whereSeparator: \.isNewline)

var ingredientRanges: [IngredientRange] = []
var ingredientIds: [Int] = []

let timeReadingFile = clock.measure {
    for line in fileContent {
        if line.contains("-") {
            let parts = line.split(separator: "-")
            if parts.count != 2 {
                fatalError("Splitting range went wrong")
            }
            ingredientRanges.append(IngredientRange(lower: Int(parts[0])!, upper: Int(parts[1])!))
        } else {
            ingredientIds.append(Int(line)!)
        }
    }
}

var reducedRanges: [IngredientRange] = []
let timeReducingRanges = clock.measure {
    reducedRanges = reduceIngredientRanges(ingredientRanges)
}

var freshCount: Int = 0;
let timeCountingFresh = clock.measure {
    freshCount = ingredientIds
        .map { isFresh($0, freshRanges: reducedRanges) ? 1 : 0 }
        .reduce(0, { x, y in x + y })
}

print("Time Reading File: \(timeReadingFile)")
print("Time Reducing Ranges: \(timeReducingRanges)")
print("Time Counting Fresh: \(timeCountingFresh)")
print("Total Time: \(timeReadingFile + timeReducingRanges + timeCountingFresh)")
print(freshCount)

/*
Time Reading File: 0.0017669 seconds
Time Reducing Ranges: 0.0004711 seconds
Time Counting Fresh: 0.0025455 seconds
Total Time: 0.0047835 seconds
*/
