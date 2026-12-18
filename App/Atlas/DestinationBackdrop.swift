import SwiftUI
import PuzzleKit

/// Full-screen scenic background for a destination, drawn with Canvas.
struct DestinationBackdrop: View {
    let destination: Int
    var sceneryScale: CGFloat = 1

    var body: some View {
        let theme = DestinationTheme.forDestination(destination)
        Canvas { ctx, size in
            draw(theme, in: &ctx, size: size)
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }

    private func draw(_ t: DestinationTheme, in ctx: inout GraphicsContext, size: CGSize) {
        let w = Double(size.width), h = Double(size.height)
        let full = CGRect(origin: .zero, size: size)
        ctx.fill(Path(full), with: .linearGradient(Gradient(colors: [t.skyTop, t.skyBottom]),
                                                   startPoint: .zero, endPoint: CGPoint(x: 0, y: h)))
        var rng = SeededRandom(seed: UInt64(destination * 7919 + 17))

        if t.night {
            for _ in 0..<90 {
                let p = CGPoint(x: rng.double() * w, y: rng.double() * h * 0.6)
                let r = 0.6 + rng.double() * 1.4
                ctx.fill(Path(ellipseIn: CGRect(x: p.x, y: p.y, width: r, height: r)), with: .color(.white.opacity(0.4 + rng.double() * 0.5)))
            }
            let moon = CGRect(x: w * 0.74, y: h * 0.09, width: w * 0.11, height: w * 0.11)
            ctx.fill(Path(ellipseIn: moon), with: .color(Color(hex: 0xFFF4D6)))
        } else {
            let sun = CGRect(x: w * 0.68, y: h * 0.10, width: w * 0.18, height: w * 0.18)
            ctx.fill(Path(ellipseIn: sun.insetBy(dx: -w * 0.06, dy: -w * 0.06)), with: .color(.white.opacity(0.18)))
            ctx.fill(Path(ellipseIn: sun), with: .color(.white.opacity(0.55)))
            // soft clouds
            for k in 0..<3 {
                let cx = rng.double() * w, cy = h * (0.12 + 0.12 * Double(k)) + rng.double() * 20
                var cloud = Path()
                for j in 0..<4 {
                    let rr = w * (0.05 + rng.double() * 0.04)
                    cloud.addEllipse(in: CGRect(x: cx + CGFloat(j) * rr * 0.9, y: cy - rr * 0.5 * rng.double(), width: rr * 1.8, height: rr * 1.2))
                }
                ctx.fill(cloud, with: .color(.white.opacity(0.35)))
            }
        }
        if t.aurora {
            for k in 0..<3 {
                var band = Path()
                let y0 = h * (0.12 + 0.07 * Double(k))
                band.move(to: CGPoint(x: 0, y: y0))
                for x in stride(from: 0.0, through: w, by: 8) {
                    band.addLine(to: CGPoint(x: x, y: y0 + sin(x / w * .pi * 3 + Double(k)) * h * 0.04))
                }
                ctx.stroke(band, with: .color([Color.green, .teal, .purple][k].opacity(0.45)), lineWidth: h * 0.03)
            }
        }

        let ground: Double = h  // scenery sits on the bottom edge
        let s = Double(sceneryScale)
        for layer in t.layers {
            switch layer {
            case .hills(let c, let height):
                var p = Path()
                p.move(to: CGPoint(x: 0, y: ground))
                let base = ground - h * height * s
                let phase = rng.double() * 6
                for x in stride(from: 0.0, through: w, by: 6) {
                    p.addLine(to: CGPoint(x: x, y: base + sin(x / w * .pi * 2.2 + phase) * h * 0.035 * s))
                }
                p.addLine(to: CGPoint(x: w, y: ground)); p.closeSubpath()
                ctx.fill(p, with: .color(c))
            case .mountains(let c, let height, let snow):
                let peaks = 4
                for k in 0..<peaks {
                    let px = w * (Double(k) + 0.3 + rng.double() * 0.4) / Double(peaks - 1) - w * 0.15
                    let ph = h * height * s * (0.7 + rng.double() * 0.3)
                    let half = w * (0.22 + rng.double() * 0.12)
                    var m = Path()
                    m.move(to: CGPoint(x: px - half, y: ground))
                    m.addLine(to: CGPoint(x: px, y: ground - ph))
                    m.addLine(to: CGPoint(x: px + half, y: ground))
                    m.closeSubpath()
                    ctx.fill(m, with: .color(c))
                    if snow {
                        var cap = Path()
                        let f = 0.28
                        cap.move(to: CGPoint(x: px, y: ground - ph))
                        cap.addLine(to: CGPoint(x: px - half * f, y: ground - ph * (1 - f)))
                        cap.addLine(to: CGPoint(x: px - half * f * 0.3, y: ground - ph * (1 - f * 0.8)))
                        cap.addLine(to: CGPoint(x: px + half * f * 0.2, y: ground - ph * (1 - f)))
                        cap.addLine(to: CGPoint(x: px + half * f, y: ground - ph * (1 - f)))
                        cap.closeSubpath()
                        ctx.fill(cap, with: .color(.white.opacity(0.9)))
                    }
                }
            case .city(let c, let height, let lit):
                var x = -10.0
                while x < w {
                    let bw = w * (0.05 + rng.double() * 0.07)
                    let bh = h * height * s * (0.35 + rng.double() * 0.65)
                    let rect = CGRect(x: x, y: ground - bh, width: bw, height: bh)
                    ctx.fill(Path(rect), with: .color(c))
                    if lit {
                        for wy in stride(from: rect.minY + 6, to: rect.maxY - 6, by: 9) {
                            for wx in stride(from: rect.minX + 4, to: rect.maxX - 4, by: 7) where rng.chance(0.35) {
                                ctx.fill(Path(CGRect(x: wx, y: wy, width: 3, height: 4)), with: .color(Color(hex: 0xFFE08A).opacity(0.8)))
                            }
                        }
                    }
                    x += bw + w * 0.005
                }
            case .tower(let c):
                let cx = w * 0.3, th = h * 0.42 * s, base = w * 0.16
                var p = Path()
                p.move(to: CGPoint(x: cx - base / 2, y: ground))
                p.addQuadCurve(to: CGPoint(x: cx - 3, y: ground - th), control: CGPoint(x: cx - base * 0.12, y: ground - th * 0.45))
                p.addLine(to: CGPoint(x: cx + 3, y: ground - th))
                p.addQuadCurve(to: CGPoint(x: cx + base / 2, y: ground), control: CGPoint(x: cx + base * 0.12, y: ground - th * 0.45))
                p.closeSubpath()
                ctx.fill(p, with: .color(c))
                // arch and decks
                ctx.fill(Path(ellipseIn: CGRect(x: cx - base * 0.22, y: ground - th * 0.16, width: base * 0.44, height: th * 0.32)), with: .color(Color.white.opacity(0.0)))
                for f in [0.25, 0.55] {
                    let y = ground - th * f
                    let half = base * 0.5 * (1 - f) + 4
                    ctx.fill(Path(CGRect(x: cx - half, y: y, width: half * 2, height: 4)), with: .color(c))
                }
                ctx.fill(Path(CGRect(x: cx - 1, y: ground - th - 14, width: 2, height: 14)), with: .color(c))
            case .castle(let c):
                let bx = w * 0.18, bw = w * 0.5, bh = h * 0.12 * s, top = ground - h * 0.2 * s
                ctx.fill(Path(CGRect(x: bx, y: top, width: bw, height: bh + h * 0.2 * s)), with: .color(c))
                for k in 0..<8 where k % 2 == 0 {
                    ctx.fill(Path(CGRect(x: bx + bw / 8 * Double(k), y: top - 8, width: bw / 8, height: 8)), with: .color(c))
                }
                for tx in [bx - 10, bx + bw - 14] {
                    ctx.fill(Path(CGRect(x: tx, y: top - h * 0.06 * s, width: 24, height: h * 0.3 * s)), with: .color(c))
                }
            case .domes(let c, let minarets):
                let cx = w * 0.5, r = w * 0.16 * s
                ctx.fill(Path(CGRect(x: cx - r * 1.6, y: ground - r * 0.9, width: r * 3.2, height: r * 0.9)), with: .color(c))
                ctx.fill(Path(ellipseIn: CGRect(x: cx - r, y: ground - r * 1.9, width: r * 2, height: r * 2)), with: .color(c))
                for side in [-1.0, 1.0] {
                    ctx.fill(Path(ellipseIn: CGRect(x: cx + side * r * 1.25 - r * 0.45, y: ground - r * 1.3, width: r * 0.9, height: r * 0.9)), with: .color(c))
                }
                ctx.fill(Path(CGRect(x: cx - 2, y: ground - r * 2.3, width: 4, height: r * 0.5)), with: .color(c))
                if minarets {
                    for mx in [cx - r * 2.3, cx + r * 2.3] {
                        var m = Path()
                        m.addRect(CGRect(x: mx - 5, y: ground - r * 2.6, width: 10, height: r * 2.6))
                        m.move(to: CGPoint(x: mx - 6, y: ground - r * 2.6))
                        m.addLine(to: CGPoint(x: mx, y: ground - r * 3.1))
                        m.addLine(to: CGPoint(x: mx + 6, y: ground - r * 2.6))
                        ctx.fill(m, with: .color(c))
                    }
                }
            case .pyramids(let c, let stepped):
                for (fx, sz) in [(0.3, 0.30), (0.62, 0.22), (0.85, 0.14)] {
                    let cx = w * fx, half = w * sz * s, ph = half * 0.85
                    if stepped {
                        for step in 0..<5 {
                            let f = Double(step) / 5
                            let sw = half * (1 - f), sh = ph / 5
                            ctx.fill(Path(CGRect(x: cx - sw, y: ground - sh * Double(step + 1), width: sw * 2, height: sh + 1)), with: .color(c))
                        }
                    } else {
                        var p = Path()
                        p.move(to: CGPoint(x: cx - half, y: ground)); p.addLine(to: CGPoint(x: cx, y: ground - ph))
                        p.addLine(to: CGPoint(x: cx + half, y: ground)); p.closeSubpath()
                        ctx.fill(p, with: .color(c))
                        var shade = Path()
                        shade.move(to: CGPoint(x: cx, y: ground - ph)); shade.addLine(to: CGPoint(x: cx + half, y: ground))
                        shade.addLine(to: CGPoint(x: cx + half * 0.15, y: ground)); shade.closeSubpath()
                        ctx.fill(shade, with: .color(.black.opacity(0.12)))
                    }
                }
            case .acacias(let c):
                for fx in [0.18, 0.62, 0.88] {
                    let x = w * fx, th = h * 0.13 * s
                    ctx.fill(Path(CGRect(x: x - 3, y: ground - th, width: 6, height: th)), with: .color(c))
                    ctx.fill(Path(ellipseIn: CGRect(x: x - w * 0.12, y: ground - th - h * 0.03, width: w * 0.24, height: h * 0.04)), with: .color(c))
                }
            case .mesa(let c):
                var p = Path()
                p.move(to: CGPoint(x: 0, y: ground))
                p.addLine(to: CGPoint(x: w * 0.12, y: ground - h * 0.26 * s))
                p.addLine(to: CGPoint(x: w * 0.72, y: ground - h * 0.27 * s))
                p.addLine(to: CGPoint(x: w * 0.95, y: ground - h * 0.12 * s))
                p.addLine(to: CGPoint(x: w, y: ground)); p.closeSubpath()
                ctx.fill(p, with: .color(c))
                ctx.fill(Path(ellipseIn: CGRect(x: w * 0.1, y: ground - h * 0.30 * s, width: w * 0.65, height: h * 0.05)), with: .color(.white.opacity(0.7)))
            case .pagodas(let c):
                for (fx, tiers) in [(0.22, 5), (0.55, 3), (0.8, 4)] {
                    let cx = w * fx, tierH = h * 0.035 * s
                    for k in 0..<tiers {
                        let half = w * (0.09 - 0.012 * Double(k)) * s
                        let y = ground - tierH * Double(k + 1)
                        var roof = Path()
                        roof.move(to: CGPoint(x: cx - half * 1.3, y: y + tierH * 0.35))
                        roof.addQuadCurve(to: CGPoint(x: cx + half * 1.3, y: y + tierH * 0.35), control: CGPoint(x: cx, y: y - tierH * 0.4))
                        roof.closeSubpath()
                        ctx.fill(roof, with: .color(c))
                        ctx.fill(Path(CGRect(x: cx - half * 0.7, y: y + tierH * 0.3, width: half * 1.4, height: tierH * 0.75)), with: .color(c.opacity(0.85)))
                    }
                    ctx.fill(Path(CGRect(x: cx - 1.5, y: ground - tierH * Double(tiers) - 16, width: 3, height: 16)), with: .color(c))
                }
            case .sails(let c):
                let base = ground - h * 0.08 * s
                ctx.fill(Path(CGRect(x: w * 0.38, y: base - 6, width: w * 0.42, height: 10)), with: .color(Color(hex: 0xE8DCC8)))
                for (k, fx) in [0.42, 0.52, 0.62, 0.72].enumerated() {
                    let x = w * fx, sh = h * (0.12 - 0.015 * Double(k % 2)) * s
                    var p = Path()
                    p.move(to: CGPoint(x: x, y: base - 6))
                    p.addQuadCurve(to: CGPoint(x: x + w * 0.09, y: base - 6), control: CGPoint(x: x - w * 0.02, y: base - sh * 1.6))
                    p.closeSubpath()
                    ctx.fill(p, with: .color(c))
                    ctx.stroke(p, with: .color(.gray.opacity(0.3)), lineWidth: 1)
                }
            case .palms(let c):
                for fx in [0.1, 0.86] {
                    let x = w * fx, th = h * 0.22 * s
                    var trunk = Path()
                    trunk.move(to: CGPoint(x: x, y: ground))
                    trunk.addQuadCurve(to: CGPoint(x: x + 18, y: ground - th), control: CGPoint(x: x - 12, y: ground - th * 0.5))
                    ctx.stroke(trunk, with: .color(c), lineWidth: 7)
                    let top = CGPoint(x: x + 18, y: ground - th)
                    for a in stride(from: -160.0, through: -20, by: 28) {
                        var leaf = Path()
                        let rad = a * .pi / 180, len = w * 0.13
                        leaf.move(to: top)
                        leaf.addQuadCurve(to: CGPoint(x: top.x + cos(rad) * len, y: top.y + sin(rad) * len * 0.5 + len * 0.25),
                                          control: CGPoint(x: top.x + cos(rad) * len * 0.5, y: top.y + sin(rad) * len * 0.6))
                        ctx.stroke(leaf, with: .color(c), lineWidth: 5)
                    }
                }
            case .icebergs(let c):
                for (fx, sz) in [(0.2, 0.16), (0.7, 0.11)] {
                    let x = w * fx, bw = w * sz * s
                    var p = Path()
                    p.move(to: CGPoint(x: x - bw, y: ground - h * 0.07))
                    p.addLine(to: CGPoint(x: x - bw * 0.4, y: ground - h * 0.07 - bw * 0.9))
                    p.addLine(to: CGPoint(x: x + bw * 0.1, y: ground - h * 0.07 - bw * 0.6))
                    p.addLine(to: CGPoint(x: x + bw * 0.5, y: ground - h * 0.07 - bw * 1.1))
                    p.addLine(to: CGPoint(x: x + bw, y: ground - h * 0.07))
                    p.closeSubpath()
                    ctx.fill(p, with: .color(c))
                }
            case .water(let c, let height):
                let top = ground - h * height * s
                ctx.fill(Path(CGRect(x: 0, y: top, width: w, height: ground - top)), with: .color(c))
                for k in 0..<4 {
                    let y = top + (ground - top) * (0.2 + 0.2 * Double(k))
                    var wave = Path()
                    wave.move(to: CGPoint(x: 0, y: y))
                    for x in stride(from: 0.0, through: w, by: 10) {
                        wave.addLine(to: CGPoint(x: x, y: y + sin(x / 18 + Double(k)) * 1.5))
                    }
                    ctx.stroke(wave, with: .color(.white.opacity(0.25)), lineWidth: 1.2)
                }
            case .statue(let c):
                var hill = Path()
                hill.move(to: CGPoint(x: 0, y: ground))
                hill.addQuadCurve(to: CGPoint(x: w * 0.45, y: ground - h * 0.30 * s), control: CGPoint(x: w * 0.25, y: ground - h * 0.05))
                hill.addQuadCurve(to: CGPoint(x: w * 0.8, y: ground), control: CGPoint(x: w * 0.6, y: ground - h * 0.06))
                hill.closeSubpath()
                ctx.fill(hill, with: .color(c))
                var sugar = Path()
                sugar.addEllipse(in: CGRect(x: w * 0.78, y: ground - h * 0.18 * s, width: w * 0.16, height: h * 0.36 * s))
                ctx.fill(sugar, with: .color(c.opacity(0.8)))
                let top = CGPoint(x: w * 0.45, y: ground - h * 0.30 * s)
                ctx.fill(Path(CGRect(x: top.x - 3, y: top.y - 26, width: 6, height: 26)), with: .color(c))
                ctx.fill(Path(CGRect(x: top.x - 16, y: top.y - 21, width: 32, height: 4)), with: .color(c))
                ctx.fill(Path(ellipseIn: CGRect(x: top.x - 3.5, y: top.y - 33, width: 7, height: 7)), with: .color(c))
            }
        }
    }
}
