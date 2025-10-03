//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Student on 9/29/25.
//

import SwiftUI

struct ContentView: View {
    @State private var gameItems = ["Rock", "Paper", "Scissors"]
    @State private var playerChoice = 0
    @State private var computerStatus = Int.random(in: 0...2)
    @State private var playerScore = 0
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var round = 0
    @State private var winOrLose = ["Win", "Lose"]
    @State private var winOrLoseShuffled = Int.random(in: 0...1)
    
    
    var body: some View {
        VStack(spacing:30) {
            Text("Rock Paper Scissors")
                .font(.subheadline.weight(.heavy))
            

            
            Text("Robot says: \(gameItems[computerStatus])")
            Text("Your goal: \(winOrLose[winOrLoseShuffled])")
            Text("Round \(round)/10")
            
            ForEach(0..<3) { number in
                Button {
                    scoreUpdate(number)
                    answer(number)
                } label: {
                    Text(gameItems[number])
                }
            
            }
            Text("Score:  \(playerScore)")
        }
    }
    func answer(_ number: Int) {
        if round < 10 {
            round += 1
        } else {
            
        }
        
        computerStatus = Int.random(in: 0...2)
        winOrLoseShuffled = Int.random(in: 0...1)
        
    }
    func didPlayerWin(playerChoice: Int, computerStatus: Int) -> Bool {
        return (playerChoice == 0 && computerStatus == 2) ||
        (playerChoice == 1 && computerStatus == 2) ||
        (playerChoice == 1 && computerStatus == 0)
    }
    func scoreUpdate(_ number: Int) {
        if didPlayerWin(playerChoice: number, computerStatus: computerStatus) {
            playerScore += 1
        }
    }
}
#Preview {
    ContentView()
}
