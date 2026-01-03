import SwiftUI

struct StepperInput: View {

    let title: LocalizedStringKey
    @Binding var value: Int

    let range: ClosedRange<Int>
    let step: Int

    var displayText: (Int) -> LocalizedStringKey = { "\($0)" }

    @Environment(AudioManager.self) private var audio

    var body: some View {
        HStack(spacing: 12) {

            StepperIconButton(
                icon: "minus",
                isEnabled: value - step >= range.lowerBound
            ) {
                audio.playButton2()
                value = max(range.lowerBound, value - step)
            }

            VStack(spacing: 2) {
                Text(title)
                    .roundedFont(size: 16, weight: .medium, color: Color("White70"))

                Text(displayText(value))
                    .roundedFont(size: 28, weight: .heavy, color: Color("White100"))
            }

            StepperIconButton(
                icon: "plus",
                isEnabled: value + step <= range.upperBound
            ) {
                audio.playButton2()
                value = min(range.upperBound, value + step)
            }
        }
    }
}

struct StepperIconButton: View {
    
    let icon: String
    let isEnabled: Bool
    let action: () -> Void

    var body: some View {
        
        Button(action: action) {
            Image(systemName: icon)
                .roundedFont(
                    size: 20,
                    weight: .semibold,
                    color: isEnabled ? Color("White70") : Color("White20")
                )
                .frame(width: 48, height: 48)
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(isEnabled ? Color("White20") : Color("White06"), lineWidth: 2)
                )
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }
}


struct MinutesStepper: View {
    
    let title: LocalizedStringKey
    @Binding var seconds: Int

    let minutesRange: ClosedRange<Int>
    let minutesStep: Int

    private var minutesBinding: Binding<Int> {
        Binding(
            get: { max(0, seconds / 60) },
            set: { newMinutes in
                seconds = newMinutes * 60
            }
        )
    }

    var body: some View {
        
        StepperInput(
            title: title,
            value: minutesBinding,
            range: minutesRange,
            step: minutesStep,
            displayText: { "\($0) min" }
        )
    }
}
