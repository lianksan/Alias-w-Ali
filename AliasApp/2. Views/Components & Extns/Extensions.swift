//
//  Extensions.swift
//  Alias
//
//  Created by Павел Ленкевич on 15.03.25.
//

import Foundation
import SwiftUI

// MARK: FONT MODIFICATOR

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

// MARK: DASHED BORDER

struct RunningDashedBorder: ViewModifier {
    let cornerRadius: CGFloat
    let inset: CGFloat

    // фиксируем стиль внутри (никаких дублей в вызове)
    private let lineWidth: CGFloat = 2
    private let dash: [CGFloat] = [12, 12]         // штрих, пробел
    private let speed: CGFloat = 40               // points/sec вдоль контура

    func body(content: Content) -> some View {
        content.overlay {
            TimelineView(.animation) { timeline in
                let t = CGFloat(timeline.date.timeIntervalSinceReferenceDate)

                // длина одного повторяющегося “паттерна” штрихов
                let dashPeriod = dash.reduce(0, +)

                // фаза крутится по модулю dashPeriod => бесшовно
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
