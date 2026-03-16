//
//  ActionButtons.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct ActionButtons: View {
    @ObservedObject var game: GameModel
    @Binding var showResult: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            ActionButton(
                title: "New Round",
                icon: "arrow.counterclockwise",
                color: Color(hex: "#4ECDC4"),
                action: {
                    withAnimation { showResult = false }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                        game.resetGame()
                    }
                }
            )
            
            ActionButton(
                title: "Reset All",
                icon: "trash",
                color: Color(hex: "#FF6B6B"),
                action: {
                    withAnimation { showResult = false }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                        game.resetAll()
                    }
                }
            )
        }
    }
}
