//
//  WordsChoosingView.swift
//  Alias
//
//  Created by Павел Ленкевич on 11.03.25.
//

import SwiftUI

struct WordsChoosingView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) var audio
    
    @State private var didSwipe = false
    @State private var selectedDifficulties: Set<String> = []

    var body: some View {
        ZStack {
            
            // MARK: Background
            
            Color("Black100").edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 16) {
                
                ScrollView(.vertical, showsIndicators: false) {
                    
                    Spacer().frame(height: 64)
                    
                    // MARK: Cards
                    
                    VStack(spacing: 12) {
                        
                        ForEach(gameManager.wordsManager.wordsLevels) { level in
                            DifficultyCard(
                                icon: level.icon,
                                difficulty: level.title,
                                example: level.example,
                                words: level.words,
                                isSelected: selectedDifficulties.contains(level.title),
                                onTap: {
                                    audio.playButton2()
                                    if selectedDifficulties.contains(level.title) {
                                        selectedDifficulties.remove(level.title)
                                    } else {
                                        selectedDifficulties.insert(level.title)
                                    }
                                }
                            )
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    Spacer().frame(height: 120)
                    
                    Spacer()
                }
            }
            
            VStack(spacing: 0) {
                
                // MARK: Header
                
                HeaderView(leftButtonType: .back, title: "Words difficulty")
                
                Spacer()
                
                // MARK: Footer
                
                if !selectedDifficulties.isEmpty {
                    BigButton(
                        title: "Next",
                        kind: .filled,
                        textColor: Color("Black100"),
                        fillColor: Color("Green100"),
                        trailingSystemName: "arrow.right",
                        action: {
                            audio.playButton1()
                            gameManager.wordsManager.choosenWordsSet = gameManager.wordsManager.wordsLevels
                                .filter { selectedDifficulties.contains($0.title) }
                                .flatMap { $0.words }
                            gameManager.wordsManager.generateNewWord()
                            coordinator.goToPreparing()
                        }
                    )
                }
            }
            .padding(.bottom, 12)
        }
        .gesture(
            DragGesture()
                .onEnded { value in
                    if value.translation.width > 50 && !didSwipe {
                        audio.playSwipe()
                        didSwipe = true
                        coordinator.goBack()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            didSwipe = false
                        }
                    }
                }
        )
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
}

// MARK: Card component

struct DifficultyCard: View {
    
    let icon: String
    let difficulty: String
    let example: String
    let words: [String]
    var isSelected: Bool
    var onTap: () -> Void

    var body: some View {
        
        Button(action: onTap) {
            
            HStack(spacing: 16) {

                Image(systemName: icon)
                    .roundedFont(size: 40, weight: .heavy, color: isSelected ? Color("Black100") : Color("White70"))
                    .frame(width: 56)

                VStack(alignment: .leading, spacing: 6) {

                    Text(difficulty)
                        .roundedFont(size: 28, weight: .heavy, color: isSelected ? Color("Black100") : Color("White100"))
                        .lineLimit(1)
                        .truncationMode(.tail)

                    Text(example)
                        .roundedFont(size: 14, weight: .regular, color: isSelected ? Color("Black100") : Color("White70"))
                        .lineLimit(1)
                        .truncationMode(.tail)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: "checkmark")
                    .roundedFont(size: 24, weight: .semibold, color: isSelected ? Color("Black100") : Color("Black100"))
            }
            .frame(height: 120)
            .padding(.horizontal, 32)
            .background(isSelected ? Color("Yellow100") : Color("Black100"))
            .cornerRadius(30)
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(Color("White06"), lineWidth: isSelected ? 0 : 2)
            )
        }
    }
}

#Preview {
    WordsChoosingView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
        .environment(AudioManager.shared)
}
