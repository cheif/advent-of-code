import Algorithms
import Shared

private func part1(input: String) -> String {
    let locations = parseLocations(input: input)
    let res = locations.resolveLocation(for: "SHOVEL")
    return "\(res.x),\(res.y)"
}

private func part2(input: String) -> String {
    return ""
    let locations = parseLocations(input: input)
    let res = locations.resolveLocation(for: "X")
    return "\(res.x),\(res.y)"
}

private func parseLocations(input: String) -> [String: [Location]] {
    input.split(whereSeparator: \.isNewline)
        .map { line in 
            let split = line.split(separator: " is ")
            return (String(split[0]), Location.from(split[1]))
        }
        .grouped(by: \.0)
        .mapValues { $0.map(\.1) }

}

private enum Location {
    case at(Position)
    case from(String, Position)
    case between(String, String)

    static func from(_ str: Substring) -> Location {
        let split = str.split(separator: " ")
        switch (split[0]) {
        case "at":
            return .at(Position(string: split[1])!)
        case "between":
            return .between(String(split[1]), String(split[3]))
        default:
            return .from(String(split[2]), Position(string: split[0])!)
        }
    }
}

private extension [String: [Location]] {
    func resolveLocation(for str: String, visited: [String] = []) -> Position {
        _resolveLocation(for: str, visited: [])!
    }

    func _resolveLocation(for str: String, visited: [String]) -> Position? {
        let loc = self[str]?.first
        switch loc {
        case .none:
            break
        case .at(let position): 
            return position
        case .from(let other, let diff):
            // if visited.contains(other) {
            //     break
            // }
            let otherLoc = resolveLocation(for: other)
            return Position(
                x: otherLoc.x + diff.x,
                y: otherLoc.y + diff.y
            )
        case .between(let lhs, let rhs):
            let lhsLoc = resolveLocation(for: lhs)
            let rhsLoc = resolveLocation(for: rhs)
            return Position(
                x: (lhsLoc.x + rhsLoc.x) / 2,
                y: (lhsLoc.y + rhsLoc.y) / 2
            )
        }
        // Need to work backwards from a between location
        return resolveBackwards(for: str, visited: visited)
    }

    func betweens() -> [(key: String, a: String, b: String)] {
        flatMap { key, locations in 
            locations.compactMap { loc in 
                if case .between(let lhs, let rhs) = loc {
                    return (key, lhs, rhs)
                } else {
                    return nil
                }
            }
        }
    }

    func reverseFroms() -> [(a: String, b: String, diff: Position)] {
        flatMap { a, locations in 
            locations.compactMap { loc in
                if case .from(let b, let diff) = loc {
                    return (b, a, Position(x: -diff.x, y: -diff.y))
                } else {
                    return nil
                }
            }
        }
    }

    func resolveBackwards(for str: String, visited: [String]) -> Position? {
        let visited = visited + [str]
        let betweenMatches = self.betweens().compactMap { key, a, b -> Position? in 
            let toMatch: String
            if a == str {
                toMatch = b
            } else if b == str {
                toMatch = a
            } else {
                return nil
            }
            let samePosition = betweens()
                .filter { $0.key == key }
                .compactMap {
                    if $0.a == toMatch {
                        return $0.b
                    } else if $0.b == toMatch {
                        return $0.a
                    } else {
                        return nil
                    }
                }
            
                print(str, toMatch, samePosition)
            return samePosition
            .filter { !visited.contains($0) }
            .compactMap { _resolveLocation(for: $0, visited: visited) }
            .first
        }
        print("between", str, visited, betweenMatches)
        let reverseCandidates = reverseFroms()
            .filter { a, b, _ in a == str && !visited.contains(b) }
        print("candidates", reverseCandidates)
        let reverseFromMatches = reverseCandidates
            .compactMap { _, b, diff in 
                print("checking", b)
                if let pos = _resolveLocation(for: b, visited: visited) {
                    return Position(x: pos.x + diff.x, y: pos.y + diff.y)
                } else {
                    return nil
                }
            }
            
        print("between", betweenMatches, reverseFromMatches)
        return betweenMatches.first
        // let betweens = self.flatMap { key, locations in 
        //     let matches = locations.compactMap { loc in 
        //         switch loc {
        //         case .between(let lhs, let rhs):
        //             lhs == str || rhs == str {
        //                 return (lhs, rhs)
        //             } else {
        //                 return nil
        //             }
        //     }
        //     return matches.map { (key, $0) }
        // }
        // print(str, visited)
        // print(betweens)
        // for (key, rhs) in betweens {
        //     let others = self[key]!.compactMap { loc in 
        //         if case .between(let lhs, let rhs) = loc {
        //             return (lhs, rhs)
        //         } else {
        //             return nil
        //         }
        //     }
        //     guard others.count == 2 else { continue }
        //     let candidate: String?
        //     if others[0] == rhs {
        //         if others[0].0 == str {
        //             candidate = others[1].0
        //         } else {
        //             candidate = others[1].1
        //         }
        //     } else if others[1] == rhs {
        //         if others[1].0 == str {
        //             candidate = others[0].0
        //         } else {
        //             candidate = others[0].1
        //         }
        //     } else {
        //         candidate = nil
        //     }
        //     print(candidate)
        //     if let candidate, 
        //         !visited.contains(candidate), 
        //         let loc = _resolveLocation(for: candidate, visited: visited) {
        //         return loc
        //     }
        // }
        return nil
        fatalError()
        let loc = self.compactMap { key, locations in 
            let match = locations.compactMap  { location in 
                if case .between(let lhs, let rhs) = location {
                    if lhs == str {
                            return rhs
                    } else if rhs == str {
                        return lhs
                    } else {
                        return nil
                    }
                } else {
                    return nil
                }
            }.first
            if let match {
                return (key, match)
            } else {
                return nil
            }
        }
        return Position(x: 0, y: 0)
    }
}

public let day7 = Solution(
    name: "day7",
    part1: part1,
    part2: part2
)
