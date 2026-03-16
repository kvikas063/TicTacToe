//
//  MiniGridIcon.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct MiniGridIcon: View {
    var body: some View {
        ZStack {
            // Grid lines
            VStack(spacing: 0) {
                HStack(spacing: 0) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(hex: "#FF6B6B"))
                        .frame(width: 14, height: 14)
                    Spacer().frame(width: 4)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.white.opacity(0.1))
                        .frame(width: 14, height: 14)
                    Spacer().frame(width: 4)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(hex: "#4ECDC4"))
                        .frame(width: 14, height: 14)
                }
                Spacer().frame(height: 4)
                HStack(spacing: 0) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.white.opacity(0.1))
                        .frame(width: 14, height: 14)
                    Spacer().frame(width: 4)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(hex: "#4ECDC4"))
                        .frame(width: 14, height: 14)
                    Spacer().frame(width: 4)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.white.opacity(0.1))
                        .frame(width: 14, height: 14)
                }
                Spacer().frame(height: 4)
                HStack(spacing: 0) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(hex: "#FF6B6B"))
                        .frame(width: 14, height: 14)
                    Spacer().frame(width: 4)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.white.opacity(0.1))
                        .frame(width: 14, height: 14)
                    Spacer().frame(width: 4)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(hex: "#FF6B6B"))
                        .frame(width: 14, height: 14)
                }
            }
        }
    }
}
