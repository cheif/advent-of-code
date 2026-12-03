import Algorithms
import Shared

private func part1(input: String) -> Int {
    let grid = Grid(string: input)
    let squares = grid.getSquares(rotations: 0...0)
    return squares.count
}

private func part2(input: String) -> Int {
    let grid = Grid(string: input)
    let squares = grid.getSquares(rotations: grid.xRange)
    return squares.count
}

private extension Grid<Character> {
    typealias Square = (Position, Position, Position, Position)

    func getSquares(rotations: ClosedRange<Int>) -> [Square] {
        let cornerCandidates = Set(points.filter { $0.value.val == "#" }.map(\.key))
        let byY = cornerCandidates.grouped(by: \.y)
        let squares = cornerCandidates.flatMap { topLeft in 
            rotations.flatMap { rotation in
                let topRightCandidates = byY[topLeft.y + rotation, default: []].filter { $0.x > topLeft.x }
                return topRightCandidates.compactMap { topRight -> Square? in 
                    let diff = topRight.x - topLeft.x
                        let bottomLeft = Position(x: topLeft.x - rotation, y: topLeft.y + diff)
                        let bottomRight = Position(x: topRight.x - rotation, y: topRight.y + diff)
                        guard cornerCandidates.contains(bottomLeft) && cornerCandidates.contains(bottomRight) else {
                            return nil
                        }
                    return (topLeft, topRight, bottomLeft, bottomRight)
                }
            }
        }
        return squares
    }
}

public let day3 = Solution(
    name: "day3",
    part1: part1,
    part2: part2
)
