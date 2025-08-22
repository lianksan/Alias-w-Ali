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
    
    @State private var didSwipe = false
    @State private var selectedDifficulties: Set<String> = []

    var body: some View {
        ZStack {
            Color("Black100").edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 16) {
                ScrollView(.vertical, showsIndicators: false) {
                    Spacer().frame(height: 60)
                    
                    VStack(spacing: 12) {
                        ForEach(gameManager.wordsManager.wordsLevels) { level in
                            DifficultyCard(
                                icon: level.icon,
                                difficulty: level.title,
                                example: level.example,
                                words: level.words,
                                isSelected: selectedDifficulties.contains(level.title),
                                onTap: {
                                    AudioManager.shared.playButton2()
                                    if selectedDifficulties.contains(level.title) {
                                        selectedDifficulties.remove(level.title)
                                    } else {
                                        selectedDifficulties.insert(level.title)
                                    }
                                }
                            )
                        }
                        .padding(.horizontal, 20)
                    }.padding(.bottom, 16)
                    
                    Spacer().frame(height: 60)
                    Spacer()
                }
            }
            
            VStack(spacing: 0) {
                HeaderView(leftButtonType: .back, title: "Words difficulty")
                
                Spacer()
                
                if !selectedDifficulties.isEmpty {
                    Button {
                        AudioManager.shared.playButton1()
                        gameManager.wordsManager.choosenWordsSet = gameManager.wordsManager.wordsLevels
                            .filter { selectedDifficulties.contains($0.title) }
                            .flatMap { $0.words }
                        gameManager.wordsManager.generateNewWord()
                        coordinator.goToPreparing()
                    } label: {
                        ButtonPrimary(
                            leftIcon: nil,
                            text: "Next",
                            rightIcon: "arrow.right",
                            textColor: Color("Black100"),
                            bgColor: Color("Green100"),
                            strokeColor: nil
                        )
                    }
                }
            }
            .padding(.bottom, 12)
        }
        .gesture(
            DragGesture()
                .onEnded { value in
                    if value.translation.width > 50 && !didSwipe {
                        AudioManager.shared.playSwipe()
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


struct DifficultyCard: View {
    let icon: String
    let difficulty: String
    let example: String
    let words: [String]
    var isSelected: Bool
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .roundedFont(size: 40, weight: .semibold, color: isSelected ? Color("Black100") : Color("White70"))
                    .frame(width: 56)
                VStack(alignment: .leading, spacing: 4) {
                    Text(difficulty)
                        .roundedFont(size: 24, weight: .semibold, color: isSelected ? Color("Black100") : Color("White100"))
                    Text(example)
                        .roundedFont(size: 14, weight: .regular, color: isSelected ? Color("Black100") : Color("White70"))
                        .multilineTextAlignment(.leading)
                }
                Spacer()
                Image(systemName: "checkmark")
                    .roundedFont(size: 24, weight: .semibold, color: isSelected ? Color("Black100") : Color("Black100"))
            }
            .frame(height: 120)
            .padding(.horizontal, 32)
            .background(isSelected ? Color("Yellow100") : Color("Black100"))
            .cornerRadius(30)
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(Color("White06"), lineWidth: isSelected ? 0 : 1)
            )
        }
    }
}


#Preview {
    WordsChoosingView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
}
