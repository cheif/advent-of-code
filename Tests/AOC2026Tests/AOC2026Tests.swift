import AOC2026
import Testing

@Suite
struct Day1 {
    @Test
    func p1() {
        #expect(
            day1.part1(
                input: """
                    57
                    57
                    55
                    57
                    76
                    78
                    57
                    45
                    43
                    78
                    43
                    76
                    43
                    78
                    57
                    45
                    57
                    76
                    43
                    43
                    76
                    """) == 186276)
    }

    @Test
    func p2() {
        #expect(
            day1.part2(
                input: """
                    57
                    57
                    55
                    57
                    76
                    78
                    57
                    45
                    43
                    78
                    43
                    76
                    43
                    78
                    57
                    45
                    57
                    76
                    43
                    43
                    76
                    """) == 193050)
    }
}
