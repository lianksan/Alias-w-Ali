//
//  5.2. Countdown.swift
//  Alias
//
//  Created by MacBook on 22/12/2025.
//

import SwiftUI

struct CountDownView: View {
    
    @Environment(NavigationCoordinator.self) var coordinator
    @Environment(AudioManager.self) private var audio
    
    var body: some View {
        
        VStack {
            Text("3")
                .roundedFont(size: 160, weight: .heavy, color: Color("Yellow100"))
            BigButton(
                title: "Stop",
                kind: .outline,
                textColor: Color("White70"),
                strokeColor: Color("White20"),
                action: {
                    audio.playButton1()
                    // go back function
                }
            )
        }
    }
}
