import SwiftUI

struct LanguageSelectionOverlay: View {
    let onClose: () -> Void

    @Environment(AudioManager.self) private var audio

    @AppStorage(AppLanguage.storageKey)
    private var selectedLanguage: AppLanguage = .current()

    var body: some View {
        
        ZStack {
            
            // MARK: Background
            
            Color("Black100")
                .ignoresSafeArea()
                .allowsHitTesting(false)
            
            // MARK: Content

            VStack(spacing: 48) {
                
                VStack(spacing: 0) {
                    ForEach(AppLanguage.allCases, id: \.self) { language in
                        languageButton(for: language)
                    }
                }

                BigButton(
                    title: "Close",
                    kind: .filled,
                    textColor: Color("Black100"),
                    fillColor: Color("White100"),
                    action: {
                        audio.playButton2()
                        onClose()
                    }
                )
            }
            .padding(.bottom, 20)
        }
    }
    
    // MARK: Language row

    private func languageButton(for language: AppLanguage) -> some View {
        let isActive = (language == selectedLanguage)

        return Button {
            audio.playButton2()
            selectedLanguage = language
            onClose()
        } label: {
            Text(language.displayName)
                .roundedFont(
                    size: 28,
                    weight: .heavy,
                    color: isActive ? Color("Yellow100") : Color("White100")
                )
                .frame(height: 80)
                .contentShape(Rectangle())
                .background(alignment: .leading) {
                    if isActive {
                        HStack(alignment: .center, spacing: 0) {
                            Rectangle()
                                .fill(Color("Yellow100"))
                                .frame(maxWidth: .infinity, maxHeight: 8)
                            Image("hand")
                                .frame(width: 80, height: 80)
                        }
                        .frame(width: 800, height: 80)
                        .offset(x: -800 - 24)
                    }
                }
        }
        .buttonStyle(.plain)
    }



}
