import Algorithms
import Shared

private func part1(input: String) -> Int {
    let grid = Grid(string: input)
    let deduced = grid.deduceShapes()
    return deduced.costToPrint()
}

private func part2(input: String) -> Int {
    return 0
}

extension Grid<Character> {
    fileprivate func deduceShapes() -> Self {
        let newData =
            data
            .sorted { $0.position < $1.position }
            .map { point in
                let possible = possibleValues(for: point)
                if possible.count == 1, let first = possible.first {
                    return Point(x: point.x, y: point.y, val: first)
                } else {
                    return point
                }
            }
        let new = Grid(data: newData)
        guard new != self else {
            return self
        }
        return new.deduceShapes()
    }

    fileprivate func possibleValues(for point: Point) -> Set<Character> {
        guard point.val == "." else { return Set([point.val]) }

        var possibles = Set("|-F7LJ")
        let neighbours = neighbours(to: point)
        if let up = neighbours[.up], up.val.canConnect(dir: .down) {
        } else {
            possibles.remove("|")
            possibles.remove("L")
            possibles.remove("J")
        }

        if let up = neighbours[.up], up.val.mustConnect(dir: .down) {
            possibles.remove("-")
            possibles.remove("F")
            possibles.remove("7")
        }

        if let down = neighbours[.down], down.val.canConnect(dir: .up) {
        } else {
            possibles.remove("|")
            possibles.remove("F")
            possibles.remove("7")
        }

        if let down = neighbours[.down], down.val.mustConnect(dir: .up) {
            possibles.remove("-")
            possibles.remove("L")
            possibles.remove("J")
        }

        if let left = neighbours[.left], left.val.canConnect(dir: .right) {
        } else {
            possibles.remove("-")
            possibles.remove("7")
            possibles.remove("J")
        }

        if let left = neighbours[.left], left.val.mustConnect(dir: .right) {
            possibles.remove("|")
            possibles.remove("F")
            possibles.remove("L")
        }

        if let right = neighbours[.right], right.val.canConnect(dir: .left) {
        } else {
            possibles.remove("-")
            possibles.remove("F")
            possibles.remove("L")
        }

        if let right = neighbours[.right], right.val.mustConnect(dir: .left) {
            possibles.remove("|")
            possibles.remove("7")
            possibles.remove("J")
        }

        return possibles
    }
}

extension Character {
    static let canConnect: [Direction: Set<Character>] = [
        .down: Set("|F7"),
        .up: Set("|LJ"),
        .left: Set("-7J"),
        .right: Set("-FL"),
    ]
    fileprivate func canConnect(dir: Direction) -> Bool {
        guard self != "." else { return true }
        return Self.canConnect[dir]!.contains(self)
    }

    fileprivate func mustConnect(dir: Direction) -> Bool {
        return Self.canConnect[dir]?.contains(self) ?? false
    }
}

extension Grid<Character> {
    fileprivate func costToPrint() -> Int {
        let costs = data.map { point in
            point.val.costToPrint() * (1 + point.y + point.x * 1000)
        }
        return costs.reduce(0, +)
    }
}

extension Character {
    fileprivate func costToPrint() -> Int {
        switch self {
        case "|": 2
        case "-": 3
        case "F": 5
        case "7": 7
        case "L": 11
        case "J": 13
        default: 0
        }
    }
}

public let day9 = Solution(
    name: "day9",
    part1: part1,
    part2: part2
)
