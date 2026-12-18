import SwiftUI
import PuzzleKit

struct MazeGameView: View {
    let request: PuzzleRequest
    var body: some View {
        PuzzleLoader(request: request, generate: { MazeGenerator.generate(seed: $0, difficulty: $1) }) {
            MazePlay(maze: $0)
        }
    }
}

private struct MazePlay: View {
    let maze: Maze
    @Environment(\.gameActions) private var actions
    @State private var position: GridPoint
    @State private var trail: [GridPoint]
    @State private var hintPath: [GridPoint] = []

    init(maze: Maze) {
        self.maze = maze
        _position = State(initialValue: maze.start)
        _trail = State(initialValue: [maze.start])
    }

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                Text("Swipe or use the arrows").font(.callout).foregroundStyle(.secondary)
                Spacer()
                HintButton { hintPath = Array(maze.solution(from: position).prefix(12)) }
            }
            .controlBar()
            SquareBoard(rows: maze.rows, cols: maze.cols) { size in
                ZStack(alignment: .topLeading) {
                    // Goal
                    Image(systemName: "flag.checkered")
                        .font(.system(size: size * 0.6))
                        .frame(width: size, height: size)
                        .offset(x: CGFloat(maze.goal.col) * size, y: CGFloat(maze.goal.row) * size)
                    // Hint path
                    path(hintPath, size: size).stroke(Color.yellow.opacity(0.8), style: StrokeStyle(lineWidth: size * 0.25, lineCap: .round, lineJoin: .round))
                    // Trail
                    path(trail, size: size).stroke(Color.blue.opacity(0.35), style: StrokeStyle(lineWidth: size * 0.3, lineCap: .round, lineJoin: .round))
                    walls(size: size).stroke(Color.primary, style: StrokeStyle(lineWidth: max(2, size * 0.1), lineCap: .round))
                    Circle().fill(Color.blue)
                        .frame(width: size * 0.6, height: size * 0.6)
                        .offset(x: CGFloat(position.col) * size + size * 0.2, y: CGFloat(position.row) * size + size * 0.2)
                        .animation(.easeOut(duration: 0.12), value: position)
                }
                .contentShape(Rectangle())
                .gesture(DragGesture(minimumDistance: 15).onEnded { v in
                    let dx = v.translation.width, dy = v.translation.height
                    if abs(dx) > abs(dy) { move(dx > 0 ? .right : .left) } else { move(dy > 0 ? .down : .up) }
                })
            }
            arrows
        }
        .padding(.top, 8)
    }

    private var arrows: some View {
        VStack(spacing: 4) {
            arrow(.up, "chevron.up")
            HStack(spacing: 40) { arrow(.left, "chevron.left"); arrow(.right, "chevron.right") }
            arrow(.down, "chevron.down")
        }
    }

    private func arrow(_ d: Maze.Direction, _ symbol: String) -> some View {
        Button { move(d) } label: {
            Image(systemName: symbol).font(.title2.bold()).frame(width: 56, height: 40)
        }
        .buttonStyle(.pill)
    }

    private func move(_ d: Maze.Direction) {
        let next = maze.run(from: position, d)
        guard next != position else { return }
        // Walk the corridor cell by cell to keep the trail accurate (backtracking erases it).
        var cur = position
        while cur != next {
            cur = GridPoint(cur.row + d.delta.dr, cur.col + d.delta.dc)
            if trail.count >= 2, trail[trail.count - 2] == cur { trail.removeLast() } else { trail.append(cur) }
        }
        position = next
        if hintPath.contains(next) { hintPath = Array(hintPath.drop { $0 != next }) }
        if position == maze.goal { actions.solved() }
    }

    private func path(_ cells: [GridPoint], size: CGFloat) -> Path {
        Path { p in
            guard let first = cells.first else { return }
            p.move(to: center(first, size))
            for c in cells.dropFirst() { p.addLine(to: center(c, size)) }
        }
    }

    private func center(_ c: GridPoint, _ size: CGFloat) -> CGPoint {
        CGPoint(x: (CGFloat(c.col) + 0.5) * size, y: (CGFloat(c.row) + 0.5) * size)
    }

    private func walls(size: CGFloat) -> Path {
        Path { p in
            for r in 0..<maze.rows {
                for c in 0..<maze.cols {
                    let x = CGFloat(c) * size, y = CGFloat(r) * size
                    let cell = GridPoint(r, c)
                    if !maze.canMove(from: cell, .up) { p.move(to: CGPoint(x: x, y: y)); p.addLine(to: CGPoint(x: x + size, y: y)) }
                    if !maze.canMove(from: cell, .left) { p.move(to: CGPoint(x: x, y: y)); p.addLine(to: CGPoint(x: x, y: y + size)) }
                    if r == maze.rows - 1 { p.move(to: CGPoint(x: x, y: y + size)); p.addLine(to: CGPoint(x: x + size, y: y + size)) }
                    if c == maze.cols - 1 { p.move(to: CGPoint(x: x + size, y: y)); p.addLine(to: CGPoint(x: x + size, y: y + size)) }
                }
            }
        }
    }
}
