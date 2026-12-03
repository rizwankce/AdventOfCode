import Algorithms
import Foundation

struct Day12: AdventDay {
    var data: String

    struct Region {
        let width: Int
        let length: Int
        let quantity: [Int]

        init(_ line: String) {
            // 4x4: 0 0 0 0 2 0
            let com = line.numbers
            width = com[0]
            length = com[1]
            quantity = Array(com[2...])
        }

        func canfit(_ presents: [Present]) -> Bool {
            let avilable = width * length
            var need = 0

            for (idx, quantity) in quantity.enumerated() {
                if quantity > 0 {
                    need += 9 * quantity
                }
            }
            return avilable >= need
        }
    }

    struct Present {
        let index: Int
        let grid: Grid2d<Character>
        var space: Int = 0

        init(_ line: String) {
            /*
                 0:
                 ###
                 ##.
                 ##.
             */
            let com = line.components(separatedBy: .newlines)
            index = Int(com[0].dropLast())!
            grid = Grid2d(Array(com[1...]))

            space = grid.grid.keys.filter{ grid[$0] == "#" }.count
        }
    }

    func part1() -> Any {
        let com = data
            .trimmingCharacters(in: .newlines)
            .components(separatedBy: "\n\n")

        let presents = com.dropLast()
            .map {
                Present($0)
            }
        let regions = com.last!
            .trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
            .map {
                Region($0)
            }

        return regions.filter { $0.canfit(presents) }.count
    }

    func part2() -> Any {
        return 0
    }
}
