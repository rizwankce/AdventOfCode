import Algorithms
import Foundation

struct Day11: AdventDay {
    var data: String

    func parse() -> [String: [String]] {
        // aaa: you hhh
        var result: [String: [String]] = [:]
        data
            .trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
            .forEach {
                let com = $0.components(separatedBy: ":")
                let key = com[0].trimmingCharacters(in: .whitespaces)
                let value = com[1]
                    .trimmingCharacters(in: .whitespaces)
                    .components(separatedBy: " ")
                result[key] = value
            }
        return result
    }



    func part1() -> Any {
        let input = parse()

        var queue: [String] = ["you"]
        let target = "out"
        var paths = 0
        while !queue.isEmpty {
            let current = queue.removeFirst()

            if current == target {
                paths += 1
            }

            for n in input[current] ?? [] {
                queue.append(n)
            }
        }
        return paths
    }

    func part2() -> Any {
        let input = parse()
        struct State: Hashable {
            let at: String
            let hasFFT: Bool
            let hasDAC: Bool

            static let start: State = .init("svr", false, false)

            init(_ at: String, _ hasFFT: Bool, _ hasDAC: Bool) {
                self.at = at
                self.hasFFT = hasFFT
                self.hasDAC = hasDAC
            }
        }
        var cache: [State: Int] = [:]
        func numberOfPaths(_ state: State) -> Int {
            if cache.keys.contains(state) {
                return cache[state]!
            }

            if state.at == "out" {
                let ans = state.hasDAC && state.hasFFT ? 1 : 0
                cache[state] = ans
                return ans
            }

            var paths = 0

            for n in input[state.at] ?? [] {
                let fft = n == "fft" || state.hasFFT
                let dac = n == "dac" || state.hasDAC
                let newPaths = numberOfPaths(State(n, fft, dac))
                paths += newPaths
            }
            cache[state] = paths
            return paths
        }

        return numberOfPaths(State.start)
    }
}
