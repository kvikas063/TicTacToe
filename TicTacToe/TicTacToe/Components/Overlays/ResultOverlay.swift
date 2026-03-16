//
//  ResultOverlay.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct ResultOverlay: View {
    @ObservedObject var game: GameModel
    @Binding var showResult: Bool
    @State private var scale: CGFloat = 0.7
    @State private var opacity: Double = 0
    
    var title: String {
        switch game.gameState {
        case .won(let p): return "\(p.rawValue) Wins!"
        case .draw: return "Draw!"
        case .playing: return ""
        }
    }
    
    var emoji: String {
        switch game.gameState {
        case .won: return "trophy.fill"
        case .draw: return "🤝"
        case .playing: return ""
        }
    }
    
    var accentColor: Color {
        switch game.gameState {
        case .won(let p): return p.color
        case .draw: return Color(hex: "#A8E6CF")
        case .playing: return .white
        }
    }
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()
                .onTapGesture {
                    dismiss()
                }
            
            VStack(alignment: .center, spacing: 24) {
//                Text(emoji)
//                    .font(.system(size: 60))
//                    .fontDesign(.default)
                
                Text(title)
                    .font(.system(size: 38, weight: .black, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [accentColor, accentColor.opacity(0.7)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                
                HStack(spacing: 16) {
                    OverlayButton(title: "Play Again", color: accentColor, filled: true) {
                        dismiss()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            game.resetGame()
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
            .padding(36)
            .background(
                RoundedRectangle(cornerRadius: 32)
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "#1E2235"), Color(hex: "#191C2D")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 32)
                            .strokeBorder(accentColor.opacity(0.3), lineWidth: 1.5)
                    )
                    .shadow(color: accentColor.opacity(0.2), radius: 30, x: 0, y: 10)
            )
            .padding(.horizontal, 40)
            .scaleEffect(scale)
            .opacity(opacity)
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                scale = 1.0
                opacity = 1.0
            }
        }
    }
    
    func dismiss() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
            scale = 0.85
            opacity = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            showResult = false
        }
    }
}
