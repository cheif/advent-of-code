import Algorithms
import Shared

private func part1(input: String) -> String {
    let (seed, start, length) = parse(input: input)
    let range = start..<(start+length)
    return String(range.map { seed.letter(at: $0) })
}

private func part2(input: String) -> String {
    var (seed, start, length) = parse(input: input)
    start += 100_000_000_000_000
    let range = start..<(start+length)
    return String(range.map { seed.letter(at: $0) })
}

private func parse(input: String) -> (Seed: String, start: Int, length: Int) {
    let splits = input.split(whereSeparator: \.isNewline)
        .compactMap { $0.split(separator: " ").last }
    let seed = String(splits[0])
    let start = Int(splits[1])!
    let length = Int(splits[2])!
    return (seed, start, length)
}

private extension String {
    func letter(at index: Int) -> Character {
        if index <= self.count {
            return self.map { $0 }[index - 1]
        } else {
            let (n, range) = findN(for: index)
            let newIndex = range.upperBound - index + n
            return letter(at: newIndex)
        }
    }

    func findN(for index: Int) -> (Int, ClosedRange<Int>) {
        var n = 0
        var length = count
        while length < index {
            n += 1
            length += n
        }
        return (n, length-n...length)
    }
}

public let day8 = Solution(
    name: "day8",
    part1: part1,
    part2: part2
)
