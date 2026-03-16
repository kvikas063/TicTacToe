//
//  PlayerScoreCard.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct PlayerScoreCard: View {
    let player: Player
    let score: Int
    let isActive: Bool
    
    var label: String {
        player == .x ? "Player X" : "Player O"
    }
    
    var body: some View {
        VStack(spacing: 6) {
            Text(label)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundColor(Color.white.opacity(isActive ? 0.5 : 0.25))
                .tracking(1)
            
            Text("\(score)")
                .font(.system(size: 34, weight: .black, design: .rounded))
                .foregroundColor(isActive ? player.color : Color.white.opacity(0.3))
                .shadow(color: isActive ? player.color.opacity(0.5) : .clear, radius: 8)
                .animation(.spring(response: 0.3), value: score)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(isActive ? player.color.opacity(0.08) : Color.clear)
                .animation(.easeInOut(duration: 0.3), value: isActive)
        )
    }
}
