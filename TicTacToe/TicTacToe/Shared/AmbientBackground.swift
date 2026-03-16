//
//  AmbientBackground.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct AmbientBackground: View {
    @State private var animate = false
    
    var body: some View {
        ZStack {
            Circle()
                .fill(Color(hex: "#FF6B6B").opacity(0.06))
                .frame(width: 400, height: 400)
                .blur(radius: 80)
                .offset(x: animate ? -60 : 60, y: animate ? -100 : -50)
            
            Circle()
                .fill(Color(hex: "#4ECDC4").opacity(0.06))
                .frame(width: 350, height: 350)
                .blur(radius: 70)
                .offset(x: animate ? 80 : -30, y: animate ? 200 : 150)
            
            Circle()
                .fill(Color(hex: "#A8E6CF").opacity(0.04))
                .frame(width: 300, height: 300)
                .blur(radius: 60)
                .offset(x: animate ? 40 : -80, y: animate ? -200 : -120)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 8).repeatForever(autoreverses: true)) {
                animate = true
            }
        }
    }
}
