import SwiftUI
import PuzzleKit

@Observable
@MainActor
final class CrosswordModel {
    let puzzle: Crossword
    var entries: [[Character?]]
    var selected: GridPoint
    var axis: WordAxis = .across
    var revealed: Set<GridPoint> = []
    var wrong: Set<GridPoint> = []

    init(puzzle: Crossword) {
        self.puzzle = puzzle
        entries = Array(repeating: Array(repeating: nil, count: puzzle.cols), count: puzzle.rows)
        let first = puzzle.across.first ?? puzzle.clues[0]
        selected = first.start
        axis = first.axis
    }

    var currentClue: CrosswordClue? {
        puzzle.clue(at: selected, axis: axis) ?? puzzle.clue(at: selected, axis: axis.other)
    }

    var orderedClues: [CrosswordClue] { puzzle.across + puzzle.down }

    var isSolved: Bool {
        for r in 0..<puzzle.rows {
            for c in 0..<puzzle.cols where puzzle.solution[r][c] != nil {
                if entries[r][c] != puzzle.solution[r][c] { return false }
            }
        }
        return true
    }

    func entry(_ p: GridPoint) -> Character? { entries[p.row][p.col] }

    func tap(_ p: GridPoint) {
        guard puzzle.isOpen(p) else { return }
        if p == selected {
            if puzzle.clue(at: p, axis: axis.other) != nil { axis = axis.other }
        } else {
            selected = p
            if puzzle.clue(at: p, axis: axis) == nil { axis = axis.other }
        }
    }

    func select(_ clue: CrosswordClue) {
        axis = clue.axis
        selected = clue.cells.first { entry($0) == nil } ?? clue.start
    }

    func type(_ letter: Character) {
        guard !revealed.contains(selected) else { advance(); return }
        entries[selected.row][selected.col] = letter
        wrong.remove(selected)
        advance()
    }

    func deleteBackward() {
        if entry(selected) != nil, !revealed.contains(selected) {
            entries[selected.row][selected.col] = nil
            wrong.remove(selected)
            return
        }
        guard let clue = currentClue, let i = clue.cells.firstIndex(of: selected), i > 0 else { return }
        selected = clue.cells[i - 1]
        if !revealed.contains(selected) {
            entries[selected.row][selected.col] = nil
            wrong.remove(selected)
        }
    }

    /// Moves to the next empty square in the word, or the next clue when the word is full.
    private func advance() {
        guard let clue = currentClue, let i = clue.cells.firstIndex(of: selected) else { return }
        let after = clue.cells[(i + 1)...]
        if let nextEmpty = after.first(where: { entry($0) == nil }) {
            selected = nextEmpty
        } else if let anyEmpty = clue.cells.first(where: { entry($0) == nil }) {
            selected = anyEmpty
        } else if !isSolved {
            moveClue(by: 1)
        }
    }

    func moveClue(by step: Int) {
        let list = orderedClues
        guard let clue = currentClue, let i = list.firstIndex(of: clue) else { return }
        // Skip clues that are already complete, so "next" goes somewhere useful.
        for k in 1...list.count {
            let candidate = list[((i + step * k) % list.count + list.count) % list.count]
            if candidate.cells.contains(where: { entry($0) == nil }) || k == list.count {
                select(candidate)
                return
            }
        }
    }

    /// Hint: reveal the selected square (or the first empty one in the word).
    func revealLetter() {
        var target = selected
        if entry(selected) == puzzle.letter(at: selected),
           let wrongCell = currentClue?.cells.first(where: { entry($0) != puzzle.letter(at: $0) }) {
            target = wrongCell
        }
        entries[target.row][target.col] = puzzle.letter(at: target)
        revealed.insert(target)
        wrong.remove(target)
        selected = target
    }

    /// Free check: marks letters that don't match.
    func checkAll() {
        wrong = []
        for r in 0..<puzzle.rows {
            for c in 0..<puzzle.cols {
                if let e = entries[r][c], e != puzzle.solution[r][c] { wrong.insert(GridPoint(r, c)) }
            }
        }
    }
}
