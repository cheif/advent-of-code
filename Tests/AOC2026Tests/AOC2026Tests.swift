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

@Suite
struct Day7 {
    let solution = day7
    @Test
    func p1() {
        #expect(
            solution.part1(
                input: """
                    A is at 10606,13707
                    B is +17,-161 from A
                    C is -91,+60 from D
                    E is at 10379,13888
                    G is +0,-0 from H
                    SHOVEL is between F and C
                    F is at 9960,13817
                    D is between E and B
                    """) == "10185,13797")
    }

    @Test
    func p2() {
        #expect(
            solution.part2(
                input: """
                    """) == "")
    }
}

@Suite
struct Day8 {
    let solution = day8
    @Test
    func p1() {
        #expect(
            solution.part1(
                input: """
                    Seed: abcde
                    Password start: 60
                    Password length: 8
                    """) == "dceacbed")
    }

    @Test
    func p2() {
        #expect(
            solution.part2(
                input: """
                    Seed: abcde
                    Password start: 60
                    Password length: 8
                    """) == "edebcaac")
    }
}

@Suite
struct Day9 {
    let solution = day9
    let input = """
    ...#..
    ......
    F...F.
    L..7..
    ......
    ...#..
    """
    let input2 = """
    ..........
    .|.F..|...
    ..|....-..
    ...L.F-..J
    L...#...-.
    .....-...|
    ..7#L..|..
    |.........
    ..||..-.-.
    ..........
    """
    @Test
    func p1() {
        #expect(solution.part1(input: input) == 290521)
        #expect(solution.part1(input: input2) == 1853455)
    }

    @Test
    func p2() {
        #expect(
            solution.part2(
                input: """
                    """) == 0)
    }
}

@Suite
struct Day10 {
    let solution = day10
    let input = """
        ###################
        #@#...#@....#@....#
        #.#.#.#.###.#.#####
        #...#.#.#.#.#.#...#
        #.#####.#.#.#.#.#.#
        #....S#...#S#...#S#
        ###################

        #########################
        #@..#.#@....#@..#.#@....#
        #.###.#.#####.#.#.#####.#
        #.....#.#...#.#.#.#.#...#
        #####.#.#.###.###.#.#.###
        #....S#....S#....S#....S#
        #########################

        #########################
        #@..#...#@....#.#@......#
        #.#.#.#.#.#####.#.#.#####
        #.#...#.#.#.....#.#.....#
        #.#######.#.###.#.#####.#
        #...#...#.#...#.#.#...#.#
        #.#.#.###.###.#.#.###.#.#
        #.#....S#.....#S#...#..S#
        #########################
        """
    @Test
    func p1() {
        #expect(
            solution.part1(input: input) == 48384)
    }

    @Test
    func p2() {
        #expect(
            solution.part2(input: input) == 21 * 16 * 34)
    }
}

@Suite
struct Day11 {
    let solution = day11
    let input = """
        acc = acc + 48 if acc < 460
        acc = 1538 - acc
        acc = 2109 - acc if acc > 1055
        acc = acc + 513
        acc = acc + -8 if acc > 1554
        acc = 3937 - acc
        acc = 4773 - acc if acc > 2385
        acc = acc + 1 if acc > 2380
        acc = 4765 - acc if acc < 2382
        acc = acc + -1 if acc < 2384
        acc = 4769 - acc if acc < 2385
        acc = acc + -359
        """
    @Test
    func p1() {
        #expect(
            solution.part1(input: input) == 3545)
    }

    @Test
    func p2() {
        #expect(
            solution.part2(input: input) == 40)
    }
}
