import Algorithms
import Shared

private func part1(input: String) -> Int {
    let instructions = parse(input: input)
    return instructions.run(acc: 2026)
}

private func part2(input: String) -> Int {
    return 0
}

private func parse(input: String) -> [Instruction] {
    input.split(whereSeparator: \.isNewline).map { Instruction.parse(String($0)) }
}

private extension Collection<Instruction> {
    func run(acc: Int) -> Int {
        guard let instruction = self.first else {
            return acc
        }
        let new: Int
        switch instruction {
            case .add(let int, let condition) where condition.fulfilled(by: acc):
                new = (acc + int)
            case .sub(let int, let condition) where condition.fulfilled(by: acc):
                new = (int - acc)
            default:
                new = acc
        }
        return self.dropFirst().run(acc: new)
    }
}

private extension Instruction.Condition? {
    func fulfilled(by acc: Int) -> Bool {
        switch self {
            case .none: true
            case .lt(let int): acc < int
            case .gt(let int): acc > int
        }
    }
}

private enum Instruction {
    case add(Int, Condition?)
    case sub(Int, Condition?)

    enum Condition {
        case lt(Int)
        case gt(Int)
    }

    static func parse(_ input: String) -> Self {
        let splits = Array(input.split(separator: " ").dropFirst(2))
        let condition: Condition?
        switch(splits[safe: 5]) {
            case .none: condition = nil
            case "<": condition = .lt(Int(splits[6])!)
            case ">": condition = .gt(Int(splits[6])!)
            default: fatalError(input)
        }
        switch(splits[1]) {
            case "+": return .add(Int(splits[2])!, condition)
            case "-": return .sub(Int(splits[0])!, condition)
            default: fatalError(input)
        }
    }
}

public let day11 = Solution(
    name: "day11",
    part1: part1,
    part2: part2
)
