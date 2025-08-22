import SwiftUI

// Основной экран настроек игры
struct GameSettingsView: View {
    
    @Environment(GameManager.self) var gameManager
    @Environment(NavigationCoordinator.self) var coordinator
    
    @State private var didSwipe = false

    var body: some View {
        ZStack {
            
            Color("Black100")
                .edgesIgnoringSafeArea(.all)
            
            ScrollView(.vertical, showsIndicators: false) {
                
                Spacer().frame(height: 48)
                
                VStack(spacing: 0) {
                    ForEach(Array(gameManager.teamsManager.teams.enumerated()), id: \.element.id) { index, team in
                        TeamRowView(
                            index: index,
                            team: team,
                            showDelete: gameManager.teamsManager.teams.count > 2,
                            onDelete: {
                                gameManager.teamsManager.removeTeam(team)
                            },
                            onUpdateName: { newName in
                                gameManager.teamsManager.updateTeamName(team, newName: newName)
                            }
                        )
                    }

                    HStack {
                        Button {
                            AudioManager.shared.playButton2()
                            gameManager.teamsManager.addNewTeam()
                        } label: {
                            ButtonSecondary(
                                leftIcon: "plus",
                                text: "Add new team",
                                rightIcon: nil,
                                textColor: Color("Green100")
                            )
                            .padding(.vertical, 10)
                        }
                        Spacer()
                    }
                }
                Spacer().frame(height: 80)
            }
            
            VStack {
                
                HeaderView(leftButtonType: .back, title: "Teams")
                
                Spacer()
                
                Button {
                    AudioManager.shared.playButton1()
                    coordinator.goToWords()
                } label: {
                    ButtonPrimary(
                        leftIcon: nil,
                        text: "Choose the Words",
                        rightIcon: "arrow.right",
                        textColor: Color("Black100"),
                        bgColor: Color("Green100"),
                        strokeColor: nil
                    )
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

struct TeamRowView: View {
    let index: Int
    var team: Team
    var showDelete: Bool
    var onDelete: () -> Void
    var onUpdateName: (String) -> Void

    @State private var name: String = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("\(index + 1) ")
                    .roundedFont(size: 28, weight: .heavy, color: Color("White70"))
                    .padding(.leading, 20)

                TextField("Team name", text: $name)
                    .focused($isFocused)
                    .frame(height: 68)
                    .onChange(of: name) {
                        onUpdateName(name)
                    }
                    .onChange(of: isFocused) {
                        if !isFocused {
                            handleEmptyName()
                        }
                    }
                    .roundedFont(size: 28, weight: .heavy, color: Color("White100"))

                Spacer()

                if showDelete {
                    Button(action: {
                        AudioManager.shared.playButton2()
                        onDelete()
                    }) {
                        Image(systemName: "trash")
                            .roundedFont(size: 20, weight: .semibold, color: Color("Red100"))
                            .frame(width: 60, height: 68)
                    }
                }
            }

            Rectangle()
                .fill(Color("White06"))
                .padding(.horizontal, 20)
                .frame(height: 1)
        }
        .onAppear {
            name = team.name
        }
    }

    private func handleEmptyName() {
        if name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            name = "Team \(index + 1)"
            onUpdateName(name)
        }
    }
}


#Preview {
    GameSettingsView()
        .environment(GameManager())
        .environment(NavigationCoordinator())
}
