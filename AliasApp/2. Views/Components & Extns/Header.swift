import SwiftUI
import Lottie

struct HeaderView: View {

    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) private var audio

    enum LeftButtonType { case back, close, language }
    
    let leftButtonType: LeftButtonType
    let title: LocalizedStringKey
    /// Whether the close button asks before ending the game. Off when the game is already over.
    private let confirmsClose: Bool
    
    @State private var showCloseAlert = false

    private let showLanguagePopup: Binding<Bool>?

    @AppStorage(AppLanguage.storageKey)
    private var selectedLanguage: AppLanguage = .current()

    init(
        leftButtonType: LeftButtonType,
        title: LocalizedStringKey,
        confirmsClose: Bool = true,
        showLanguagePopup: Binding<Bool>? = nil
    ) {
        self.leftButtonType = leftButtonType
        self.title = title
        self.confirmsClose = confirmsClose
        self.showLanguagePopup = showLanguagePopup
    }


    var body: some View {
        
        // MARK: Layout
        
        ZStack {
            
            HStack(alignment: .center) {
                leftButton
                Spacer()
                musicButton
            }
            
            Text(title)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .truncationMode(.tail)
                .frame(maxWidth: .infinity)
                .allowsHitTesting(false)
        }
        .roundedFont(size: 16, weight: .medium, color: Color("White70"))
        .alert("End the game?", isPresented: $showCloseAlert) {
            Button("No, play", role: .cancel) {}
            Button("Yes, end", role: .destructive) {
                endGame()
            }
        } message: {
            Text("The points scored by the teams will be erased.")
        }
    }
    
    private func endGame() {
        gameManager.newGame()
        coordinator.reset()
    }
    
    // MARK: Left button

    @ViewBuilder
    private var leftButton: some View {
        
        switch leftButtonType {
        case .back:
            Button {
                audio.playButton2()
                audio.playSwipe()
                coordinator.goBack()
            } label: {
                Image(systemName: "arrow.left")
                    .frame(width: 60, height: 48)
            }

        case .close:
            Button {
                audio.playButton2()
                if confirmsClose {
                    showCloseAlert = true
                } else {
                    endGame()
                }
            } label: {
                Image(systemName: "xmark")
                    .frame(width: 60, height: 48)
            }

        case .language:
            Button {
                audio.playButton2()
                showLanguagePopup?.wrappedValue = true
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "globe")
                    Text(selectedLanguage.displayName)
                        .roundedFont(size: 16, weight: .medium, color: Color("White70"))
                }
                .padding(.horizontal, 20)
                .frame(height: 48)
            }
        }
    }
    
    // MARK: Right button

    private var musicButton: some View {
        
        Button {
            audio.playButton2()
            audio.toggleMusic()
        } label: {
            Image(systemName: audio.isPlaying
                  ? "music.quarternote.3"
                  : "music.note.slash")
            .frame(width: 60, height: 48)
        }
    }
}
