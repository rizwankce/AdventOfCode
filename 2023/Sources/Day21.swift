import Algorithms
import Foundation

struct Day21: AdventDay {
    typealias Grid = Grid2d<Character>
    var data: String

    var input: [String] {
        data.lines
    }

    func power(base: Decimal, exponent: Int) -> Decimal {
        var base = base
        var result: Decimal = 1
        for _ in 0..<exponent {
            var product = Decimal()
            NSDecimalMultiply(&product, &result, &base, .plain)
            result = product
        }
        return result
    }

    func gridBfs(_ grid: Grid, _ start: Point, _ maxSteps: Int) -> Int {
        //        def grid_bfs(grid, src, maxdist, get_neighbors=neighbors4):
        //            queue   = deque([(0, src)])
        //            visited = set()
        //            tot = 0
        //            parity = maxdist % 2
        //
        //            while queue:
        //                dist, rc = queue.popleft()
        //                if dist > maxdist:
        //                    break
        //
        //                if rc in visited:
        //                    continue
        //
        //                if dist % 2 == parity:
        //                    tot += 1
        //
        //                visited.add(rc)
        //
        //                for n in filterfalse(visited.__contains__, get_neighbors(grid, *rc, '#')):
        //                    queue.append((dist + 1, n))
        //
        //            return tot
        var queue = [(0, start)]
        var visited: Set<Point> = []
        var total = 0
        let check = maxSteps % 2

        while !queue.isEmpty {
            let current = queue.removeFirst()
            let steps = current.0
            let point = current.1

            if steps > maxSteps {
                break
            }

            if visited.contains(point) {
                continue
            }

            if steps % 2 == check {
                total += 1
            }

            visited.insert(point)

            for n in point.adjacent() {
                //if visited.contains(n) {
                let next = Point(x: n.x % grid.colCount, y: n.y % grid.rowCount)
                if grid.grid[next] != "#" && !visited.contains(next) {
                    queue.append((steps + 1, next))
                }
                //                }
            }
        }

        return total
    }

    func bfs(_ grid: Grid, _ start: Point, _ maxSteps: Int, _ smallGrid: Bool = true) -> Int {
        var possible: Set<Point> = []
        var queue = [start]
        var step = 0
        while true {
            step += 1
            while !queue.isEmpty {
                let current = queue.removeFirst()

                let nexts = current.adjacent()

                for n in nexts {
                    let next = Point(x: n.x % grid.colCount, y: n.y % grid.rowCount)
                    if grid.grid[next] != "#" {
                        possible.insert(next)
                    }
                }
            }
            queue = Array(possible)
            //print("Step: \(step) Possible: \(possible.count)")

            if step == maxSteps {
                break
            }
            else {
                possible = []
            }
        }

        //        for p in possible {
        //            grid.grid[p] = "$"
        //        }
        print(possible.count)
        return possible.count
    }

    func part1() -> Any {
        //return ""
        let grid = Grid(input)
        var start: Point = Point(x: 0, y: 0)
        for x in 0..<grid.colCount {
            for y in 0..<grid.rowCount {
                let p = Point(x: x, y: y)
                if grid.grid[p] == "S" {
                    start = p
                }
            }
        }

        return gridBfs(grid, start, 64)
    }

    func isQuadraticSequence(_ sequence: [Int]) -> Bool {
        guard sequence.count >= 3 else {
            return false  // Quadratic sequences must have at least three terms
        }

        let firstDiff = sequence[1] - sequence[0]
        let secondDiff = sequence[2] - 2 * sequence[1] + sequence[0]

        return secondDiff == firstDiff
    }

    func findNthTermInQuadraticSequence(A: Double, B: Double, C: Double, n: Double) -> Double {
        let nthTerm = (A * (n * n)) + (B * n) + C
        return nthTerm
    }

    func part2() -> Any {
        let grid = Grid(input)
        var start: Point = Point(x: 0, y: 0)
        for x in 0..<grid.colCount {
            for y in 0..<grid.rowCount {
                let p = Point(x: x, y: y)
                if grid.grid[p] == "S" {
                    start = p
                }
            }
        }
        assert(grid.rowCount == grid.colCount)

        let mod = 26_501_365 % grid.rowCount
        print(mod)
        print(mod + grid.rowCount)
        print(mod + (2 * grid.rowCount))
        let a = bfs(grid, start, mod)
        let b = bfs(grid, start, mod + grid.rowCount)
        let c = bfs(grid, start, mod + (2 * grid.rowCount))
        print(a, b, c)
        //        let a = 3847
        //        let b = 34165
        //        let c = 94697
        //        let a = 3847
        //        let b = 42066
        //        let c = 94477

        let d1 = b - a
        let d2 = c - b
        let sd = d2 - d1
        print(d1, d2, sd)

        let first = sd / 2
        let second = d1 - 3 * first
        let third = a - second - first
        print(first, second, third)
        let magic = ceil(Double(26_501_365) / Double(grid.rowCount))
        return findNthTermInQuadraticSequence(
            A: Double(first),
            B: Double(second),
            C: Double(third),
            n: Double(Int64(magic))
        )
    }
}
