import SwiftUI
import Lottie

struct LanguageOption: Hashable {
    let label: String
    let code: String
}

struct HomeView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    
    let languageRows: [[LanguageOption]] = [
        [ .init(label: "English", code: "en"),
          .init(label: "Русский", code: "ru"),
          .init(label: "Polski", code: "pl")],
        [ .init(label: "Беларуская", code: "be"),
          .init(label: "Українська", code: "uk") ]
    ]
    
    @State private var showRules = false

    var body: some View {
        ZStack {
            
            Color("Black100")
                .edgesIgnoringSafeArea(.all)
                .ignoresSafeArea()
            
            MeshGradientView()
            
            VStack(spacing: 0) {
                
                HeaderView(leftButtonType: .empty, title: " ", bgOpacity: 0.0)
                
                // MARK: HEADER TEXTS
                
                VStack(spacing: 0) {
                    Text("app_name")
                        .roundedFont(size: 40, weight: .heavy, color: Color("White100"))
                    Spacer().frame(maxHeight: 8)
                    Text("Explain words without using the word itself, any translations, gestures, or root words.")
                        .roundedFont(size: 16, weight: .medium, color: Color("White70"))
                    Spacer().frame(maxHeight: 12)
//                    Text("Developed by Pavel Liankevich")
//                        .roundedFont(size: 14, weight: .regular, color: Color("White70"))
//                        .opacity(0.6)
                    HStack(spacing: 4) {
                        Text("Developed by")
                            .roundedFont(size: 14, weight: .regular, color: Color("White70"))
                        Link(destination: URL(string: "https://buymeacoffee.com/lenkevich")!) {
                            Text("Pavel Liankevich")
                                .roundedFont(size: 14, weight: .regular, color: Color("White70"))
                                .underline()
                        }
                    }
                    .opacity(0.6)
                    
                }
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)
                
                Spacer()
                
                // MARK: LANGUAGE TOGGLES
                
                VStack(spacing: 16) {
                    HStack(spacing: 6) {
                        Image(systemName: "globe")
                        Text("Language:")
                    }.roundedFont(size: 16, weight: .medium, color: Color("White70"))
                    VStack(spacing: 6) {
                        ForEach(languageRows, id: \.self) { row in
                            HStack(spacing: 6) {
                                ForEach(row, id: \.self) { item in
                                    LanguageButton(label: item.label, code: item.code)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .multilineTextAlignment(.center)
                        }
                    }
                    .padding(.horizontal, 24)
                }
                
                Spacer()
                
                // MARK: FOOTER
                
                VStack(spacing: 0) {
                    
                    LottieView(animation: .named("green_calm"))
                      .playing()
                      .looping()
                      .frame(maxWidth: .infinity, maxHeight: 120)
                      .onTapGesture {
                          AudioManager.shared.playTouch()
                      }
                    
                    VStack(spacing: 12) {
                        Button {
                            AudioManager.shared.playButton1()
                            showRules = true
                        } label: {
                            ButtonSecondary(
                                leftIcon: "info.circle",
                                text: "How to Play",
                                rightIcon: nil,
                                textColor: Color("Black100")
                            )
                        }
                        .sheet(isPresented: $showRules) {
                            HowToPlayView(isPresenting: $showRules)
                        }
                        Button {
                            AudioManager.shared.playButton1()
                            coordinator.goToSettings()
                        } label: {
                            ButtonPrimary(
                                leftIcon: nil,
                                text: "Start the Game",
                                rightIcon: "arrow.right",
                                textColor: Color("White100"),
                                bgColor: Color("Black100"),
                                strokeColor: nil
                            )
                        }
                    }
                    .padding(.top, 20)
                    .padding(.bottom, 12)
                    .frame(maxWidth: .infinity)
                    .background(
                        Rectangle()
                            .fill(Color("Green100"))
                            .cornerRadius(30, corners: [.topLeft, .topRight])
                            .ignoresSafeArea(edges: .bottom)
                    )
                }
            }
        }
        .onChange(of: showRules) {
            AudioManager.shared.playSwipe()
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
}

struct LanguageButton: View {
    let label: String
    let code: String

    @AppStorage("SelectedLanguage") var selectedLanguage = Locale.current.language.languageCode?.identifier ?? "en"
    @State private var animationIDs: [UUID] = []

    private var isActive: Bool {
        code == selectedLanguage
    }

    var body: some View {
        Button {
            AudioManager.shared.playButton2()

            if code == "be" {
                let id = UUID()
                animationIDs.append(id)

                // Удаление через 2 сек
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    animationIDs.removeAll { $0 == id }
                }
            }

            // Смена языка чуть позже (чтобы анимация успела отрисоваться)
            DispatchQueue.main.async {
                selectedLanguage = code
            }
        } label: {
            Text(label)
                .roundedFont(size: 16, weight: .medium, color: isActive ? Color("Black100") : Color("White70"))
                .padding(.horizontal, 16)
                .frame(height: 44)
                .background(isActive ? Color("Yellow100") : Color.clear)
                .cornerRadius(30)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .strokeBorder(isActive ? Color.clear : Color("White20"), lineWidth: 1)
                )
                .overlay(alignment: .top) {
                    ForEach(animationIDs, id: \.self) { _ in
                        LottieView(animation: .named("hearts"))
                            .playing()
                            .frame(width: 200, height: 200)
                            .offset(y: -150)
                            .allowsHitTesting(false)
                    }
                }
        }
        .disabled(isActive && code != "be")
    }
}


#Preview{
    HomeView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
}
