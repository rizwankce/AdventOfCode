import Algorithms

struct Day01: AdventDay {
    var data: String

    var lines: [Int] {
        data.split(separator: "\n").map { Int($0)! }
    }

    struct Crates {
        var ogCrates: [Int: [Int]] = [:]
        let max: Int
        let min: Int

        init(_ lines: [Int]) {
            var ids: [Int: Int] = [:]

            for line in lines {
                if ids.keys.contains(line) {
                    ids[line, default: 0] += 1
                }
                else {
                    ids[line] = 1
                }
            }
            max = ids.values.max()!
            min = ids.values.min()!

            for kv in ids {
                var cur = ogCrates[kv.value, default: []]
                cur.append(kv.key)
                ogCrates[kv.value, default: []] = cur
            }
        }

        func commonIds(_ all: [Int]) -> [Int] {
            var mcIds: [Int] = []
            for i in all {
                let v = ogCrates[i]!
                if mcIds.count < 3 {
                    mcIds.append(contentsOf: v)
                }
            }
            return mcIds
        }

        func mostCommon3Ids() -> [Int] {
            commonIds([max, max-1, max-2])
        }

        func leastCommon3Ids() -> [Int] {
            commonIds([min, min+1, min+2])
        }
    }

    func part1() throws -> Any {
        Crates(lines).mostCommon3Ids().reduce(1, *)
    }

    func part2() throws -> Any {
        Crates(lines).leastCommon3Ids().reduce(1, *)
    }
}
