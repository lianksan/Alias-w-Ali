import SwiftUI

struct UpArcShape: Shape {
    var baselineY: CGFloat        // линия, на которой лежат концы дуги
    var amplitude: CGFloat        // высота дуги
    var overscan: CGFloat = 60    // насколько выходить за края по X

    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width
        let midX = w / 2

        let left  = CGPoint(x: -overscan, y: baselineY)
        let right = CGPoint(x: w + overscan, y: baselineY)
        let ctrl  = CGPoint(x: midX, y: baselineY - amplitude) // вершина вверх по центру

        p.move(to: left)
        p.addQuadCurve(to: right, control: ctrl)
        return p
    }
}

struct ArcsBackground: View {
    var spacing: CGFloat = 120
    var amplitude: CGFloat = 140
    var speed: CGFloat = 20
    var lineWidth: CGFloat = 60
    var opacity: Double = 0.03

    /// Насколько “выпрямляем” к верху (0...1). 0.85 = почти прямая, но не в ноль.
    var flattenStrength: CGFloat = 0.6

    var body: some View {
        GeometryReader { geo in
            TimelineView(.animation) { timeline in
                let t = timeline.date.timeIntervalSinceReferenceDate
                let shift = CGFloat(t) * speed
                let offset = shift.truncatingRemainder(dividingBy: spacing)
                let count = Int(geo.size.height / spacing) + 6
                let h = max(geo.size.height, 1)

                ZStack {
                    ForEach(0..<count, id: \.self) { i in
                        let baselineY = h + spacing - CGFloat(i) * spacing - offset

                        // 0 внизу экрана, 1 наверху (и выше)
                        let yNormRaw = 1 - (baselineY / h)
                        let yNorm = min(max(yNormRaw, 0), 1)

                        // “Рассеиваем” — наверху дуги более плоские
                        let flatten = easeOutQuad(yNorm)
                        let arcAmplitude = amplitude * (1 - flattenStrength * flatten)

                        UpArcShape(baselineY: baselineY, amplitude: arcAmplitude)
                            .stroke(.white.opacity(opacity), lineWidth: lineWidth)
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }

    private func easeOutQuad(_ x: CGFloat) -> CGFloat {
        1 - (1 - x) * (1 - x)
    }
}

#Preview{
    ArcsBackground()
        .background(Color.black)
}
