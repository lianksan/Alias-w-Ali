//
//  5.1 TurnEndingPopUp.swift
//  Alias
//
//  Created by Павел Ленкевич on 12.03.25.
//

import SwiftUI

struct TurnCorrectingView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) private var audio
    
    var body: some View {
        
        ZStack {
            
            // MARK: Background
            
            Color("Black100").ignoresSafeArea()
            
            // MARK: Answers list
            
            VStack(spacing: 0) {
                
                ScrollView(.vertical) {
                    
                    VStack(alignment: .leading, spacing: 12) {
                        
                        Text("Check your answers:")
                            .roundedFont(size: 16, weight: .medium, color: Color("White70"))
                            .padding(.top, 16)
                        
                        ForEach(gameManager.roundWordsStorage.words) { word in
                            HStack {
                                Image(systemName: word.isGuessed ? "checkmark" : "xmark")
                                    .roundedFont(size: 24, weight: .semibold, color: word.isGuessed ? Color("Green100") : Color("Red100"))
                                    .frame(width: 28)
                                Text(word.word)
                                    .roundedFont(size: 24, weight: .semibold, color: word.isGuessed ? Color("White100") : Color("White70"))
                                Spacer()
                            }
                            .frame(maxWidth: .infinity)
                            .onTapGesture {
                                AudioManager.shared.playButton2()
                                gameManager.roundWordsStorage.toggleGuess(for: word)
                            }
                            .frame(height: 48)
                        }
                        
                        Spacer().frame(height: 28)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.horizontal, 20)
                }
                .scrollIndicators(.hidden)
                
                // MARK: Footer
                
                VStack(spacing: 20) {
                    
                    VStack(spacing: 0) {
//                        Text("Round result:")
//                            .multilineTextAlignment(.trailing)
//                            .roundedFont(size: 16, weight: .medium, color: Color("Black70"))
                        Text("Points: \(gameManager.roundWordsStorage.calculatePoints(applySkipPenalty: gameManager.skipPenaltyEnabled))")
                            .roundedFont(size: 40, weight: .heavy, color: Color("Black100"))
                    }
                    
                    BigButton(
                        title: "Next",
                        kind: .filled,
                        textColor: Color("White100"),
                        fillColor: Color("Black100"),
                        trailingSystemName: "arrow.right",
                        action: {
                            AudioManager.shared.playButton1()
                            gameManager.nextTurn()
                            if gameManager.isGameOver {
                                coordinator.goToFinal()
                            } else {
                                coordinator.goToPreparing()
                            }
                        }
                    )
                }
                .padding(.top, 40)
                .padding(.bottom, 20)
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
}

#Preview {
    TurnCorrectingView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
        .environment(AudioManager.shared)
}
