import SwiftUI

enum LeftButtonType {
    case back, close, empty
}

struct HeaderView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    
    let leftButtonType: LeftButtonType
    let title: LocalizedStringKey
    let bgOpacity: Double
    
    @State private var showCloseAlert = false
    
    init(leftButtonType: LeftButtonType, title: LocalizedStringKey, bgOpacity: Double = 0.97) {
            self.leftButtonType = leftButtonType
            self.title = title
            self.bgOpacity = bgOpacity
        }
    
    var body: some View {
        HStack {
            leftButton
                .frame(width: 60, height: 44)
            Spacer()
            Text(title)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .truncationMode(.tail)
            Spacer()
            musicButton
                .frame(width: 60, height: 44)
        }
        .background(Color("Black100").opacity(bgOpacity))
        .roundedFont(size: 16, weight: .medium, color: Color("White70"))
        .alert("End the game?", isPresented: $showCloseAlert) {
            Button("No, play", role: .cancel) {}
            Button("Yes, end", role: .destructive) {
                gameManager.newGame()
                coordinator.reset()
            }
        } message: {
            Text("The points scored by the teams will be erased.")
        }
    }
    
    // LEFT BUTTON
    
    private var leftButton: some View {
        switch leftButtonType {
        case .back:
            return AnyView(Button(action: {
                AudioManager.shared.playButton2()
                AudioManager.shared.playSwipe()
                coordinator.goBack()
            }) {
                Image(systemName: "arrow.left")
            })
        case .close:
            return AnyView(Button(action: {
                AudioManager.shared.playButton2()
                showCloseAlert = true
            }) {
                Image(systemName: "xmark")
            })
        case .empty:
            return AnyView(Image(systemName: "xmark").opacity(0.0))
        }
    }
    
    // MUSIC BUTTON
    
    private var musicButton: some View {
        Button(action: {
            AudioManager.shared.playButton2()
            AudioManager.shared.toggleMusic()
        }) {
            Image(systemName: AudioManager.shared.isPlaying ? "speaker.wave.2" : "speaker.slash")
        }
    }
}

struct BackgroundBlurView: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let view = UIVisualEffectView(effect: UIBlurEffect(style: .regular))
        DispatchQueue.main.async {
            view.superview?.superview?.backgroundColor = .clear
        }
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}
