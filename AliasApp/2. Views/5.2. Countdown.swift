//
//  5.2. Countdown.swift
//  Alias
//
//  Created by MacBook on 22/12/2025.
//

import SwiftUI

struct CountDownView: View {
    
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) private var audio
    
    @State private var countdownValue = 3
    @State private var countdownTimer: Timer?
    @State private var numberOffset: CGFloat = 0
    @State private var isCancelled = false
    
    var body: some View {
        
        ZStack {
            
            // MARK: Background
            
            Color("Black100").edgesIgnoringSafeArea(.all)
            
            // MARK: Center content
            
            VStack(spacing: 48) {
                Spacer()
                Text(String(countdownValue))
                    .roundedFont(size: 160, weight: .heavy, color: Color("Yellow100"))
                    .offset(y: numberOffset)
                    .onChange(of: countdownValue) { _, _ in
                        animateNumber()
                    }
                BigButton(
                    title: "Stop",
                    kind: .outline,
                    textColor: Color("White70"),
                    strokeColor: Color("White20"),
                    action: {
                        audio.playButton1()
                        cancelCountdown()
                        coordinator.goBack()
                    }
                )
                Spacer()
            }
        }
        .onAppear {
            startCountdown()
            animateNumber()
        }
        .onDisappear {
            cancelCountdown()
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
    
    private func startCountdown() {
        countdownTimer?.invalidate()
        countdownValue = 3
        isCancelled = false
        
        countdownTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            guard !isCancelled else { return }
            
            if countdownValue > 1 {
                countdownValue -= 1
            } else {
                countdownTimer?.invalidate()
                coordinator.goToRound()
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
        withAnimation(.easeOut(duration: 0.35)) {
            numberOffset = 0
        }
    }
}

#Preview {
    CountDownView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
        .environment(AudioManager.shared)
}
