import SwiftUI
import Lottie
import AVFoundation

struct RoundView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) var audio
    @Environment(\.scenePhase) private var scenePhase

    @State private var timeRemaining = 30
    @State private var timerActive = false
    @State private var timer: Timer?
    @State private var showPopUp: Bool = false

    @State private var buttonsDisabled = false
    
    @State private var dragOffset: CGSize = .zero
    @State private var backgroundColor: Color = Color("Yellow100")
    @State private var currentLottie: String = "yellow"
    @State private var currentIcon: String = "heart"
    
    @State private var dashPhase: CGFloat = 0

    var body: some View {
        
        ZStack {
            
            // MARK: Background
            
            Color("Black100").edgesIgnoringSafeArea(.all)
            
            ArcsBackground()
            
            // MARK: Layout

            VStack(spacing: 0) {
                
                HeaderView(leftButtonType: .close, title: "Round #\(gameManager.roundManager.roundNumber)")
                
                timerView
                
                Spacer().frame(height: 80)
                
                LottieView(animation: .named(currentLottie))
                    .playing()
                    .looping()
                    .frame(maxWidth: .infinity, maxHeight: 120)
                    .onTapGesture {
                        audio.playTouch()
                    }
                
                VStack(spacing: 0) {
                    
                    // MARK: Card
                    
                    Spacer()
                    
                    wordCard
                    
                    Spacer()
                    
                    // MARK: Buttons
                    
                    VStack(spacing: 12) {
                        HStack(spacing: 12) {
                            VStack(spacing: 8) {
                                Button {
                                    backgroundColor = Color("Red100")
                                    currentLottie = "red"
                                    audio.playSkip()
                                    gameManager.skipTheWord()
                                    buttonsDisabled = true
                                    if !timerActive {
                                        showPopUp = true

                                    }
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                                        buttonsDisabled = false
                                        backgroundColor = Color("Yellow100")
                                        currentLottie = "yellow"
                                    }
                                } label: {
                                    Text("Skip")
                                    .roundedFont(size: 20, weight: .semibold, color: Color("Black100"))
                                    .lineLimit(1)
                                    .frame(height: 60)
                                    .padding(.horizontal, 28)
                                    .frame(minWidth: 120)
                                    .frame(maxHeight: 60)
                                    .background(Color.clear)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 30)
                                            .stroke(Color("Black100"), lineWidth: 4)
                                    )
                                    .cornerRadius(30)
                                }
                                .disabled(buttonsDisabled)

                                Text(gameManager.skipPenaltyEnabled ? "-1 point" : "0 points")
                                    .roundedFont(size: 14, weight: .regular, color: Color("Black70"))
                            }
                            VStack(spacing: 8) {
                                Button {
                                    backgroundColor = Color("Green100")
                                    currentLottie = "green_happy"
                                    audio.playCorrect()
                                    gameManager.guessTheWord()
                                    buttonsDisabled = true
                                    if !timerActive {
                                        showPopUp = true
                                    }
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                                        buttonsDisabled = false
                                        backgroundColor = Color("Yellow100")
                                        currentLottie = "yellow"
                                    }
                                } label: {
                                    Text("Guessed")
                                    .roundedFont(size: 20, weight: .semibold, color: Color("White100"))
                                    .lineLimit(1)
                                    .frame(maxWidth: .infinity, maxHeight: 60)
                                    .background(Color("Black100"))
                                    .cornerRadius(30)
                                }
                                .disabled(buttonsDisabled)

                                Text("+1 point")
                                    .roundedFont(size: 14, weight: .regular, color: Color("Black70"))
                            }
                        }
                        .padding(.horizontal, 28)
                    }
                    .padding(.bottom, 12)
                    .frame(maxWidth: .infinity)
                }.background(
                    Rectangle()
                        .fill(backgroundColor)
                        .cornerRadius(30, corners: [.topLeft, .topRight])
                        .ignoresSafeArea(edges: .bottom)
                )
            }
            .onAppear {
                startTimer()
                audio.playStart()
            }
            .onDisappear {
                stopTimer()
            }
            .onChange(of: scenePhase) { _, newPhase in
                switch newPhase {
                case .inactive, .background:
                    stopTimer()
                case .active:
                    if timer == nil, !showPopUp, timeRemaining > 0 {
                        startTimer()
                    }
                @unknown default:
                    break
                }
            }

            if showPopUp {
                TurnCorrectingView()
            }
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
    
    // MARK: Timer

    private var timerView: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {

                RoundedRectangle(cornerRadius: 2)
                    .fill(Color("White20"))
                    .frame(height: 2)

                RoundedRectangle(cornerRadius: 2)
                    .fill(timerColor(for: progress)) // 👈 динамический цвет
                    .frame(
                        width: geometry.size.width * progress,
                        height: 2
                    )
                    .animation(.linear(duration: 1), value: timeRemaining)
            }
        }
        .frame(height: 2)
        .padding(.horizontal, 20)
    }
    
    private var progress: CGFloat {
        guard gameManager.roundManager.roundTime > 0 else { return 0 }
        return CGFloat(timeRemaining) / CGFloat(gameManager.roundManager.roundTime)
    }

    private func timerColor(for progress: CGFloat) -> Color {
        let green = UIColor(named: "Green100")!
        let yellow = UIColor(named: "Yellow100")!
        let red = UIColor(named: "Red100")!

        if progress > 0.5 {
            // Green → Yellow
            let t = (1.0 - progress) * 2.0
            return Color(interpolate(from: green, to: yellow, t: t))
        } else {
            // Yellow → Red
            let t = (0.5 - progress) * 2.0
            return Color(interpolate(from: yellow, to: red, t: t))
        }
    }

    private func interpolate(from: UIColor, to: UIColor, t: CGFloat) -> UIColor {
        var fr: CGFloat = 0, fg: CGFloat = 0, fb: CGFloat = 0, fa: CGFloat = 0
        var tr: CGFloat = 0, tg: CGFloat = 0, tb: CGFloat = 0, ta: CGFloat = 0

        from.getRed(&fr, green: &fg, blue: &fb, alpha: &fa)
        to.getRed(&tr, green: &tg, blue: &tb, alpha: &ta)

        return UIColor(
            red: fr + (tr - fr) * t,
            green: fg + (tg - fg) * t,
            blue: fb + (tb - fb) * t,
            alpha: fa + (ta - fa) * t
        )
    }

    
    private func startTimer() {
        if timeRemaining <= 0 || timeRemaining > gameManager.roundManager.roundTime {
            timeRemaining = gameManager.roundManager.roundTime
        }
        timerActive = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1

                if timeRemaining == 4 {
                    audio.playTick()
                }
            } else {
                stopTimer()
                audio.playFinish()
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
        timerActive = false
    }
    
    // MARK: WORD CARD

    private var wordCard: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 42)
                .stroke(
                    style: StrokeStyle(
                        lineWidth: 2,
                        lineCap: .round,
                        dash: [12, 12],
                        dashPhase: dashPhase
                    )
                )
                .foregroundColor(Color("Black100").opacity(0.2))
                .padding(.horizontal, 20)
                .frame(maxWidth: .infinity, maxHeight: 250)
                .onAppear {
                    dashPhase = 0
                    withAnimation(
                        .linear(duration: 1.2)
                        .repeatForever(autoreverses: false)
                    ) {
                        dashPhase = -48
                    }
                }


            Image(systemName: currentIcon)
                .roundedFont(size: 44, weight: .regular, color: Color("Black100").opacity(0.2))

            RoundedRectangle(cornerRadius: 30)
                .fill(Color("White100"))
                .padding(.horizontal, 32)
                .frame(maxWidth: .infinity, maxHeight: 226)
                .overlay(
                    Group {
                        if let word = gameManager.wordsManager.currentWord {
                            Text(word)
                                .roundedFont(size: 28, weight: .heavy, color: Color("Black100"))
                                .padding(.horizontal, 28)
                                .multilineTextAlignment(.center)
                                .fixedSize(horizontal: false, vertical: true)
                        } else {
                            Text("Out of words")
                                .roundedFont(size: 28, weight: .heavy, color: Color("Black70"))
                                .padding(.horizontal, 28)
                                .multilineTextAlignment(.center)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                )
                .offset(x: dragOffset.width)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            dragOffset = value.translation
                            if value.translation.width > 50 {
                                backgroundColor = Color("Green100")
                                currentLottie = "green_happy"
                                currentIcon = "heart"
                            } else if value.translation.width < -50 {
                                backgroundColor = Color("Red100")
                                currentLottie = "red"
                                currentIcon = "heart.slash"
                            } else {
                                backgroundColor = Color("Yellow100")
                                currentLottie = "yellow"
                                currentIcon = "star"
                            }
                        }
                        .onEnded { value in
                            if value.translation.width > 50 {
                                audio.playCorrect()
                                gameManager.guessTheWord()
                                if !timerActive {
                                    showPopUp = true
                                }
                            } else if value.translation.width < -50 {
                                audio.playSkip()
                                gameManager.skipTheWord()
                                if !timerActive {
                                    showPopUp = true
                                }
                            }
                            dragOffset = .zero
                            backgroundColor = Color("Yellow100")
                            currentLottie = "yellow"
                            currentIcon = "star"
                        }
                )
        }
    }
}

#Preview {
    RoundView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
        .environment(AudioManager.shared)
}
