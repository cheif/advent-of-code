import Algorithms
import Shared

private func part1(input: String) -> Int {
    let counted = groupedSortedIds(input: input)
    let most = counted.suffix(3)
    return most.map(\.key).reduce(1, *)
}

private func part2(input: String) -> Int {
    let counted = groupedSortedIds(input: input)
    let least = counted.prefix(3)
    return least.map(\.key).reduce(1, *)
}

private func groupedSortedIds(input: String) -> [(key: Int, value: Int)] {
    let ids = input.split(whereSeparator: \.isNewline).map { Int($0)! }
    let grouped = Dictionary(grouping: ids, by: \.self)
    return grouped.mapValues(\.count).sorted(by: { $0.value < $1.value })
}

public let day1 = Solution(
    name: "day1",
    part1: part1,
    part2: part2
)
