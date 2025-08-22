//
//  MeshGradientView.swift
//  Alias
//
//  Created by Павел Ленкевич on 19.04.25.
//

import SwiftUI

struct MeshGradientView: View {
    @State private var animatedColors: [Color] = [
            Color("Yellow100"), Color("Yellow100"), Color("Red100"),
            Color("Red100"), Color("Yellow100"), Color("Red100"),
            Color("Green100"), Color("Green100"), Color("Green100")
        ]
        
    private let allColorSets: [[Color]] = [
        // Оригинал
        [
            Color("Yellow100"), Color("Yellow100"), Color("Red100"),
            Color("Red100"), Color("Yellow100"), Color("Red100"),
            Color("Green100"), Color("Green100"), Color("Green100")
        ],
        // Тёплый взрыв
        [
            Color("Red100"), Color("Orange100"), Color("Yellow100"),
            Color("Orange100"), Color("Red100"), Color("Orange100"),
            Color("Yellow100"), Color("Orange100"), Color("Red100")
        ],
        // Холодный вихрь с затемнением
        [
            Color("Black100"), Color("Green100"), Color("Cyan100"),
            Color("Cyan100"), Color("Blue100"), Color("Black100"),
            Color("Green100"), Color("Cyan100"), Color("Blue100")
        ],
        // Радужный туман
        [
            Color("Purple100"), Color("Pink100"), Color("Red100"),
            Color("Orange100"), Color("Yellow100"), Color("Green100"),
            Color("Cyan100"), Color("Blue100"), Color("Purple100")
        ],
        // Светлое утро с тенями
        [
            Color("Yellow100"), Color("Cyan100"), Color("Green100"),
            Color("Black100"), Color("White100"), Color("Yellow100"),
            Color("Pink100"), Color("Black100"), Color("Cyan100")
        ]
    ]

        
        @State private var currentIndex = 0
    
    var body: some View {
        if #available(iOS 18.0, *) {
            MeshGradient(
                width: 3,
                height: 3,
                points: [
                    [0.0, 0.0], [0.5, 0.0], [1.0, 0.0],
                    [0.0, 0.5], [0.5, 0.5], [1.0, 0.5],
                    [0.0, 1.0], [0.5, 1.0], [1.0, 1.0]
                ],
                colors: animatedColors
            )
            .ignoresSafeArea()
            .opacity(0.05)
            .allowsHitTesting(false)
            .onAppear {
                Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { _ in
                    currentIndex = (currentIndex + 1) % allColorSets.count
                    withAnimation(.easeInOut(duration: 2)) {
                        animatedColors = allColorSets[currentIndex]
                    }
                }
            }
        } else {
                    EmptyView()
        }
    }
}
