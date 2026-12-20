import SwiftUI
import Lottie

struct HomeView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) private var audio
    
    @State private var showLanguagePopup = false
    
    private var skipPenaltyBinding: Binding<Bool> {
        Binding(
            get: { gameManager.skipPenaltyEnabled },
            set: { gameManager.skipPenaltyEnabled = $0 }
        )
    }

    var body: some View {
        
        ZStack {
            
            // MARK: Background
            
            Color("Black100")
                .edgesIgnoringSafeArea(.all)
                .ignoresSafeArea()
            
            ArcsBackground()
            
            VStack(spacing: 0) {
                
                // MARK: Header
                
                HeaderView(
                    leftButtonType: .language,
                    title: " ",
                    showLanguagePopup: $showLanguagePopup
                )
                
                Spacer()
                
                // MARK: Top texts
                
                VStack(spacing: 8) {
                    Text("app_name")
                        .roundedFont(size: 48, weight: .heavy, color: Color("White100"))
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                        .padding(.horizontal, 20)
                    Text("Explain words without using their parts, translations, cognates, gestures, facial expressions or pointing to objects.")
                        .roundedFont(size: 14, weight: .regular, color: Color("White70"))
                        .frame(maxWidth: 320)
                    
                }
                .multilineTextAlignment(.center)
                
                Spacer()
                    .frame(maxHeight: 44)
                
                // MARK: Settings
                
                VStack(alignment: .center, spacing: 28) {
                    
                    MinutesStepper(
                        title: "Round time",
                        seconds: Binding(
                            get: { gameManager.roundManager.roundTime },
                            set: { gameManager.roundManager.roundTime = $0 }
                        ),
                        minutesRange: 1...60,
                        minutesStep: 1
                    )

                    StepperInput(
                        title: "Points to win",
                        value: Binding(
                            get: { gameManager.roundManager.pointsToWin },
                            set: { gameManager.roundManager.pointsToWin = $0 }
                        ),
                        range: 50...5000,
                        step: 50,
                        displayText: { "\($0)" }
                    )
                    
                    Toggle(
                        title: "Penalty for skipping",
                        isOn: skipPenaltyBinding
                    )
                }
                
                Spacer()
                
                // MARK: FOOTER
                
                VStack(spacing: 0) {
                    
                    ZStack {
                        HStack(spacing: -20){
                            LottieView(animation: .named("ali_scared"))
                                .playing()
                                .looping()
                                .frame(maxWidth: 153, maxHeight: 72)
                            LottieView(animation: .named("ali_happy"))
                                .playing()
                                .looping()
                                .frame(maxWidth: 153, maxHeight: 72)
                        }
                        .padding(.top, 28)
                        LottieView(animation: .named("ali_calm"))
                            .playing()
                            .looping()
                            .frame(maxWidth: 212, maxHeight: 100)
                            .onTapGesture {
                                audio.playTouch()
                            }
                    }
                    
                    VStack(spacing: 24) {
                        
                        BigButton(
                            title: "Set Up Teams",
                            kind: .filled,
                            textColor: Color("White100"),
                            fillColor: Color("Black100"),
                            trailingSystemName: "arrow.right",
                            action: {
                                audio.playButton1()
                                coordinator.goToTeams()
                            }
                        )
                        .runningDashedBorder(cornerRadius: 30, inset: 8)
                        
                        HStack(spacing: 4) {
                            Text("Developed by")
                                .roundedFont(size: 14, weight: .regular, color: Color("Black70"))
                            Link(destination: URL(string: "https://lianksan.github.io")!) {
                                Text("Pavel Liankevich")
                                    .roundedFont(size: 14, weight: .regular, color: Color("Black70"))
                                    .underline()
                            }
                        }
                    }
                    .padding(.top, 36)
                    .padding(.bottom, 8)
                    .frame(maxWidth: .infinity)
                    .background(
                        Rectangle()
                            .fill(Color("Yellow100"))
                            .cornerRadius(30, corners: [.topLeft, .topRight])
                            .ignoresSafeArea(edges: .bottom)
                    )
                }
            }
            if showLanguagePopup {
                LanguageSelectionOverlay { showLanguagePopup = false }
            }
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
}

#Preview{
    HomeView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
        .environment(AudioManager.shared)
}
