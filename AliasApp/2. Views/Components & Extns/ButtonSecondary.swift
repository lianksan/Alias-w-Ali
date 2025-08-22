//
//  BackButton.swift
//  Alias
//
//  Created by Павел Ленкевич on 12.03.25.
//

import SwiftUI

struct ButtonSecondary: View {
    
    let leftIcon: String?
    let text: LocalizedStringKey
    let rightIcon: String?
    let textColor: Color
    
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
        .padding(.horizontal, 20)
        .frame(height: 44)
        .cornerRadius(30)
    }
}

#Preview {
    ButtonSecondary(
        leftIcon: "arrow.left",
        text: "Purchase",
        rightIcon: "arrow.right",
        textColor: Color("Green100")
    )
}
