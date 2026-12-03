import Algorithms

struct Day03: AdventDay {
    var data: String

    var lines: [String] {
        data.trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
    }

    struct Map {
        var trees: [Point] = []
        let grid: Grid2d<Character>

        init(_ input: [String]) {
            self.grid = Grid2d<Character>(input)
            trees = grid.grid.keys.filter {
                grid[$0] == "#"
            }
        }

        func isDiagonalSquare(_ p1: Point, _ p2: Point) -> Bool {
            let a = p2.x - p1.x
            let b = p2.y - p1.y

            // -b,a
            let p3 = Point(x: p2.x - b, y: p2.y + a)

            // -a,-b
            let p4 = Point(x: p3.x - a, y: p3.y - b)

            let t = [p1,p2,p3,p4].filter {
                grid[$0] == "#"
            }.count == 4

            if t {
                //print(p1,p2,p3,p4,a,b)
            }
            return t
        }

        func isSquare(_ p1: Point, _ p2: Point) -> Bool {
            // find side length
            let s = p2.y - p1.y

            // find p3, p4
            let p3 = Point(x: p1.x + s, y: p1.y)
            let p4 = Point(x: p2.x + s, y: p2.y)
            //print(p1,p2,p3,p4,s)
            // check if its square
            return [p1,p2,p3,p4].filter {
                grid[$0] == "#"
            }.count == 4
        }


        func numberOfSquares(_ allowRoatedSquares: Bool = false) -> Int {
            var ans = 0
            for tree in trees {
                if allowRoatedSquares {
                    // Only pair with other trees whose edge vector (a, b) has a >= 0, b > 0
                    for p in trees where p.y > tree.y && p.x >= tree.x {
                        if isDiagonalSquare(tree, p) {
                            ans += 1
                        }
                    }
                }
                else {
                    for y in tree.y ..< grid.colCount {
                        let p = Point(x: tree.x, y: y)
                        if grid[p] == "#" && p != tree {
                            if isSquare(tree, p) {
                                ans += 1
                            }
                        }
                    }
                }
            }
            return ans
        }
    }
    func part1() throws -> Any {
        Map(lines).numberOfSquares()
    }

    func part2() throws -> Any {
        Map(lines).numberOfSquares(true)
    }
}
