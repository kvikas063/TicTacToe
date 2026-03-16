//
//  PlayerSymbol.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct PlayerSymbol: View {
    let player: Player
    let isWinning: Bool
    
    var body: some View {
        ZStack {
            if isWinning {
                Circle()
                    .fill(player.color.opacity(0.15))
                    .frame(width: 50, height: 50)
                    .blur(radius: 10)
            }
            
            Image(systemName: player.symbol)
                .font(.system(size: 32, weight: .bold))
                .foregroundStyle(
                    LinearGradient(
                        colors: isWinning
                            ? [player.color, player.color.opacity(0.8)]
                            : [player.color.opacity(0.9), player.color.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: player.color.opacity(isWinning ? 0.8 : 0.3), radius: isWinning ? 10 : 4)
        }
    }
}
