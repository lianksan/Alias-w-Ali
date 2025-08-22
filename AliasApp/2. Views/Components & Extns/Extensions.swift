//
//  Extensions.swift
//  Alias
//
//  Created by Павел Ленкевич on 15.03.25.
//

import Foundation
import SwiftUI

// FONT MODIFICATOR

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
