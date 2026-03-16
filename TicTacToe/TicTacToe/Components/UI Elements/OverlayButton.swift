//
//  OverlayButton.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct OverlayButton: View {
    let title: String
    let color: Color
    let filled: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .foregroundColor(filled ? .black : color)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(filled ? color : color.opacity(0.1))
                        .overlay(
                            filled ? nil : RoundedRectangle(cornerRadius: 16).strokeBorder(color.opacity(0.4), lineWidth: 1)
                        )
                )
        }
    }
}
