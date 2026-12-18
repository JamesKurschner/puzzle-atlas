import XCTest
@testable import PuzzleKit

final class PuzzleKitTests: XCTestCase {
    func testWordBankIsClean() {
        XCTAssertGreaterThanOrEqual(WordBank.all.count, 4900)
        for e in WordBank.all {
            XCTAssertTrue(e.word.allSatisfy { $0 >= "A" && $0 <= "Z" }, e.word)
            XCTAssertTrue((3...10).contains(e.word.count), e.word)
            XCTAssertFalse(e.clue.isEmpty)
            // A clue must never give away its own answer.
            XCTAssertFalse(e.clue.uppercased().split(whereSeparator: { !$0.isLetter }).contains(Substring(e.word)), e.word)
        }
        XCTAssertGreaterThanOrEqual(WordBank.themes.count, 10)
    }

    func testManyCrosswordsWithFullWordList() {
        var used = Set<String>()
        for d in Difficulty.allCases {
            let target = CrosswordGenerator.Settings.forDifficulty(d).targetWords
            var total = 0
            for n in 1...300 {
                let seed = PuzzleSeed.level(gameID: "crossword", difficulty: d, number: n)
                let cw = CrosswordGenerator().generate(seed: seed, difficulty: d)
                XCTAssertGreaterThanOrEqual(cw.clues.count, 3)
                XCTAssertEqual(Set(cw.clues.map(\.answer)).count, cw.clues.count, "repeated answer")
                total += cw.clues.count
                used.formUnion(cw.clues.map(\.answer))
            }
            // On average puzzles should come close to the word target.
            XCTAssertGreaterThan(Double(total) / 300, Double(target) * 0.8, "\(d)")
        }
        // 900 puzzles should draw on a big slice of the list.
        XCTAssertGreaterThan(used.count, 2500)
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
        for axis in [WordAxis.across, .down] {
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

final class MoreGamesTests: XCTestCase {
    func testMines() {
        for d in Difficulty.allCases {
            for n in 1...10 {
                let b = MinesGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertGreaterThanOrEqual(b.opening.count, 9)
                XCTAssertTrue(b.opening.isDisjoint(with: b.mines))
                XCTAssertEqual(b, MinesGenerator.generate(seed: UInt64(n), difficulty: d))
            }
        }
    }

    func testSlideSolvableAndScrambled() {
        for d in Difficulty.allCases {
            for n in 1...10 {
                let p = SlideGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertFalse(p.isSolved)
                XCTAssertEqual(Set(p.tiles), Set(0..<(p.size * p.size)))
                // Parity check: solvable configurations only.
                let tiles = p.tiles.filter { $0 != 0 }
                var inv = 0
                for i in 0..<tiles.count { for j in (i + 1)..<tiles.count where tiles[i] > tiles[j] { inv += 1 } }
                let gapRowFromBottom = p.size - p.gap / p.size
                if p.size % 2 == 1 { XCTAssertEqual(inv % 2, 0) } else { XCTAssertEqual((inv + gapRowFromBottom) % 2, 1) }
            }
        }
        var p = SlidePuzzle.solved(size: 3)
        XCTAssertTrue(p.slide(2))     // slide column down into gap
        XCTAssertEqual(p.tiles, [1, 2, 0, 4, 5, 3, 7, 8, 6])
        XCTAssertFalse(p.slide(4))
    }

    func testPairs() {
        for d in Difficulty.allCases {
            let deck = PairsGenerator.generate(seed: 3, difficulty: d)
            XCTAssertEqual(deck.cards.count, deck.rows * deck.cols)
            for v in Set(deck.cards) { XCTAssertEqual(deck.cards.filter { $0 == v }.count, 2) }
            XCTAssertTrue(deck.cards.allSatisfy { $0 < PairsGenerator.symbolCount })
        }
    }

    func testScramble() {
        for d in Difficulty.allCases {
            let round = ScrambleGenerator.generate(seed: 9, difficulty: d)
            XCTAssertEqual(round.items.count, 5)
            for item in round.items {
                XCTAssertEqual(item.letters.sorted().joined(), String(item.answer.sorted()))
                XCTAssertNotEqual(item.letters.joined(), item.answer)
            }
        }
    }

    func testMazeIsPerfect() {
        for d in Difficulty.allCases {
            let m = MazeGenerator.generate(seed: 5, difficulty: d)
            // A perfect maze on N cells has exactly N-1 passages.
            let passages = m.open.map { $0.nonzeroBitCount }.reduce(0, +) / 2
            XCTAssertEqual(passages, m.rows * m.cols - 1)
            let path = m.solution()
            XCTAssertEqual(path.first, m.start)
            XCTAssertEqual(path.last, m.goal)
        }
    }

    func testBinaryUnique() {
        for d in Difficulty.allCases {
            for n in 1...4 {
                let p = BinaryGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertTrue(BinaryPuzzle.isValid(p.solution, size: p.size))
                for i in 0..<p.givens.count where p.givens[i] != -1 { XCTAssertEqual(p.givens[i], p.solution[i]) }
                var g = p.givens
                var rng = SeededRandom(seed: 0)
                XCTAssertEqual(BinarySolver.search(&g, n: p.size, limit: 2, rng: &rng, randomize: false), 1)
                XCTAssertLessThan(p.givens.filter { $0 != -1 }.count, p.size * p.size / 2 + 4)
            }
        }
    }
}

final class AtlasTests: XCTestCase {
    func testJourney() {
        XCTAssertEqual(Atlas.route.count, 25)
        XCTAssertEqual(Atlas.position(stamps: 0).current.city, "Lisbon")
        XCTAssertEqual(Atlas.position(stamps: 3).current.city, "Lisbon")
        XCTAssertEqual(Atlas.position(stamps: 4).current.city, "Paris")
        XCTAssertEqual(Atlas.position(stamps: 4).progress, 0)
        XCTAssertEqual(Atlas.position(stamps: 4).legCost, 5)
        let end = Atlas.position(stamps: Atlas.thresholds.last!)
        XCTAssertEqual(end.current.city, "Antarctica")
        XCTAssertNil(end.next)
        XCTAssertEqual(Atlas.position(stamps: 99_999).current.city, "Antarctica")
        XCTAssertEqual(Atlas.thresholds, Atlas.thresholds.sorted())
    }
}

final class BatchThreeTests: XCTestCase {
    func testColorSortSolvable() {
        for d in Difficulty.allCases {
            for n in 1...5 {
                let s = ColorSortGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertFalse(s.isSolved)
                guard let moves = ColorSortSolver.solve(s, nodeLimit: 60_000) else { return XCTFail("unsolvable") }
                var play = s
                for (a, b) in moves { XCTAssertGreaterThan(play.move(from: a, to: b), 0) }
                XCTAssertTrue(play.isSolved)
            }
        }
    }

    func testCryptogram() {
        for d in Difficulty.allCases {
            for n in 1...10 {
                let c = CryptogramGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertEqual(c.cipher.count, 26)
                XCTAssertTrue(c.cipher.allSatisfy { $0.key != $0.value })
                let decoded = String(c.encoded.map { ch in c.decoder[String(ch)].map(Character.init) ?? ch })
                XCTAssertEqual(decoded, c.phrase)
            }
        }
    }

    func testTargetReachable() {
        for d in Difficulty.allCases {
            for n in 1...20 {
                let t = TargetGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertEqual(evaluate(t.solution), t.target, t.solution)
                // Solution only uses available numbers.
                var pool = t.numbers
                for num in t.solution.split(whereSeparator: { !$0.isNumber }).compactMap({ Int($0) }) {
                    guard let i = pool.firstIndex(of: num) else { return XCTFail("uses \(num) not in \(t.numbers)") }
                    pool.remove(at: i)
                }
            }
        }
    }

    /// Tiny evaluator for fully parenthesized expressions.
    private func evaluate(_ s: String) -> Int {
        var tokens = Array(s.replacingOccurrences(of: "(", with: " ( ").replacingOccurrences(of: ")", with: " ) ")
            .split(separator: " ").map(String.init))
        tokens = ["("] + tokens + [")"]
        var i = 0
        func expr() -> Int {
            if tokens[i] == "(" {
                i += 1
                let a = expr(); let op = tokens[i]; i += 1; let b = expr()
                i += 1 // ")"
                switch op { case "+": return a + b; case "−": return a - b; case "×": return a * b; default: return a / b }
            }
            let v = Int(tokens[i])!; i += 1; return v
        }
        return expr()
    }
}

final class BatchFourTests: XCTestCase {
    func testStarsUnique() {
        for d in Difficulty.allCases {
            for n in 1...4 {
                let p = StarsGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertEqual(StarsSolver.count(p, limit: 2), 1)
                let stars = Set(p.solution.enumerated().map { $0.offset * p.size + $0.element })
                XCTAssertTrue(p.isSolved(stars))
                XCTAssertEqual(Set(p.regions).count, p.size)
            }
        }
    }

    func testTrail() {
        for d in Difficulty.allCases {
            for n in 1...10 {
                let p = TrailGenerator.generate(seed: UInt64(n), difficulty: d)
                XCTAssertTrue(p.isSolved(p.solution))
                XCTAssertTrue(p.givens.contains(1) && p.givens.contains(p.count))
                XCTAssertEqual(p, TrailGenerator.generate(seed: UInt64(n), difficulty: d))
            }
        }
    }
}
