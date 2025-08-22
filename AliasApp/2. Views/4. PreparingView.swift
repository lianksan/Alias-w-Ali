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

    var body: some View {
        
        ZStack {
            
            // BACKGROUND
            
            Color("Black100")
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 24) {
                
                // TEAMS
                
                ScrollView(.vertical) {
                    
                    Spacer().frame(height: 60)
                    
                    VStack(spacing: 20) {
                        
                        ForEach(Array(gameManager.teamsManager.teams.enumerated()), id: \.element.id) { index, team in
                            VStack(spacing: 6) {
                                HStack(spacing: 12) {
                                    if index == gameManager.teamsManager.currentTeamIndex {
                                        Image(systemName: "arrow.right")
                                            .roundedFont(size: 28, weight: .heavy, color: Color("Green100"))
                                            .frame(width: 30)
                                    }
                                    
                                    Text(team.name)
                                        .roundedFont(size: 28, weight: .heavy, color: Color("White100"))
                                    Spacer()
                                    Text(String(team.score))
                                        .roundedFont(size: 28, weight: .heavy, color: Color("Yellow100"))
                                }
                                if index == gameManager.teamsManager.currentTeamIndex {
                                    HStack {
                                        Text("It's your turn!")
                                            .roundedFont(size: 16, weight: .medium, color: Color("White70"))
                                            .padding(.leading, 43)
                                        Spacer()
                                    }
                                }
                            }
                            
                            if index < gameManager.teamsManager.teams.count - 1 {
                                Rectangle()
                                    .fill(Color("White06"))
                                    .frame(height: 1)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    Spacer().frame(height: 120)
                    Spacer()
                }
            }
            VStack(spacing: 0) {
                HeaderView(leftButtonType: .close, title: "Round #\(gameManager.roundManager.roundNumber)")
                
                Spacer()
                
                Button {
                    AudioManager.shared.playButton1()
                    coordinator.goToRound()
                } label: {
                    ButtonPrimary(
                        leftIcon: nil,
                        text: "Let’s go",
                        rightIcon: "arrow.right",
                        textColor: Color("Black100"),
                        bgColor: Color("Green100"),
                        strokeColor: nil
                    )
                }
            }.padding(.bottom, 12)
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
}

#Preview {
    PreparingView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
}
