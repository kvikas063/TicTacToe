//
//  StatusBar.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct StatusBar: View {
    @ObservedObject var game: GameModel
    
    var statusText: String {
        if game.isAIThinking { return "AI is thinking..." }
        switch game.gameState {
        case .playing:
            return "\(game.currentPlayer.rawValue)'s turn"
        case .won(let player):
            return "\(player.rawValue) wins! 🎉"
        case .draw:
            return "It's a draw!"
        }
    }
    
    var statusColor: Color {
        switch game.gameState {
        case .playing:
            return game.isAIThinking ? Color.white.opacity(0.4) : game.currentPlayer.color
        case .won(let player):
            return player.color
        case .draw:
            return Color(hex: "#A8E6CF")
        }
    }
    
    var body: some View {
        HStack(spacing: 12) {
            if game.isAIThinking {
                ThinkingDots()
            } else {
                if case .playing = game.gameState {
                    Circle()
                        .fill(game.currentPlayer.color)
                        .frame(width: 8, height: 8)
                        .shadow(color: game.currentPlayer.color.opacity(0.8), radius: 4)
                }
            }
            
            Text(statusText)
                .font(.system(size: 17, weight: .semibold, design: .rounded))
                .foregroundColor(statusColor)
                .animation(.easeInOut(duration: 0.3), value: statusText)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .padding(.horizontal, 20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(hex: "#1E2235").opacity(0.7))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(statusColor.opacity(0.2), lineWidth: 1)
                )
        )
    }
}
