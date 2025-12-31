//
//  PreparingView.swift
//  Alias
//
//  Created by Павел Ленкевич on 5.03.25.
//

import SwiftUI

struct PreparingView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) var audio

    @State private var showCountdown = false

    var body: some View {
        
        ZStack {
            
            // MARK: Background
            
            Color("Black100")
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 24) {
                
                // MARK: Teams list
                
                ScrollView(.vertical) {
                    
                    Spacer().frame(height: 80)
                    
                    VStack(alignment: .leading, spacing: 28) {
                        
                        ForEach(Array(gameManager.teamsManager.teams.enumerated()), id: \.element.id) { index, team in
                            VStack(spacing: 4) {
                                HStack(spacing: 12) {
                                    
                                    if index == gameManager.teamsManager.currentTeamIndex {
                                        Image(systemName: "arrow.right")
                                            .roundedFont(size: 28, weight: .heavy, color: Color("Yellow100"))
                                    }
                                    
                                    Text(team.name)
                                        .roundedFont(size: 28, weight: .heavy, color: index == gameManager.teamsManager.currentTeamIndex ? Color("White100") : Color("White70"))
                                    
                                    Spacer()
                                    
                                    Text(String(team.score))
                                        .roundedFont(size: 28, weight: .heavy, color: index == gameManager.teamsManager.currentTeamIndex ? Color("Yellow100") : Color("White70"))
                                }
                                
                                if index == gameManager.teamsManager.currentTeamIndex {
                                    HStack {
                                        Text("It's your turn!")
                                            .roundedFont(size: 16, weight: .medium, color: Color("White70"))
                                            .padding(.leading, 47)
                                        Spacer()
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer().frame(height: 120)
                }
            }
            
            VStack(spacing: 0) {
                
                // MARK: Header
                
                HeaderView(leftButtonType: .close, title: "Round #\(gameManager.roundManager.roundNumber)")
                
                Spacer()
                
                // MARK: Footer
                
                BigButton(
                    title: "Let's Start",
                    kind: .filled,
                    textColor: Color("Black100"),
                    fillColor: Color("Green100"),
                    leadingSystemName: "flag.fill",
                    action: {
                        audio.playButton1()
                        audio.playCountdown()
                        withAnimation(.easeInOut(duration: 0.2)) {
                            showCountdown = true
                        }
                    }
                )
            }
             .padding(.bottom, 28)

            if showCountdown {
                CountDownView(
                    onComplete: {
                        coordinator.goToRound()
                    },
                    onCancel: {
                        showCountdown = false
                    }
                )
                .transition(.opacity)
            }
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
        .onDisappear {
            showCountdown = false
        }
    }
}

#Preview {
    PreparingView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
        .environment(AudioManager.shared)
}
