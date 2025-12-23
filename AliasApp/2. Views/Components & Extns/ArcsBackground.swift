import SwiftUI

struct UpArcShape: Shape {
    
    var baselineY: CGFloat
    var amplitude: CGFloat
    var overscan: CGFloat = 60

    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width
        let midX = w / 2

        let left  = CGPoint(x: -overscan, y: baselineY)
        let right = CGPoint(x: w + overscan, y: baselineY)
        let ctrl  = CGPoint(x: midX, y: baselineY - amplitude)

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
    var opacity: Double = 0.02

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

                        let yNormRaw = 1 - (baselineY / h)
                        let yNorm = min(max(yNormRaw, 0), 1)

                        let flatten = easeOutQuad(yNorm)
                        let arcAmplitude = amplitude * (1 - flattenStrength * flatten)

                        UpArcShape(baselineY: baselineY, amplitude: arcAmplitude)
                            .stroke(Color("White100").opacity(opacity), lineWidth: lineWidth)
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
