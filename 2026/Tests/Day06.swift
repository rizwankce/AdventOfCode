import Testing

@testable import AdventOfCode

struct Day06Tests {
  let testData = """

    """

  @Test(.disabled("Not solved yet")) func testPart1() async throws {
    let challenge = Day06(data: testData)
    #expect(String(describing: try challenge.part1()) == "")
  }

  @Test(.disabled("Not solved yet")) func testPart2() async throws {
    let challenge = Day06(data: testData)
    #expect(String(describing: try challenge.part2()) == "")
  }
}
