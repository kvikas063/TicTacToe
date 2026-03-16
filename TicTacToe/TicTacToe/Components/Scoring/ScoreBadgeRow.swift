//
//  ScoreBadgeRow.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI

struct ScoreBadgeRow: View {
    let scores: [Player: Int]
    
    var body: some View {
        HStack(spacing: 20) {
            ScoreBadge(
                player: .x,
                score: scores[.x, default: 0]
            )
            
            Text("•")
                .foregroundColor(Color.white.opacity(0.3))
                .font(.system(size: 20))
            
            ScoreBadge(
                player: .o,
                score: scores[.o, default: 0]
            )
        }
    }
}
