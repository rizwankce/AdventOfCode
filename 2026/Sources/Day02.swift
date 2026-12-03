import Algorithms

struct Day02: AdventDay {
  var data: String

  var lines: String {
      data.trimmingCharacters(in: .newlines)
  }

    func getDistance(_ input: String) -> Int {
        let wps = ["r","o","y","g","b","v"]

        var cur = 0
        var ans = 0
        for s in input {
            var step = 0
            inner: while true {
                var nxt = cur + 1
                if nxt >= wps.count {
                    nxt = nxt % wps.count
                }
                step += 1
                cur = nxt

                if wps[nxt] == String(s) {
                    break inner
                }
            }
            ans += step
        }
        return ans
    }

  func part1() throws -> Any {
      getDistance(lines)
  }

  func part2() throws -> Any {
      let wps = ["r","o","y","g","b","v"]

      func distance(_ a: String, b: String) -> Int {
          var cur = wps.firstIndex(of: a)!
          var step = 0
          inner: while true {
              var nxt = cur + 1
              if nxt >= wps.count {
                  nxt = nxt % wps.count
              }
              step += 1
              cur = nxt

              if wps[nxt] == String(b) {
                  break inner
              }
          }
          return step
      }

      struct Robot: CustomStringConvertible {
          let from: String
          let to: String
          let distance: Int

          var description: String {
              "\(from) -> \(to) = \(distance)"
          }
      }

      var bots: [Robot] = []

      for i in 0 ..< wps.count {
          for j in 0 ..< wps.count {
              let r = Robot(from: wps[i], to: wps[j], distance: distance(wps[i], b: wps[j]))
              bots.append(r)
          }
      }

      var ans = 0
      var cur = "r"
      var input = lines

      while !input.isEmpty {
          // get unique
          let candiates = input.uniqued()
          //print(candiates.map { $0 })

          // get max distance
          var robots = candiates.map { char -> Robot in
              bots.filter { robot in
                  robot.from == cur && robot.to == String(char)
              }.first!
          }

          var max = 0
          var maxR: Robot? = nil
          for r in robots {
              if r.distance > max {
                  max = r.distance
                  maxR = r
              }
          }

          //print(robots.map { "\($0.to) : \($0.distance)"})

          // place it what is nxt
          if let r = maxR {
              //print(r.to)
              ans += r.distance
              cur = r.to
              input.remove(at: input.firstIndex(of: Character(r.to))!)
          }

      }
      return ans
  }
}
