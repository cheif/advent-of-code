import Algorithms
import Shared

private func part1(input: String) -> Int {
    let lines = input.split(whereSeparator: \.isNewline).map { $0.map { $0 } }
    let costToReprint = lines.map(costToReprintLine)
    return costToReprint.sum
}

private func part2(input: String) -> Int {
    let line = input.split(whereSeparator: \.isNewline).joined()
    return costToReprintLine(line: line.map { $0 })
}

private func costToReprintLine(line: [Character]) -> Int {
    let candidateLengths = (0..<line.count).map { $0 + 1 }
    return candidateLengths.first(where: { length in
        let chunked = line.chunks(ofCount: length)
        let offsets = 0..<length
        let isMatching = offsets.allSatisfy { offset in 
            let chars = chunked.compactMap { $0[safe: $0.startIndex + offset] }.uniqued()
            return chars.count(where: { $0 != "?" }) <= 1
        }
        return isMatching
    })!
}

public let day4 = Solution(
    name: "day4",
    part1: part1,
    part2: part2
)
