import SwiftUI
import Lottie

struct FinalView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) var audio

    var body: some View {
        
        ZStack {
            
            // MARK: Background
            
            Color("Black100").edgesIgnoringSafeArea(.all)
            
            ArcsBackground()
                
            // MARK: Teams
            
            ScrollView(.vertical) {
                
                Spacer().frame(height: 80)
                
                VStack(spacing: 28) {
                    
                    ForEach(Array(gameManager.teamsManager.teams.enumerated()), id: \.element.id) { index, team in
                        HStack(spacing: 12) {
                            if team.isWinner {
                                Image(systemName: "trophy.fill")
                                    .roundedFont(size: 28, weight: .heavy, color: Color("Green100"))
                            }
                            
                            Text(team.name)
                                .roundedFont(size: 28, weight: .heavy, color: team.isWinner ? Color("White100") : Color("White70"))
                            Spacer()
                            Text(String(team.score))
                                .roundedFont(size: 28, weight: .heavy, color: team.isWinner ? Color("Green100") : Color("White70"))
                        }
                    }
                    
                    Spacer().frame(height: 300)
                }
                .padding(.horizontal, 20)
            }
            
            VStack(spacing: 0) {
                
                // MARK: Header
                
                HeaderView(leftButtonType: .close, title: "Game is finished", confirmsClose: false)
                
                Spacer()
                
                // MARK: Footer
                
                VStack(spacing: 0) {
                    
                    LottieView(animation: .named("ali_calm"))
                      .playing()
                      .looping()
                      .frame(maxWidth: .infinity, maxHeight: 100)
                      .onTapGesture {
                          audio.playTouch()
                      }
                    
                    VStack(spacing: 20) {
                        
                        Text("One more game?")
                            .multilineTextAlignment(.center)
                            .roundedFont(size: 28, weight: .heavy, color: Color("Black100"))
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        BigButton(
                            title: "Play Again",
                            kind: .filled,
                            textColor: Color("White100"),
                            fillColor: Color("Black100"),
                            trailingSystemName: "arrow.right",
                            action: {
                                audio.playButton1()
                                gameManager.newGame()
                                coordinator.reset()
                            }
                        )
                    }
                    .padding(.top, 36)
                    .padding(.bottom, 20)
                    .frame(maxWidth: .infinity)
                    .background(
                        Rectangle()
                            .fill(Color("Yellow100"))
                            .cornerRadius(30, corners: [.topLeft, .topRight])
                            .ignoresSafeArea(edges: .bottom)
                    )
                }
            }
        }
        .overlay(
            // MARK: Confitti
            LottieView(animation: .named("confitti"))
                .playing()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .aspectRatio(2/3, contentMode: .fill)
                .ignoresSafeArea()
                .allowsHitTesting(false)
                
        )
        .onAppear() {
            audio.playFanfare()
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
    }
}

#Preview {
    FinalView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
        .environment(AudioManager.shared)
}
