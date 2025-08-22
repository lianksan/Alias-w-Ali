import SwiftUI

struct HowToPlayView: View {
    
    @Binding var isPresenting: Bool
    
    var body: some View {
        ZStack {
            Color("Black100")
                .edgesIgnoringSafeArea(.all)
            
            ScrollView(.vertical) {
                VStack(spacing: 0) {
                    Spacer().frame(height: 36)
                    Text("Game rules")
                        .roundedFont(size: 36, weight: .heavy, color: Color("White100"))
                    Spacer().frame(height: 20)
                    VStack(alignment: .leading, spacing: 12) {
                        IconWText(
                            icon: "person.3.fill",
                            text: "Split into at least two teams. Teams take turns playing.")
                        IconWText(
                            icon: "person.wave.2.fill",
                            text: "Each turn, one team member explains the words on the screen to their teammates.")
                        IconWText(
                            icon: "timer",
                            text: "Each guessed word earns one point. Each missed word deducts one point. When the turn timer runs out, you may finish explaining the current word.")
                        IconWText(
                            icon: "flag.2.crossed.fill",
                            text: "The first team to reach 100 points wins. If multiple teams score over 100 points in the same round, the team with the highest score wins.")
                    }
                    Spacer().frame(height: 32)
                    HStack {
                        Text("You can’t use")
                            .roundedFont(size: 28, weight: .heavy, color: Color("Red100"))
                        Spacer()
                    }
                    Spacer().frame(height: 16)
                    VStack(alignment: .leading, spacing: 10) {
                        RuleText(icon: "xmark.app", iconColor: Color("Red100"), text: "the words themselves or any parts of them;")
                        RuleText(icon: "xmark.app", iconColor: Color("Red100"), text: "cognates and translations;")
                        RuleText(icon: "xmark.app", iconColor: Color("Red100"), text: "gestures, facial expressions, or point at objects.")
                    }
                    Spacer().frame(height: 32)
                    HStack {
                        Text("But")
                            .roundedFont(size: 28, weight: .heavy, color: Color("Yellow100"))
                        Spacer()
                    }
                    Spacer().frame(height: 16)
                    RuleText(icon: "heart", iconColor: Color("Yellow100"), text: "you can adjust the rules to your liking")
                    Spacer().frame(height: 28)
                    Rectangle()
                        .fill(Color("White06"))
                        .frame(height: 1)
                    Spacer().frame(height: 24)
                    Button {
                        AudioManager.shared.playButton1()
                        isPresenting = false
                    } label: {
                        ButtonPrimary(
                            leftIcon: nil,
                            text: "Close",
                            rightIcon: nil,
                            textColor: Color("Black100"),
                            bgColor: Color("Yellow100"),
                            strokeColor: nil
                        )
                    }
                    Spacer().frame(height: 24)
                }
            }
            .scrollIndicators(.hidden)
            .padding(.horizontal, 24)
        }
    }
}

struct IconWText: View {
    
    let icon: String
    let text: LocalizedStringKey
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .roundedFont(size: 20, weight: .heavy, color: Color("White70"))
                .frame(width: 40)
            Text(text)
                .roundedFont(size: 16, weight: .medium, color: Color("White70"))
            Spacer()
        }
    }
}

struct RuleText: View {
    
    let icon: String
    let iconColor: Color
    let text: LocalizedStringKey
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: icon)
                .roundedFont(size: 20, weight: .semibold, color: iconColor)
            Text(text)
                .roundedFont(size: 20, weight: .semibold, color: Color("White100"))
            Spacer()
        }
    }
}
