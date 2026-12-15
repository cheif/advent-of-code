import Algorithms
import Shared

private func part1(input: String) -> Int {
    let instructions = parse(input: input)
    return instructions.run(acc: 2026)
}

private func part2(input: String) -> Int {
    let instructions = parse(input: input)
    let inputs = instructions.reversed().reductions(Set([2026])) { outputs, instruction in
        let inputs = outputs.flatMap { instruction.inputsThatGive(output: $0) }
        print(instruction, inputs.count)
        return Set(inputs)
    }
    // let naive = (0..<1000).filter { instructions.run(acc: $0) == 2026 }
    // let test = instructions.reductions(Set(naive)) { inputs, instruction in 
    //     let outputs = inputs.map { instruction.run(input: $0) }
    //     return Set(outputs)
    // }
    // for (i, input, i2) in zip3([Instruction.add(0, nil)] + instructions.reversed(), inputs, test.reversed()) {
    //     print(i)
    //     print(input.sorted())
    //     print(i2.sorted())
    //     print("")
    // }
    return inputs.last!.count
}

private func parse(input: String) -> [Instruction] {
    input.split(whereSeparator: \.isNewline).map { Instruction.parse(String($0)) }
}

private extension Collection<Instruction> {
    func run(acc: Int) -> Int {
        guard let instruction = self.first else {
            return acc
        }
        return self.dropFirst().run(acc: instruction.run(input: acc))
    }
}

private extension Instruction.Condition? {
    func fulfilled(by acc: Int) -> Bool {
        self.map { $0.fulfilled(by: acc) } ?? true
    }
}

private extension Instruction.Condition {
    func fulfilled(by acc: Int) -> Bool {
        switch self {
            case .lt(let int): acc < int
            case .gt(let int): acc > int
        }
    }
}

private extension Instruction {
    func inputsThatGive(output: Int) -> Set<Int> {
        switch self {
            case .add(let int, .none):
                return Set([output - int])
            case .sub(let int, .none):
                return Set([int - output])
            case .add(let int, .some(let condition)):
                let input = output - int
                var res = Set<Int>()
                if condition.fulfilled(by: input) {
                    res.update(with: input)
                } 
                if !condition.fulfilled(by: output) {
                    res.update(with: output)
                }
                return res
            case .sub(let int, let condition):
                let input = int - output
                var res = Set<Int>()
                if condition.fulfilled(by: input) {
                    res.update(with: input)
                } 
                if !condition.fulfilled(by: output) {
                    res.update(with: output)
                }
                return res
        }
    }

    func run(input: Int) -> Int {
        switch self {
            case .add(let int, let condition) where condition.fulfilled(by: input):
                return input + int
            case .sub(let int, let condition) where condition.fulfilled(by: input):
                return int - input
            default:
                return input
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
