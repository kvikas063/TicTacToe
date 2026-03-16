//
//  GameState.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI
import Combine

enum GameState {
    case playing
    case won(Player)
    case draw
}

extension GameState {
    var isTerminal: Bool {
        switch self {
        case .playing: return false
        case .won, .draw: return true
        }
    }
}

extension GameState {
    var isPlaying: Bool {
        if case .playing = self { return true }
        return false
    }
}
