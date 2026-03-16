//
//  ScoreView.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct ScoreView: View {
    @ObservedObject var game: GameModel
    
    var body: some View {
        HStack(spacing: 0) {
            PlayerScoreCard(player: .x, score: game.scores[.x, default: 0], isActive: game.currentPlayer == .x && game.gameState.isPlaying)
            
            VStack(spacing: 4) {
                Text("VS")
                    .font(.system(size: 12, weight: .black, design: .rounded))
                    .foregroundColor(Color.white.opacity(0.2))
                    .tracking(2)
            }
            .frame(width: 50)
            
            PlayerScoreCard(player: .o, score: game.scores[.o, default: 0], isActive: game.currentPlayer == .o && game.gameState.isPlaying)
        }
        .padding(.horizontal, 4)
        .padding(.vertical, 4)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(hex: "#1E2235").opacity(0.5))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(Color.white.opacity(0.05), lineWidth: 1)
                )
        )
    }
}
