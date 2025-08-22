import SwiftUI
import Lottie
import AVFoundation

struct RoundView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator

    @State private var timeRemaining = 30
    @State private var timerActive = false
    @State private var timer: Timer?
    @State private var showPopUp: Bool = false

    @State private var buttonsDisabled = false
    
    @State private var dragOffset: CGSize = .zero
    @State private var backgroundColor: Color = Color("Yellow100")
    @State private var currentLottie: String = "yellow"
    @State private var currentIcon: String = "heart"

    var body: some View {
        ZStack {
            Color("Black100").edgesIgnoringSafeArea(.all)

            VStack(spacing: 0) {
                HeaderView(leftButtonType: .close, title: "Round #\(gameManager.roundManager.roundNumber)")
                timerView
                Spacer().frame(height: 60)
                LottieView(animation: .named(currentLottie))
                    .playing()
                    .looping()
                    .frame(maxWidth: .infinity, maxHeight: 120)
                    .onTapGesture {
                        AudioManager.shared.playTouch()
                    }
                VStack(spacing: 0) {
                    Spacer()
                    wordCard
                    Spacer()
                    VStack(spacing: 12) {
                        HStack(spacing: 12) {
                            VStack(spacing: 8) {
                                Button {
                                    backgroundColor = Color("Red100")
                                    currentLottie = "red"
                                    AudioManager.shared.playSkip()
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

                                Text("-1 point")
                                    .roundedFont(size: 14, weight: .regular, color: Color("Black70"))
                            }
                            VStack(spacing: 8) {
                                Button {
                                    backgroundColor = Color("Green100")
                                    currentLottie = "green_happy"
                                    AudioManager.shared.playCorrect()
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
                AudioManager.shared.playStart()
            }
            .onDisappear {
                stopTimer()
            }

            if showPopUp {
                TurnCorrectingView()
            }
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
    
    // MARK: TIMER

    private var timerView: some View {
        VStack(spacing: 12) {
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color("White06"))
                        .frame(height: 2)
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color("White70"))
                        .frame(width: geometry.size.width * CGFloat(timeRemaining) / CGFloat(gameManager.roundManager.roundTime), height: 2)
                        .animation(.linear(duration: 1), value: timeRemaining)
                }
            }
            .frame(height: 2)
            .padding(.horizontal, 20)
            if timeRemaining <= 0 {
                Text("Time is over")
                    .roundedFont(size: 14, weight: .regular, color: Color("Red100"))
            } else {
                Text("Time left: \(timeRemaining)s")
                    .roundedFont(size: 14, weight: .regular, color: timeRemaining > 5 ? Color("White70") : Color("Red100"))
            }
        }
    }
    
    private func startTimer() {
        timeRemaining = gameManager.roundManager.roundTime
        timerActive = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1

                if timeRemaining == 4 {
                    AudioManager.shared.playTick()
                }
            } else {
                stopTimer()
                AudioManager.shared.playFinish()
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timerActive = false
    }
    
    // MARK: WORD CARD

    private var wordCard: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 42)
                .stroke(style: StrokeStyle(lineWidth: 2, dash: [12, 12]))
                .foregroundColor(Color("Black100").opacity(0.2))
                .frame(maxWidth: .infinity, maxHeight: 250)
                .padding(.horizontal, 20)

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
                                AudioManager.shared.playCorrect()
                                gameManager.guessTheWord()
                                if !timerActive {
                                    showPopUp = true

                                }
                            } else if value.translation.width < -50 {
                                AudioManager.shared.playSkip()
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
}
