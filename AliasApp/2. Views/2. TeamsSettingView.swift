import SwiftUI

struct TeamsSettingView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) var audio
    
    @State private var didSwipe = false

    var body: some View {
        
        ZStack {
            
            // MARK: Background
            
            Color("Black100")
                .edgesIgnoringSafeArea(.all)
            
            ScrollView(.vertical, showsIndicators: false) {
                
                Spacer().frame(height: 68)
                
                VStack(alignment: .center, spacing: 0) {
                    
                    // MARK: Teams list
                    
                    ForEach(Array(gameManager.teamsManager.teams.enumerated()), id: \.element.id) { index, team in
                        TeamRowView(
                            index: index,
                            team: team,
                            canDelete: gameManager.teamsManager.teams.count > 2,
                            onDelete: { gameManager.teamsManager.removeTeam(team) }
                        )
                    }
                    
                    Spacer().frame(height: 20)
                    
                    BigButton(
                        title: "Add team",
                        kind: .outline,
                        textColor: Color("White70"),
                        strokeColor: Color("White20"),
                        leadingSystemName: "plus",
                        action: {
                            audio.playButton2()
                            gameManager.teamsManager.addNewTeam()
                        }
                    )
                }
                
                Spacer().frame(height: 120)
            }
            
            VStack {
                
                // MARK: Header
                
                HeaderView(leftButtonType: .back, title: "Teams")
                
                Spacer()
                
                // MARK: Footer
                
                BigButton(
                    title: "Choose the Words",
                    kind: .filled,
                    textColor: Color("Black100"),
                    fillColor: Color("Green100"),
                    trailingSystemName: "arrow.right",
                    action: {
                        audio.playButton1()
                        coordinator.goToWords()
                    }
                )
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

// MARK: Team row component

struct TeamRowView: View {
    
    @Environment(AudioManager.self) var audio
    
    let index: Int
    let team: Team
    let canDelete: Bool
    let onDelete: () -> Void

    var body: some View {
        
        HStack(alignment: .center, spacing: 0) {

            // ID
            HStack(alignment: .center) {
                Spacer()
                Text("\(index + 1)")
                    .roundedFont(size: 28, weight: .heavy, color: Color("White20"))
                Spacer()
                    .frame(width: 18)
            }
            .frame(width: 60, height: 60)
            
            // Name
            Text(team.name)
                .roundedFont(size: 28, weight: .heavy, color: Color("White100"))
                .frame(height: 60)
            
            // Bin
            Button {
                audio.playButton2()
                onDelete()
            } label: {
                Image(systemName: "trash")
                    .roundedFont(
                        size: 20,
                        weight: .semibold,
                        color: canDelete ? Color("Red100") : Color("White20")
                    )
                    .frame(width: 60, height: 60)
            }
            .buttonStyle(.plain)
            .disabled(!canDelete)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    TeamsSettingView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
        .environment(AudioManager.shared)
}
