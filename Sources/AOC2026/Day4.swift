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
        let chunked = Array(line.chunks(ofCount: length).map { Array($0) })
        let offsets = 0..<length
        let isMatching = offsets.allSatisfy { offset in 
            let chars = Array(chunked.compactMap { $0[safe: offset] }.filter { $0 != "?" }.uniqued())
            return chars.count <= 1
        }
        return isMatching
    })!
}

public let day4 = Solution(
    name: "day4",
    part1: part1,
    part2: part2
)
