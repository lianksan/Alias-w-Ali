import SwiftUI

struct CountDownView: View {
    @Environment(AudioManager.self) private var audio
    @Environment(\.scenePhase) private var scenePhase
    
    @State private var countdownValue = 3
    @State private var countdownTimer: Timer?
    @State private var numberOffset: CGFloat = 0
    @State private var isCancelled = false
    @State private var hasStarted = false
    
    let onComplete: () -> Void
    let onCancel: () -> Void
    
    private let speedMultiplier: Double = 1.5
    private var tickInterval: Double { 1.0 / speedMultiplier } // ~0.6667s
    
    var body: some View {
        ZStack {
            Color("Black100").edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 48) {
                Spacer()
                
                Text(String(countdownValue))
                    .roundedFont(size: 160, weight: .heavy, color: Color("Yellow100"))
                    .offset(y: numberOffset)
                    .onChange(of: countdownValue) { _, _ in
                        // звук при смене цифры (но не на первом рендере)
                        if hasStarted {
                            audio.playCountdown()
                        }
                        animateNumber()
                    }
                
                BigButton(
                    title: "Stop",
                    kind: .outline,
                    textColor: Color("White70"),
                    strokeColor: Color("White20"),
                    action: {
                        audio.playButton2()
                        cancelCountdown()
                        onCancel()
                    }
                )
                
                Spacer()
            }
        }
        .onAppear {
            hasStarted = false
            startCountdown()
            animateNumber()
            // разрешаем звук только после первичного показа
            DispatchQueue.main.async { hasStarted = true }
        }
        .onDisappear {
            cancelCountdown()
        }
        .onChange(of: scenePhase) { _, newPhase in
            switch newPhase {
            case .inactive, .background:
                cancelCountdown()
            case .active:
                if countdownTimer == nil && countdownValue > 0 && !isCancelled {
                    startCountdown()
                }
            @unknown default:
                break
            }
        }
    }
    
    private func startCountdown() {
        countdownTimer?.invalidate()
        if countdownValue <= 0 || countdownValue > 3 {
            countdownValue = 3
        }
        isCancelled = false
        
        countdownTimer = Timer.scheduledTimer(withTimeInterval: tickInterval, repeats: true) { _ in
            guard !isCancelled else { return }
            
            if countdownValue > 1 {
                countdownValue -= 1
            } else {
                countdownTimer?.invalidate()
                countdownTimer = nil
                onComplete()
            }
        }
    }
    
    private func cancelCountdown() {
        isCancelled = true
        countdownTimer?.invalidate()
        countdownTimer = nil
    }
    
    private func animateNumber() {
        numberOffset = -24
        withAnimation(.easeOut(duration: 0.35 / speedMultiplier)) {
            numberOffset = 0
        }
    }
}

#Preview {
    CountDownView(onComplete: {}, onCancel: {})
        .environment(AudioManager.shared)
}
