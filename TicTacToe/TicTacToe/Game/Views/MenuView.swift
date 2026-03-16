//
//  MenuView.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct MenuView: View {
    @ObservedObject var game: GameModel
    @Binding var showingMenu: Bool
    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0
    @State private var buttonsOffset: CGFloat = 60
    @State private var buttonsOpacity: Double = 0
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            // Logo & Title
            VStack(spacing: 20) {
                ZStack {
                    // Glow
                    RoundedRectangle(cornerRadius: 28)
                        .fill(
                            LinearGradient(
                                colors: [Color(hex: "#FF6B6B").opacity(0.3), Color(hex: "#4ECDC4").opacity(0.3)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 110, height: 110)
                        .blur(radius: 20)
                    
                    RoundedRectangle(cornerRadius: 28)
                        .fill(
                            LinearGradient(
                                colors: [Color(hex: "#1E2235"), Color(hex: "#252A3D")],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 100, height: 100)
                        .overlay(
                            RoundedRectangle(cornerRadius: 28)
                                .strokeBorder(
                                    LinearGradient(
                                        colors: [Color.white.opacity(0.15), Color.white.opacity(0.05)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 1
                                )
                        )
                    
                    MiniGridIcon()
                        .frame(width: 60, height: 60)
                }
                .scaleEffect(logoScale)
                .opacity(logoOpacity)
                
                VStack(spacing: 8) {
                    Text("TIC TAC TOE")
                        .font(.system(size: 32, weight: .black, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.white, Color.white.opacity(0.8)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .tracking(4)
                    
                    Text("Strategic minds, classic game")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(Color.white.opacity(0.4))
                        .tracking(1)
                }
                .offset(y: buttonsOffset)
                .opacity(buttonsOpacity)
            }
            
            Spacer().frame(height: 60)
            
            // Score Summary (if scores exist)
            if game.scores[.x, default: 0] > 0 || game.scores[.o, default: 0] > 0 {
                ScoreBadgeRow(scores: game.scores)
                    .offset(y: buttonsOffset)
                    .opacity(buttonsOpacity)
                    .padding(.bottom, 30)
            }
            
            // Mode Selection
            VStack(spacing: 16) {
                ModeButton(
                    title: "Two Players",
                    subtitle: "Play with a friend",
                    icon: "person.2.fill",
                    color: Color(hex: "#4ECDC4"),
                    action: {
                        game.gameMode = .twoPlayer
                        game.resetAll()
                        showingMenu = false
                    }
                )
                
                ModeButton(
                    title: "vs AI",
                    subtitle: "Challenge the computer",
                    icon: "cpu.fill",
                    color: Color(hex: "#FF6B6B"),
                    action: {
                        game.gameMode = .vsAI
                        game.resetAll()
                        showingMenu = false
                    }
                )
            }
            .offset(y: buttonsOffset)
            .opacity(buttonsOpacity)
            .padding(.horizontal, 28)
            
            Spacer()
        }
        .onAppear {
            withAnimation(.spring(response: 0.7, dampingFraction: 0.7).delay(0.1)) {
                logoScale = 1.0
                logoOpacity = 1
            }
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.3)) {
                buttonsOffset = 0
                buttonsOpacity = 1
            }
        }
    }
}
