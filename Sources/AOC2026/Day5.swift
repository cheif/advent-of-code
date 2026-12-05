import Algorithms
import Shared

private func part1(input: String) -> Int {
    let buttons = input.trimmingCharacters(in: .newlines).split(separator: " ").map(Button.parse)
    let candidates: [[Button]] = [[]]
    + buttons.map { [$0] }
    + buttons.flatMap { a in buttons.map { b in [a, b] }}
    + buttons.flatMap { a in buttons.flatMap { b in buttons.map { c in [a, b, c] }}}

    let results = candidates.map { combs in
        (combs: combs, res: combs.reduce(0) { $0.press(button: $1)})
    }
    let byRes = results.grouped(by: \.res)
    // for (res, combs) in byRes.sorted(by: { $0.key < $1.key }) {
    //     print(res)
    //     for c in combs {
    //         print("  \(c.combs)")
    //     }
    // }
    // 24121 is too high
    return byRes.keys.reduce(0, +)
}

private func part2(input: String) -> Int {
    let buttons = input.trimmingCharacters(in: .newlines).split(separator: " ").map(Button.parse)
    var seen = Set([0])
    var toTest = Set([0])
    while let next = toTest.popFirst() {
        let candidates = buttons
            .map { next.press(button: $0) }
            .filter { $0 < 10_000 }
            .filter { !seen.contains($0) }
        seen.formUnion(candidates)
        toTest.formUnion(candidates)
    }
    return seen.reduce(0, +)
}

private extension Int {
    func press(button: Button) -> Int {
        switch button {
            case .append(let int):
                return self * 10 + int
                case .multiply(let int):
                return self * int
                case .divide(let int):
                return Int((Float(self) / Float(int)).rounded(.towardZero))
                case .replace(let search, let replace):
                return Int(String(self).replacing(String(search), with: String(replace)))!
                case .oct:
                return Int(String(self, radix: 8))!
                case .bksp:
                return Int(String(self).dropLast()) ?? 0
        }
    }
}

private enum Button: CustomStringConvertible {
    case append(Int)
    case multiply(Int)
    case divide(Int)
    case replace(Int, Int)
    case oct
    case bksp

    static func parse(_ str: Substring) -> Button {
        let trimmed = str.dropFirst().dropLast()
        if let int = Int(trimmed) {
            return .append(int)
        } else if trimmed.first == "*" {
            return .multiply(Int(trimmed.dropFirst())!)
        } else if trimmed.first == "/" {
            return .divide(Int(trimmed.dropFirst())!)
        } else if trimmed.contains("->") {
            return .replace(Int(trimmed.first!)!, Int(trimmed.last!)!)
        } else if trimmed == "oct" {
            return .oct
        } else if trimmed == "bksp" {
            return .bksp
        } else {
            fatalError("Could not parse: \(str), trimmed: \(trimmed) --")
        }
    }

    var description: String {
        switch self {
            case .append(let int): "[\(int)]"
            case .multiply(let int): "[*\(int)]"
            case .divide(let int): "[/\(int)]"
            case .replace(let a, let b): "[\(a)->\(b)]"
            case .oct: "[oct]"
            case .bksp: "[bksp]"
        }
    }
}

private extension Int {
    init?(_ chr: Character) {
        self.init(String(chr))
    }
}

public let day5 = Solution(
    name: "day5",
    part1: part1,
    part2: part2
)
