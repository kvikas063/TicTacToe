//
//  BoardView.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct BoardView: View {
    @ObservedObject var game: GameModel
    
    let columns = Array(
        repeating: GridItem(.flexible(), spacing: 12),
        count: 3
    )
    
    var body: some View {
        ZStack {
            // Board background with grid lines
            BoardGrid(
                cornerRadius: 28,
                gradientColors: [Color(hex: "#1E2235"), Color(hex: "#191C2D")]
            )
            
            // Cells
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(0..<9, id: \.self) { index in
                    CellView(
                        player: game.board[index],
                        isWinning: game.winningCells.contains(index),
                        action: { game.makeMove(at: index) }
                    )
                }
            }
            .padding(16)
        }
    }
}
