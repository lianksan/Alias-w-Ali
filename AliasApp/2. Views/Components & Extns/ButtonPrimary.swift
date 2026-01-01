//
//  BackButton.swift
//  Alias
//
//  Created by Павел Ленкевич on 12.03.25.
// test

import SwiftUI

struct ButtonPrimary: View {
    
    let leftIcon: String?
    let text: LocalizedStringKey
    let rightIcon: String?
    let textColor: Color
    let bgColor: Color?
    let strokeColor: Color?
    
    var body: some View {
        HStack(spacing: 8) {
            if let leftIcon, !leftIcon.isEmpty {
                Image(systemName: leftIcon)
            }
            Text(text)
            if let rightIcon, !rightIcon.isEmpty {
                Image(systemName: rightIcon)
            }
        }
        .roundedFont(size: 20, weight: .semibold, color: textColor)
        .padding(.horizontal, 40)
        .frame(height: 60)
        .background(bgColor)
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(strokeColor ?? .clear, lineWidth: 3)
        )
        .cornerRadius(30)
    }
}

#Preview {
    ButtonPrimary(
        leftIcon: "arrow.left",
        text: "Purchase",
        rightIcon: "arrow.right",
        textColor: Color("Black100"),
        bgColor: Color("Green100"),
        strokeColor: nil
    )
}
