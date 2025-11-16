//
//  ContentView.swift
//  BlackJack
//
//  Created by Angelos Staboulis on 16/11/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = BlackjackViewModel()

     var body: some View {
         VStack(spacing: 20) {

             Text("Blackjack")
                 .font(.largeTitle)
                 .bold()

             VStack {
                 Text("Dealer (\(vm.gameOver ? "\(vm.dealerScore)" : "?"))")
                     .font(.headline)

                 HStack {
                     ForEach(vm.dealerCards.indices, id: \.self) { i in
                         Text(i == 0 || vm.gameOver ? vm.dealerCards[i].display : "🂠")
                             .font(.largeTitle)
                             .padding(6)
                     }
                 }
             }

             Divider()

             VStack {
                 Text("You (\(vm.playerScore))")
                     .font(.headline)

                 HStack {
                     ForEach(vm.playerCards) { card in
                         Text(card.display)
                             .font(.largeTitle)
                             .padding(6)
                     }
                 }
             }

             if vm.gameOver {
                 Text(vm.resultMessage)
                     .font(.title2)
                     .padding()
             }

             HStack {
                 Button("Hit") {
                     vm.hit()
                 }
                 .disabled(vm.gameOver)
                 .padding()
                 .background(Color.blue.opacity(0.8))
                 .foregroundColor(.white)
                 .cornerRadius(10)

                 Button("Stand") {
                     vm.stand()
                 }
                 .disabled(vm.gameOver)
                 .padding()
                 .background(Color.orange.opacity(0.8))
                 .foregroundColor(.white)
                 .cornerRadius(10)
             }

             Button("New Game") {
                 vm.newGame()
             }
             .padding()
             .background(Color.green.opacity(0.8))
             .foregroundColor(.white)
             .cornerRadius(10)

             Spacer()
         }
         .padding()
     }
}

#Preview {
    ContentView()
}
