//
//  CellView.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct CellView: View {
    let player: Player?
    let isWinning: Bool
    let action: () -> Void
    
    @State private var appeared = false
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            guard player == nil else { return }
            action()
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { isPressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isPressed = false
                action()
            }
        }) {
            ZStack {
                // Cell background
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        isWinning
                        ? LinearGradient(
                            colors: player == .x
                            ? [Color(hex: "#FF6B6B").opacity(0.25), Color(hex: "#FF8E8E").opacity(0.15)]
                            : [Color(hex: "#4ECDC4").opacity(0.25), Color(hex: "#6EE7DF").opacity(0.15)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        : LinearGradient(
                            colors: [Color(hex: "#252A3D"), Color(hex: "#20253A")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(
                                isWinning
                                    ? (player == .x ? Color(hex: "#FF6B6B").opacity(0.5) : Color(hex: "#4ECDC4").opacity(0.5))
                                    : Color.white.opacity(0.06),
                                lineWidth: isWinning ? 2 : 1
                            )
                    )
                
                // Symbol
                if let p = player {
                    PlayerSymbol(player: p, isWinning: isWinning)
                        .scaleEffect(appeared ? 1 : 0.3)
                        .opacity(appeared ? 1 : 0)
                }
            }
        }
        .scaleEffect(isPressed ? 0.94 : 1.0)
        .aspectRatio(1, contentMode: .fit)
        .onChange(of: player) { oldValue, newPlayer in
            if newPlayer != nil {
                appeared = false
                withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                    appeared = true
                }
            }
        }
        .onAppear {
            if player != nil { appeared = true }
        }
    }
}
