//
//  ContentView.swift
//  RockPaperScissors2.0
//
//  Created by Vitor Grangeia on 13/01/25.
//

import SwiftUI

// Melhorando o modificador de fonte
struct TextStyle: ViewModifier {
    func body(content: Content) -> some View {
        content.font(.system(size: 25))
    }
}

extension View {
    func textStyle() -> some View {
        modifier(TextStyle())
    }
}

struct ContentView: View {
    let possiblePlays = ["✊", "🖐️", "✌️"]
    @State private var appAnswer = Int.random(in: 0...2)
    @State private var shouldWin = Bool.random()
    @State private var playerScore = 0
    @State private var round = 0
    @State private var showAlert = false
    @State private var resetGame = false
    @State private var resultMessage = ""
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                Text("Round \(round) of 10")
                    .textStyle()
                    .foregroundStyle(.white)
                
                Spacer()
                
                VStack {
                    Text("The app chose:")
                        .textStyle()
                        .foregroundStyle(.white)
                    Text(possiblePlays[appAnswer])
                        .font(.system(size: 120))
                    Text("You need to \(shouldWin ? "win" : "lose")")
                        .textStyle()
                        .foregroundStyle(shouldWin ? .green : .red)
                        .padding()
                }
                
                HStack {
                    ForEach(0..<3) { number in
                        Button {
                            checkAnswer(playerChoice: number)
                        } label: {
                            Text(possiblePlays[number])
                                .font(.system(size: 100))
                        }
                    }
                }
                Spacer()
                
                Text("Your score: \(playerScore)")
                    .textStyle()
                    .foregroundStyle(.white)
                
                Spacer()
            }
        }
        .alert("Result", isPresented: $showAlert) {
            Button("Continue", action: newRound)
        } message: {
            Text(resultMessage)
        }
        .alert("End Game", isPresented: $resetGame) {
            Button("Play Again", action: resetGameState)
        } message: {
            Text("Final Score: \(playerScore)")
        }
    }
    
    // Função unificada para checar respostas
    func checkAnswer(playerChoice: Int) {
        let winningMoves = [1, 2, 0]  // Rock -> Paper, Paper -> Scissors, Scissors -> Rock
        let losingMoves = [2, 0, 1]   // Rock -> Scissors, Paper -> Rock, Scissors -> Paper
        
        let correctMove = shouldWin ? winningMoves[appAnswer] : losingMoves[appAnswer]
        
        if playerChoice == correctMove {
            playerScore += 1
            resultMessage = "Correct! 🎯"
        } else {
            resultMessage = "Wrong! ❌"
        }
        
        round += 1
        showAlert = true
    }
    
    func newRound() {
        if round == 10 {
            resetGame = true
        } else {
            appAnswer = Int.random(in: 0...2)
            shouldWin.toggle()
        }
    }
    
    func resetGameState() {
        round = 0
        playerScore = 0
        appAnswer = Int.random(in: 0...2)
        shouldWin = Bool.random()
    }
}

#Preview {
    ContentView()
}

