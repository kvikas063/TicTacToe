//
//  HomeView.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var game = GameModel()
    @State private var showingMenu = true
    @State private var animateBoard = false
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [Color(hex: "#0F0F1A"), Color(hex: "#1A1A2E"), Color(hex: "#16213E")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Ambient particles
            AmbientBackground()
                        
            if showingMenu {
                MenuView(game: game, showingMenu: $showingMenu)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .scale(scale: 0.95)),
                        removal: .opacity.combined(with: .scale(scale: 1.05))
                    ))
            } else {
                GameView(game: game, showingMenu: $showingMenu)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .scale(scale: 0.95)),
                        removal: .opacity
                    ))
            }
        }
        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: showingMenu)
    }
}
