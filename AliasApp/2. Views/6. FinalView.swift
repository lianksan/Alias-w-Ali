import SwiftUI
import Lottie

struct FinalView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator

    var body: some View {
        
        ZStack {
            
            // BACKGROUND
            
            Color("Black100")
                .edgesIgnoringSafeArea(.all)
            
            MeshGradientView()
            
            VStack(spacing: 24) {
                
                // HEADER
                
                HeaderView(leftButtonType: .close, title: "That's it", bgOpacity: 0.0)
                
                // TEAMS
                
                ScrollView(.vertical) {
                    VStack(spacing: 16) {
                        
                        ForEach(Array(gameManager.teamsManager.teams.enumerated()), id: \.element.id) { index, team in
                            VStack(spacing: 2) {
                                HStack(spacing: 16) {
                                    if team.isWinner {
                                        Image(systemName: "star.fill")
                                            .roundedFont(size: 28, weight: .heavy, color: Color("Green100"))
                                            .frame(width: 30)
                                    }
                                    
                                    Text(team.name)
                                        .roundedFont(size: 28, weight: .heavy, color: team.isWinner ? Color("White100") : Color("White70"))
                                    Spacer()
                                    Text(String(team.score))
                                        .roundedFont(size: 28, weight: .heavy, color: team.isWinner ? Color("Green100") : Color("White70"))
                                }
                                if team.isWinner {
                                    HStack {
                                        Text("Winner!")
                                            .roundedFont(size: 16, weight: .medium, color: Color("White70"))
                                            .padding(.leading, 47)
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
                }
                
                Spacer()
                
                // FOOTER
                
                VStack(spacing: 0) {
                    LottieView(animation: .named("green_calm"))
                      .playing()
                      .looping()
                      .frame(maxWidth: .infinity, maxHeight: 100)
                      .onTapGesture {
                          AudioManager.shared.playTouch()
                      }
                    
                    VStack(spacing: 20) {
                        Text("Congratulations\non the win!")
                            .multilineTextAlignment(.center)
                            .roundedFont(size: 28, weight: .heavy, color: Color("Black100"))
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)
                        Button {
                            AudioManager.shared.playButton1()
                            gameManager.newGame()
                            coordinator.reset()
                        } label: {
                            ButtonPrimary(
                                leftIcon: nil,
                                text: "Play Again",
                                rightIcon: "arrow.right",
                                textColor: Color("White100"),
                                bgColor: Color("Black100"),
                                strokeColor: nil
                            )
                        }
                    }
                    .padding(.top, 32)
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
        .overlay(
            LottieView(animation: .named("confitti"))
                .playing()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .aspectRatio(2/3, contentMode: .fill)
                .ignoresSafeArea()
                .allowsHitTesting(false)
                
        )
        .onAppear() {
            AudioManager.shared.playFanfare()
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
}

#Preview {
    FinalView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
}
