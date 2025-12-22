//
//  Toggle.swift
//  Alias
//
//  Created by MacBook on 22/12/2025.
//

import SwiftUI

struct Toggle: View {
    let title: LocalizedStringKey
    @Binding var isOn: Bool

    @Environment(AudioManager.self) private var audio

    var body: some View {
        Button {
            audio.playButton2()
            withAnimation(.easeOut(duration: 0.16)) {
                isOn.toggle()
            }
        } label: {
            HStack(spacing: 12) {
                Text(title)
                    .roundedFont(size: 16, weight: .medium, color: Color("White70"))

                TogglePill(isOn: isOn)
            }
        }
        .buttonStyle(.plain)
    }
}

private struct TogglePill: View {
    
    let isOn: Bool

    var body: some View {
        ZStack(alignment: isOn ? .trailing : .leading) {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(isOn ? Color("Yellow100") : Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(isOn ? Color.clear : Color("White20"), lineWidth: 2)
                )
                .frame(width: 56, height: 36)

            Circle()
                .fill(isOn ? Color("Black100") : Color("White70"))
                .frame(width: 24, height: 24)
                .padding(6)
        }
        .animation(.easeOut(duration: 0.15), value: isOn)
        .accessibilityLabel(isOn ? "On" : "Off")
    }
}
