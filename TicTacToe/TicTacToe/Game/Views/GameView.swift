//
//  GameView.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct GameView: View {
    @ObservedObject var game: GameModel
    @Binding var showingMenu: Bool
    @State private var showResult = false
    @State private var contentOpacity: Double = 0
    
    var body: some View {
        VStack(spacing: 16) {
            // Header
            GameHeader(game: game, showingMenu: $showingMenu)
                .padding(.top, 20)
                .padding(.horizontal, 24)
            
            // Status bar
            StatusBar(game: game)
                .padding(.horizontal, 24)
            
            // Board — no scale animation to avoid layout jerk
            BoardView(game: game)
                .padding(.horizontal, 20)
            
            // Score
            ScoreView(game: game)
                .padding(.horizontal, 24)
            
            Spacer(minLength: 0)
            
            // Action Buttons
            ActionButtons(game: game, showResult: $showResult)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
        .opacity(contentOpacity)
        .onAppear {
            withAnimation(.easeOut(duration: 0.35).delay(0.1)) {
                contentOpacity = 1
            }
        }
        .onChange(of: game.gameState.isTerminal) { _, isTerminal in
            if isTerminal {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7).delay(0.4)) {
                    showResult = true
                }
            } else {
                showResult = false
            }
        }
        .overlay {
            if showResult {
                ResultOverlay(game: game, showResult: $showResult)
            }
        }
    }
}
