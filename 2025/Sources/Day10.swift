import Algorithms
import Foundation

struct Day10: AdventDay {
    var data: String

    func parse() -> [Point] {
        data
            .trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
            .map {
                let com = $0.components(separatedBy: ",").map { Int($0)! }
                return Point(x: com[0], y: com[1])
            }
    }

    struct Machine: CustomStringConvertible {
        let lights: [Character]
        let buttons: [[Int]]
        let joltage: [Int]

        init(_ line: String) {
            // [.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
            let com = line.components(separatedBy: " ")
            lights = com[0].dropFirst().dropLast().map { $0 }
            var buttons: [[Int]] = []
            for i in 1 ..< com.count-1 {
                buttons.append(com[i].digits)
            }
            self.buttons = buttons

            joltage = com.last!.numbers
        }

        var description: String {
            "[\(lights.map { $0 })] \(buttons) \(joltage)"
        }

        func solve(_ buttons: [[Int]]) -> Bool {
            var state = (0 ..< lights.count).map { _ in false }

            for button in buttons {
                for i in button {
                    state[i].toggle()
                }
            }

            return state.map { $0 == true ? "#" : "." } == lights
        }

        func configure() -> Int {
            var ans = 0
            outer: for i in 0 ..< buttons.count {
                for combination in buttons.combinations(ofCount: i) {
                    if solve(combination) {
                        //print(combination)
                        ans = combination.count
                        break outer
                    }
                }
            }

            return ans
        }

        func configureJoltage() -> Int {
            // Every subset of buttons pressed once -> (counter increments, presses),
            // grouped by its odd/even pattern (same idea as part 1's lights).
            var combos: [[Int]: [(inc: [Int], presses: Int)]] = [:]
            for mask in 0 ..< (1 << buttons.count) {
                var inc = Array(repeating: 0, count: joltage.count)
                for (b, button) in buttons.enumerated() where mask & (1 << b) != 0 {
                    for i in button { inc[i] += 1 }
                }
                combos[inc.map { $0 % 2 }, default: []].append((inc, mask.nonzeroBitCount))
            }

            // f(t) = min |S| + 2 * f((t - inc(S)) / 2)
            // over subsets S whose odd/even pattern matches t and that don't overshoot t.
            var memo: [[Int]: Int] = [:]
            func f(_ target: [Int]) -> Int {
                if target.allSatisfy({ $0 == 0 }) { return 0 }
                if let cached = memo[target] { return cached }
                var best = 1_000_000   // not Int.max: `2 * best` would overflow and crash
                for (inc, presses) in combos[target.map { $0 % 2 }] ?? []
                where zip(inc, target).allSatisfy({ $0 <= $1 }) {
                    let half = zip(target, inc).map { ($0 - $1) / 2 }
                    best = min(best, presses + 2 * f(half))
                }
                memo[target] = best
                return best
            }

            return f(joltage)
        }
    }

    func part1() -> Any {
        data
            .trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
            .map { Machine($0) }
            .map { $0.configure() }.reduce(0, +)
    }

    func part2() -> Any {
        data
            .trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
            .map { Machine($0) }
            .map { $0.configureJoltage() }.reduce(0, +)
    }
}
