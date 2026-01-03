import SwiftUI
import Lottie

struct HeaderView: View {

    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) private var audio

    enum LeftButtonType { case back, close, language }
    
    let leftButtonType: LeftButtonType
    let title: LocalizedStringKey
    
    @State private var showCloseAlert = false

    private let showLanguagePopup: Binding<Bool>?

    @AppStorage("SelectedLanguage")
    private var selectedLanguage: String =
        Locale.current.language.languageCode?.identifier ?? "en"

    private var languageShortTitle: String {
        switch selectedLanguage {
        case "en": return "English"
        case "pl": return "Polski"
        case "ru": return "Русский"
        case "be": return "Беларуская"
        case "uk": return "Українська"
        default: return selectedLanguage
        }
    }

    init(
        leftButtonType: LeftButtonType,
        title: LocalizedStringKey,
        showLanguagePopup: Binding<Bool>? = nil
    ) {
        self.leftButtonType = leftButtonType
        self.title = title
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
//        .background(Color("Black100")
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
                showCloseAlert = true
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
                    Text(languageShortTitle)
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
