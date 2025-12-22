import SwiftUI

struct BigButton: View {
    enum Kind { case filled, outline }

    let title: String
    var kind: Kind = .filled

    var textColor: Color = .white
    var fillColor: Color = .accentColor
    var strokeColor: Color = .accentColor

    var leadingSystemName: String? = nil
    var trailingSystemName: String? = nil

    var cornerRadius: CGFloat = 30

    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let leadingSystemName {
                    Image(systemName: leadingSystemName)
                }

                Text(title)
                    .lineLimit(1)

                if let trailingSystemName {
                    Image(systemName: trailingSystemName)
                }
            }
            .font(.system(size: 20, weight: .semibold))
            .foregroundStyle(textColor)
            .padding(.horizontal, 36)
            .frame(height: 60)
            .background(background)
            .overlay(border)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        }
        .buttonStyle(OpacityPressStyle())
    }

    @ViewBuilder
    private var background: some View {
        switch kind {
        case .filled:
            fillColor
        case .outline:
            Color.clear
        }
    }

    @ViewBuilder
    private var border: some View {
        switch kind {
        case .filled:
            EmptyView()
        case .outline:
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .stroke(strokeColor, lineWidth: 2)
        }
    }
}

private struct OpacityPressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.65 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

// Example
#Preview {
    VStack(spacing: 12) {
        BigButton(
            title: "Play",
            kind: .filled,
            textColor: .white,
            fillColor: .blue,
            leadingSystemName: "play.fill",
            action: {}
        )

        BigButton(
            title: "Invite",
            kind: .outline,
            textColor: .blue,
            strokeColor: .blue,
            trailingSystemName: "chevron.right",
            action: {}
        )
    }
    .padding()
}
