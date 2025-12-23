//
//  Extensions.swift
//  Alias
//
//  Created by Павел Ленкевич on 15.03.25.
//

import Foundation
import SwiftUI

// MARK: Fornt modificator

extension View {
    func roundedFont(size: CGFloat, weight: Font.Weight = .regular, color: Color = .primary) -> some View {
        self
            .font(Font.system(size: size, weight: weight, design: .rounded))
            .foregroundColor(color)
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat
    var corners: UIRectCorner
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect,
                                byRoundingCorners: corners,
                                cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

// MARK: Dashed border

struct RunningDashedBorder: ViewModifier {
    let cornerRadius: CGFloat
    let inset: CGFloat

    private let lineWidth: CGFloat = 2
    private let dash: [CGFloat] = [12, 12]
    private let speed: CGFloat = 40

    func body(content: Content) -> some View {
        content.overlay {
            TimelineView(.animation) { timeline in
                let t = CGFloat(timeline.date.timeIntervalSinceReferenceDate)

                let dashPeriod = dash.reduce(0, +)

                let phase = -(t * speed).truncatingRemainder(dividingBy: dashPeriod)

                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .inset(by: -inset) // одинаковый отступ наружу
                    .stroke(
                        Color("Black100").opacity(0.2),
                        style: StrokeStyle(
                            lineWidth: lineWidth,
                            lineCap: .round,
                            lineJoin: .round,
                            dash: dash,
                            dashPhase: phase
                        )
                    )
                    .allowsHitTesting(false)
            }
        }
    }
}

extension View {
    func runningDashedBorder(cornerRadius: CGFloat, inset: CGFloat = 10) -> some View {
        modifier(RunningDashedBorder(cornerRadius: cornerRadius, inset: inset))
    }
}
