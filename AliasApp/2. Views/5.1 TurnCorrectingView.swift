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
    
    var body: some View {
        ZStack {
            
            // BG
            
            Color("Black100")
                .ignoresSafeArea()
            
            // TABLE
            
            ScrollView(.vertical) {
                
                VStack(spacing: 0) {
                    
                    Spacer()
                        .frame(height: 52)

                    ForEach(gameManager.roundWordsStorage.words) { word in
                        VStack(spacing: 0) {
                            Rectangle()
                                .fill(Color("White06"))
                                .frame(height: 1)
                            Spacer()
                            HStack {
                                Image(systemName: word.isGuessed ? "checkmark" : "xmark")
                                    .roundedFont(size: 24, weight: .semibold, color: word.isGuessed ? Color("Green100") : Color("Red100"))
                                    .frame(width: 28)
                                Text(word.word)
                                    .roundedFont(size: 24, weight: .semibold, color: word.isGuessed ? Color("White100") : Color("White70"))
                                Spacer()
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                AudioManager.shared.playButton2()
                                gameManager.roundWordsStorage.toggleGuess(for: word)
                            }
                            Spacer()
                        }
                        .frame(height: 60)
                    }
                }
                .padding(.horizontal, 20)
                
                Spacer()
                    .frame(height: 190)
            }.scrollIndicators(.hidden)
            
            VStack(spacing: 0) {
                
                HStack {
                    Text("Check guessed words:")
                        .frame(height: 52)
                        .roundedFont(size: 16, weight: .medium, color: Color("White70"))
                    Spacer()
                }
                .padding(.horizontal, 20)
                .background(
                    Color("Black100")
                        .opacity(0.97)
                        .ignoresSafeArea()
                )
                
                Spacer()
                
                // FOOTER
                    
                VStack(spacing: 12) {
                    
                    HStack(spacing: 10) {
                        Text("Earned\npoints")
                            .multilineTextAlignment(.trailing)
                            .roundedFont(size: 16, weight: .medium, color: Color("Black100"))
                        Text("\(gameManager.roundWordsStorage.guessedCount)")
                            .roundedFont(size: 40, weight: .heavy, color: Color("Black100"))
                    }
                    
                    Button {
                        AudioManager.shared.playButton1()
                        gameManager.nextTurn()
                        if gameManager.isGameOver {
                            coordinator.goToFinal()
                        } else {
                            coordinator.goBack()
                        }
                    } label: {
                        ButtonPrimary(
                            leftIcon: "checkmark",
                            text: "Words Checked",
                            rightIcon: nil,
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
}

#Preview {
    TurnCorrectingView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
}
