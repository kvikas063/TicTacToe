//
//  GameModel.swift
//  TicTacToe
//
//  Created by Vikas Kumar on 13/03/26.
//

import SwiftUI
import Combine

enum Player: String, CaseIterable {
    case x = "X"
    case o = "O"
    
    var color: Color {
        switch self {
        case .x: return Color(hex: "#FF6B6B")
        case .o: return Color(hex: "#4ECDC4")
        }
    }
    
    var symbol: String {
        switch self {
        case .x: return "xmark"
        case .o: return "circle"
        }
    }
    
    var opponent: Player {
        return self == .x ? .o : .x
    }
}

enum GameMode {
    case twoPlayer
    case vsAI
}

class GameModel: ObservableObject {
    @Published var board: [Player?] = Array(repeating: nil, count: 9)
    @Published var currentPlayer: Player = .x
    @Published var gameState: GameState = .playing
    @Published var winningCells: [Int] = []
    @Published var scores: [Player: Int] = [.x: 0, .o: 0]
    @Published var gameMode: GameMode = .twoPlayer
    @Published var isAIThinking: Bool = false
    
    private let winPatterns: [[Int]] = [
        [0,1,2], [3,4,5], [6,7,8], // rows
        [0,3,6], [1,4,7], [2,5,8], // cols
        [0,4,8], [2,4,6]           // diagonals
    ]
    
    func makeMove(at index: Int) {
        guard board[index] == nil,
              case .playing = gameState,
              !isAIThinking else { return }
        
        board[index] = currentPlayer
        
        if let winner = checkWinner() {
            gameState = .won(winner)
            scores[winner, default: 0] += 1
        } else if board.allSatisfy({ $0 != nil }) {
            gameState = .draw
        } else {
            currentPlayer = currentPlayer.opponent
            
            if gameMode == .vsAI && currentPlayer == .o {
                triggerAIMove()
            }
        }
    }
    
    private func triggerAIMove() {
        isAIThinking = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { [weak self] in
            self?.aiMove()
            self?.isAIThinking = false
        }
    }
    
    private func aiMove() {
        guard case .playing = gameState else { return }
        
        // Try to win
        if let move = findBestMove(for: .o) {
            makeAIMove(at: move)
            return
        }
        
        // Block player
        if let move = findBestMove(for: .x) {
            makeAIMove(at: move)
            return
        }
        
        // Take center
        if board[4] == nil {
            makeAIMove(at: 4)
            return
        }
        
        // Take corners
        let corners = [0, 2, 6, 8].filter { board[$0] == nil }
        if let corner = corners.randomElement() {
            makeAIMove(at: corner)
            return
        }
        
        // Take any available
        if let random = board.indices.filter({ board[$0] == nil }).randomElement() {
            makeAIMove(at: random)
        }
    }
    
    private func makeAIMove(at index: Int) {
        board[index] = currentPlayer
        
        if let winner = checkWinner() {
            gameState = .won(winner)
            scores[winner, default: 0] += 1
        } else if board.allSatisfy({ $0 != nil }) {
            gameState = .draw
        } else {
            currentPlayer = currentPlayer.opponent
        }
    }
    
    private func findBestMove(for player: Player) -> Int? {
        for pattern in winPatterns {
            let cells = pattern.map { board[$0] }
            let playerCells = cells.filter { $0 == player }.count
            let emptyCells = cells.filter { $0 == nil }.count
            
            if playerCells == 2 && emptyCells == 1 {
                return pattern.first { board[$0] == nil }
            }
        }
        return nil
    }
    
    private func checkWinner() -> Player? {
        for pattern in winPatterns {
            let cells = pattern.map { board[$0] }
            if cells.allSatisfy({ $0 == .x }) {
                winningCells = pattern
                return .x
            } else if cells.allSatisfy({ $0 == .o }) {
                winningCells = pattern
                return .o
            }
        }
        return nil
    }
    
    func resetGame() {
        board = Array(repeating: nil, count: 9)
        currentPlayer = .x
        gameState = .playing
        winningCells = []
        isAIThinking = false
    }
    
    func resetAll() {
        resetGame()
        scores = [.x: 0, .o: 0]
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
