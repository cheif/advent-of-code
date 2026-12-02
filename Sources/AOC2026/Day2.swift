import Algorithms
import Shared

private func part1(input: String) -> Int {
    return totalDistance(input: input.filter { !$0.isNewline })
}

private func part2(input: String) -> Int {
    let rearranged = input.filter { !$0.isNewline }.sorted { lhs, rhs in 
        move(start: "r", goal: lhs) > move(start: "r", goal: rhs)
    }
    return totalDistance(input: rearranged)
}

private func totalDistance(input: [Character]) -> Int {
    let moves = input.reductions(("r", 0)) { acc, goal in
        (goal, move(start: acc.0, goal: goal))
    }
    return moves.map(\.1).sum
}

private func move(start: Character, goal: Character) -> Int {
    let startOffset = offsets[start]!
    let goalOffset = offsets[goal]!
    let diff = (goalOffset + 6 - startOffset) % 6
    return diff == 0 ? 6 : diff
}

private let offsets: [Character: Int] = [
    "r": 0,
    "o": 1,
    "y": 2,
    "g": 3,
    "b": 4,
    "v": 5,
]

public let day2 = Solution(
    name: "day2",
    part1: part1,
    part2: part2
)
