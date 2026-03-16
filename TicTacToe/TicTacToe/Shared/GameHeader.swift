//
//  GameHeader.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct GameHeader: View {
    @ObservedObject var game: GameModel
    @Binding var showingMenu: Bool
    
    var body: some View {
        HStack {
            Button(action: {
                withAnimation { showingMenu = true }
            }) {
                HStack(spacing: 8) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 14, weight: .bold))
                    Text("Menu")
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                }
                .foregroundColor(Color.white.opacity(0.6))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    Capsule()
                        .fill(Color.white.opacity(0.07))
                )
            }
            
            Spacer()
            
            VStack(spacing: 2) {
                Text(game.gameMode == .vsAI ? "vs AI" : "2 Players")
                    .font(.system(size: 25, weight: .semibold, design: .rounded))
                    .foregroundColor(Color.white.opacity(0.5))
                    .tracking(1)
            }
            
            Spacer()
            
            Button(action: {
                withAnimation { game.resetGame() }
            }) {
                Image(systemName: "arrow.counterclockwise")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color.white.opacity(0.6))
                    .frame(width: 38, height: 38)
                    .background(
                        Circle()
                            .fill(Color.white.opacity(0.07))
                    )
            }
        }
    }
}
