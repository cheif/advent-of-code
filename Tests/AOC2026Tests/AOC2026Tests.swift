import AOC2026
import Testing

@Suite
struct Day1 {
    let solution = day1
    @Test
    func p1() {
        #expect(
            solution.part1(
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
            solution.part2(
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

@Suite
struct Day2 {
    let solution = day2
    @Test
    func p1() {
        #expect(solution.part1(input: "obbvb") == 16)
        #expect(solution.part1(input: "roygbv") == 11)
        #expect(solution.part1(input: "vbgyor") == 30)
        #expect(solution.part1(input: "vvvvvv") == 35)
    }

    @Test
    func p2() {
        #expect(solution.part2(input: "rybryb") == 32)
        #expect(solution.part2(input: "vrvbvg") == 33)
        #expect(solution.part2(input: "groovyyoyo") == 55)
        #expect(solution.part2(input: "roygbvroygbvroygbv") == 103)
    }
}

@Suite
struct Day3 {
    let solution = day3
    @Test
    func p1() {
        #expect(
            solution.part1(
                input: """
                    #...#
                    .....
                    .....
                    .....
                    #...#
                    """) == 1)
        #expect(
            solution.part1(
                input: """
                    #.#.#
                    .....
                    #.#.#
                    .....
                    #.#.#
                    """) == 5)
    }

    @Test
    func p2() {
        #expect(
            solution.part2(
                input: """
                    ..#....
                    ....#..
                    .#....#
                    ...#...
                    #....#.
                    ..#....
                    ....#..
                    """) == 6)
        #expect(
            solution.part2(
                input: """
                    #######
                    #######
                    #######
                    #######
                    #######
                    #######
                    #######
                    """) == 196)
    }
}

@Suite
struct Day4 {
    let solution = day4
    @Test
    func p1() {
        #expect(
            solution.part1(
                input: """
                    rgbrgbrgbr
                    ?rv
                    o??v???y
                    ??bg?v??
                    ??b?????
                    ???
                    """) == 16)
    }

    @Test
    func p2() {
        #expect(
            solution.part2(
                input: """
                    rro??
                    ?g
                    ?g???
                    ??r?????
                    ??g?
                    ??
                    yy?v?o
                    ???v
                    b?g??
                    ?y??v?or
                    ????r?o
                    ??
                    ?????
                    ?r??v?r
                    """) == 16)
    }
}

@Suite
struct Day5 {
    let solution = day5
    @Test
    func p1() {
        #expect(solution.part1(input: "[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268)
    }

    @Test
    func p2() {
        #expect(solution.part2(input: "[9] [*9] [/2] [1->9] [oct] [bksp]") == 35_332_647)
    }
}

@Suite
struct Day6 {
    let solution = day6
    @Test
    func p1() {
        #expect(
            solution.part1(
                input: """
                    7-8
                    6-9,8
                    1-4,6
                    5-7,6,2
                    9-2,4
                    3-1
                    8-3
                    """) == "6")
    }

    @Test
    func p2() {
        #expect(
            solution.part2(
                input: """
                    7-8
                    6-9,8
                    1-4,6
                    5-7,6,2
                    9-2,4
                    3-1
                    8-3
                    """) == "12,22")
    }
}
