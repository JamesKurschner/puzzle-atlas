import XCTest
@testable import PuzzleKit

final class PuzzleKitTests: XCTestCase {
    func testWordBankIsClean() {
        XCTAssertGreaterThan(WordBank.all.count, 300)
        for e in WordBank.all {
            XCTAssertTrue(e.word.allSatisfy { $0 >= "A" && $0 <= "Z" }, e.word)
            XCTAssertFalse(e.clue.isEmpty)
        }
        XCTAssertGreaterThanOrEqual(WordBank.themes.count, 10)
    }

    func testCrosswordIsValidAndDeterministic() {
        for d in Difficulty.allCases {
            for n in 1...25 {
                let seed = PuzzleSeed.level(gameID: "crossword", difficulty: d, number: n)
                let a = CrosswordGenerator().generate(seed: seed, difficulty: d)
                let b = CrosswordGenerator().generate(seed: seed, difficulty: d)
                XCTAssertEqual(a, b, "same seed must give same puzzle")
                assertValid(a, difficulty: d)
            }
        }
    }

    private func assertValid(_ x: Crossword, difficulty: Difficulty) {
        let s = CrosswordGenerator.Settings.forDifficulty(difficulty)
        XCTAssertLessThanOrEqual(x.rows, s.maxSize)
        XCTAssertLessThanOrEqual(x.cols, s.maxSize)
        XCTAssertGreaterThanOrEqual(x.clues.count, difficulty == .easy ? 5 : 8)
        // Every answer reads correctly from the grid.
        for c in x.clues {
            let read = String(c.cells.map { x.letter(at: $0) ?? "?" })
            XCTAssertEqual(read, c.answer)
        }
        // Every run of 2+ open cells in the grid is a clue (no accidental words).
        let starts = Set(x.clues.map { "\($0.start.row),\($0.start.col),\($0.axis)" })
        for axis in [Axis.across, .down] {
            let d = axis.delta
            for r in 0..<x.rows {
                for c in 0..<x.cols {
                    let p = GridPoint(r, c)
                    guard x.isOpen(p), !x.isOpen(GridPoint(r - d.dr, c - d.dc)) else { continue }
                    if x.isOpen(GridPoint(r + d.dr, c + d.dc)) {
                        XCTAssertTrue(starts.contains("\(r),\(c),\(axis)"), "stray word at \(r),\(c) \(axis)")
                    }
                }
            }
        }
        // Grid is connected.
        var seen = Set<GridPoint>()
        var stack = [x.clues[0].start]
        while let p = stack.popLast() {
            guard x.isOpen(p), seen.insert(p).inserted else { continue }
            stack += [GridPoint(p.row + 1, p.col), GridPoint(p.row - 1, p.col), GridPoint(p.row, p.col + 1), GridPoint(p.row, p.col - 1)]
        }
        XCTAssertEqual(seen.count, x.openCellCount)
        // Encodes and decodes.
        let data = try! JSONEncoder().encode(x)
        XCTAssertEqual(try! JSONDecoder().decode(Crossword.self, from: data), x)
    }

    func testWordSearch() {
        for d in Difficulty.allCases {
            for n in 1...20 {
                let ws = WordSearchGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertGreaterThanOrEqual(ws.words.count, d == .easy ? 5 : 7, ws.theme)
                for w in ws.words {
                    XCTAssertEqual(w.cells.map { ws.grid[$0.row][$0.col] }.joined(), w.word)
                    XCTAssertEqual(ws.match(from: w.cells.last!, to: w.cells.first!), w)
                }
                XCTAssertEqual(ws, WordSearchGenerator.generate(seed: UInt64(n), difficulty: d))
            }
        }
    }

    func testSudokuUniqueAndConsistent() {
        for d in Difficulty.allCases {
            for n in 1...5 {
                let s = SudokuGenerator.generate(seed: UInt64(n * 31), difficulty: d)
                var g = s.givens
                XCTAssertEqual(SudokuSolver.countSolutions(&g, limit: 2), 1)
                for i in 0..<81 {
                    if s.givens[i] != 0 { XCTAssertEqual(s.givens[i], s.solution[i]) }
                    for p in Sudoku.peers(of: i) { XCTAssertNotEqual(s.solution[i], s.solution[p]) }
                }
                XCTAssertEqual(s, SudokuGenerator.generate(seed: UInt64(n * 31), difficulty: d))
            }
        }
    }

    func testNonogramUniqueByLogic() {
        for d in Difficulty.allCases {
            for n in 1...10 {
                let p = NonogramGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertEqual(NonogramSolver.solveByLines(p), p.solution)
                XCTAssertTrue(p.isSolved(by: p.solution))
            }
        }
    }

    func testLightsOutSolvable() {
        for d in Difficulty.allCases {
            var b = LightsOutGenerator.generate(seed: 7, difficulty: d)
            XCTAssertFalse(b.isSolved)
            for p in b.solutionPresses { b.press(p) }
            XCTAssertTrue(b.isSolved)
        }
    }

    func testPrintSampleCrossword() {
        let x = CrosswordGenerator().generate(seed: PuzzleSeed.daily(gameID: "crossword", year: 2026, month: 12, day: 18), difficulty: .medium)
        for row in x.solution { print(String(row.map { $0 ?? "." })) }
        for c in x.across { print("\(c.number)A \(c.clue) (\(c.length)) = \(c.answer)") }
        for c in x.down { print("\(c.number)D \(c.clue) (\(c.length)) = \(c.answer)") }
    }
}
