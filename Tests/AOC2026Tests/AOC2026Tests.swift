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

@Suite
struct Day2 {
    @Test
    func p1() {
        #expect(day2.part1(input: "obbvb") == 16)
        #expect(day2.part1(input: "roygbv") == 11)
        #expect(day2.part1(input: "vbgyor") == 30)
        #expect(day2.part1(input: "vvvvvv") == 35)
    }

    @Test
    func p2() {
        #expect(day2.part2(input: "rybryb") == 32)
        #expect(day2.part2(input: "vrvbvg") == 33)
        #expect(day2.part2(input: "groovyyoyo") == 55)
        #expect(day2.part2(input: "roygbvroygbvroygbv") == 103)
    }
}

@Suite
struct Day3 {
    @Test
    func p1() {
        #expect(
        day3.part1(input: """
            #...#
            .....
            .....
            .....
            #...#
            """) == 1)
        #expect(
        day3.part1(input: """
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
        day3.part2(input: """
            ..#....
            ....#..
            .#....#
            ...#...
            #....#.
            ..#....
            ....#..
            """) == 6)
        #expect(
        day3.part2(input: """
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
    @Test
    func p1() {
        #expect(
        day4.part1(input: """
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
        day4.part2(input: """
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
    @Test
    func p1() {
        #expect(day5.part1(input: "[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268)
    }

    @Test
        func p2() {
        #expect(day5.part2(input: "[9] [*9] [/2] [1->9] [oct] [bksp]") == 35332647)
    }
}
