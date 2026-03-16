//
//  ScoreBadge.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct ScoreBadge: View {
    let player: Player
    let score: Int
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: player.symbol)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(player.color)
            
            Text("\(score)")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(.white)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .fill(player.color.opacity(0.12))
                .overlay(Capsule().strokeBorder(player.color.opacity(0.25), lineWidth: 1))
        )
    }
}
