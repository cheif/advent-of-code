import Algorithms
import Shared

private func part1(input: String) -> Int {
    let grids = input.split(separator: "\n\n").map { Grid(string: String($0)) }
    return grids.map { $0.fastestPaths() }.reduce(1, *)
}

private func part2(input: String) -> Int {
    let grids = input.split(separator: "\n\n").map { Grid(string: String($0)) }
    return grids.map { $0.fastestPathsBroadcast() }.reduce(1, *)
}

private extension Grid<Character> {
    func fastestPaths() -> Int {
        let starts = data.filter { $0.val == "@" }
        let ends = data.filter { $0.val == "S" }
        return starts
            .map { start in fastestPath(start: start, ends: ends) }
            .reduce(0, +)
    }

    private func fastestPath(start: Point, ends: Set<Point>) -> Int {
        func distanceToClosestEnd(_ position: Position) -> Int {
            ends.map { $0.position.distance(to: position) }.min()!
        }
        let path: [Position]? = aStar(
            start: start.position, 
            finished: { distanceToClosestEnd($0) == 0 }, 
            estimatedCostToFinish: { distanceToClosestEnd($0) }, 
            candidates: { position -> [(Position, cost: Int)] in
                let candidates = self.neighbours(to: position)
                    .map(\.value)
                    .filter { $0.val != "#" }
                    .map { ($0.position, cost: 1) }
                return candidates
            })
        return path!.count - 1
    }
}

private extension Grid<Character> {
    func fastestPathsBroadcast() -> Int {
        let robots = data.filter { $0.val == "@" }.map(\.position).sorted(by: { $0.x < $1.x })
        let ends = data.filter { $0.val == "S" }.map(\.position).sorted(by: { $0.x < $1.x })
        let grid = Grid(data: data.map { point in
            if point.val == "@" {
                return Point(x: point.x, y: point.y, val: ".")
            } else {
                return point
            }
        })
        func distanceToClosestEnd(_ position: Position) -> Int {
            ends.map { $0.distance(to: position) }.min()!
        }

        let presses: [[Position]]? = aStar(
            start: robots, 
            finished: { robots in 
                zip(robots, ends).allSatisfy { $0 == $1 }
            },
            estimatedCostToFinish: { robots in
                zip(robots, ends).map { $0.distance(to: $1) }.max()! 
            }, 
            // log: { print($0) },
            candidates: { robots in
                let newPositions = Set(Direction.allCases.map { direction in 
                    robots.map { robot in 
                        let moved = robot.move(in: direction)
                        if grid.points[moved]!.val != "#" {
                            return moved
                        } else {
                            return robot
                        }
                    }
                })
                return newPositions.map { ($0, 1) }
            })
        // print("ends", ends)
        // print(presses!.last)
        // print(presses!.count)
        return presses!.count - 1
    }

    func distancesToEnd() -> [Int] {
        let starts = data.filter { $0.val == "@" }.map(\.position)
        let ends = data.filter { $0.val == "S" }.map(\.position)
        func distanceToClosestEnd(_ position: Position) -> Int {
            ends.map { $0.distance(to: position) }.min()!
        }
        return starts.map(distanceToClosestEnd)
    }

    func isFinished() -> Bool {
        distancesToEnd().allSatisfy { $0 == 0 }
    }

    func moveRobots(direction: Direction) -> Self {
        let robots = data.filter { $0.val == "@" }
        let moved = robots.map { $0.move(in: direction) }
        return Self(data: data.filter { !robots.contains($0) }.union(moved))
    }
}

public let day10 = Solution(
    name: "day10",
    part1: part1,
    part2: part2
)
