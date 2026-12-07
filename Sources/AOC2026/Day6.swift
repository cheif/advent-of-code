import Algorithms
import Shared

private func part1(input: String) -> String {
    let connections = getAllConnections(input: input)
    let distances = getDistances(connections: connections)
    let furthestFromEdge = distances.max(by: { $0.value < $1.value })!
    return String(furthestFromEdge.key)
}

private func part2(input: String) -> String {
    let connections = getAllConnections(input: input)
    let givens = connections.count > 100 ? [
        Grid<Int>.Point(x: 47, y: 30, val: 1),
        Grid<Int>.Point(x: 29, y: 59, val: 2),
        Grid<Int>.Point(x: 56, y: 35, val: 3),
    ] : [
        Grid<Int>.Point(x: 11, y: 20, val: 1),
    Grid<Int>.Point(x: 10, y: 22, val: 2),
    Grid<Int>.Point(x: 12, y: 20, val: 3),
    ]
    let target = connections.count > 100 ? 2026 : 7

    let corners = connections.filter { $0.value.count == 2 }.sorted(by: { $0.key < $1.key })
    let startCorner = corners.map(\.key).first!
    let initialGrid = Grid(connections: connections, topLeft: startCorner, next: connections[startCorner]![0])
    let candidateGrids = [initialGrid, initialGrid.flipXY()].flatMap { grid in
        [grid, grid.rotate()]
    }.flatMap { grid in 
        [grid, grid.rotate().rotate()]
    }
    let matchingGrid = candidateGrids
        .map { grid in return grid.transposeToMatch(point: givens[0]) }
        .filter { grid in  givens.allSatisfy { grid.points[$0.position] == $0 } }
        .first!
    let point = matchingGrid.data.first(where: { $0.val == target })!
    return "\(point.x),\(point.y)"
}

private func getAllConnections(input: String) -> [Int: [Int]] {
    let rows = input.split(whereSeparator: \.isNewline)
    return rows.reduce(into: [:]) { acc, row in 
        let splits = row.split(separator: "-")
        let lhs = Int(splits[0])!
        let rhs = splits[1].split(separator: ",").map { Int($0)! }
        for r in rhs {
            acc[lhs, default: []].append(r)
            acc[r, default: []].append(lhs)
        }
    }
}

private func getDistances(connections: [Int: [Int]]) -> [Int: Int] {
    var distances: [Int: Int] = connections.filter  { $0.value.count <= 3 }.mapValues { _ in 0 }
    var toCheck = connections.filter { $0.value.count <= 3 }.flatMap { $0.value }
    while let c = toCheck.first {
        _ = toCheck.removeFirst()

        guard distances[c] == nil else { continue }
        distances[c] = connections[c]!.compactMap { distances[$0] }.min()! + 1
        toCheck += connections[c]!
    }
    return distances
}

private extension Grid<Int> {
    init(connections: [Int: [Int]], topLeft: Int, next: Int) {
        let firstRow = createFirstRow(connections: connections, topLeft: topLeft, next: next)
        var points = firstRow
        var lastRow: [Point]? = firstRow
        while lastRow != nil {
            let next = lastRow!.compactMap { point -> Point? in 
                let candidates = connections[point.val]!
                    .filter { !points.map(\.val).contains($0) } // Not already added
                guard let c = candidates.first else { return nil }
                return Point(x: point.x, y: point.y + 1, val: c)
            }
            guard !next.isEmpty else {
                lastRow = nil
                break
            }
            lastRow = next
            points.append(contentsOf: next)
        }

        self.init(data: points)
    }

    /// Flip the X/Y axis of the Grid.
    func flipXY() -> Grid {
        Self(data: data.map { point in 
            Point(x: point.y, y: point.x, val: point.val)
        })
    }

    /// Rotate Grid.
    func rotate() -> Grid {
        Self(data: data.map { point in 
            Point(x: point.y, y: yRange.max()! - point.x, val: point.val)
        })
    }

    func transposeToMatch(point: Point) -> Grid {
        let current = data.first(where: { $0.val == point.val })!
        let xDiff = point.x - current.x
        let yDiff = point.y - current.y
        return Self(data: data.map { point in 
            Point(x: point.x + xDiff, y: point.y + yDiff, val: point.val)
        })
    }
}

private func createFirstRow(connections: [Int: [Int]], topLeft: Int, next: Int) -> [Grid<Int>.Point] {
    let distances = getDistances(connections: connections)
    var points = [Grid<Int>.Point(x: 0, y: 0, val: topLeft)]
    var next: Int? = next
    let y = 0
    var x = 1
    while next != nil {
        points.append(Grid<Int>.Point(x: x, y: y, val: next!))
        let candidates = connections[next!]!
            .filter { distances[$0] == distances[next!] } // Same row
            .filter { !points.map(\.val).contains($0) } // Not already added
        if connections[next!]!.count == 2 {
            // We're at a corner
            next = nil
        } else if let c = candidates.first {
            next = c
            x += 1
        } else {
            fatalError()
        }
    }
    return points
}

public let day6 = Solution(
    name: "day6",
    part1: part1,
    part2: part2
)
