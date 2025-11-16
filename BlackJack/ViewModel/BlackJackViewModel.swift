//
//  BlackJackViewModel.swift
//  BlackJack
//
//  Created by Angelos Staboulis on 16/11/25.
//

import Foundation
class BlackjackViewModel: ObservableObject {
    @Published var deck = Deck()
    @Published var playerCards: [Card] = []
    @Published var dealerCards: [Card] = []
    @Published var gameOver = false
    @Published var resultMessage = ""

    var playerScore: Int { handValue(playerCards) }
    var dealerScore: Int { handValue(dealerCards) }

    init() {
        newGame()
    }

    func newGame() {
        deck.reset()
        playerCards = [deck.draw(), deck.draw()]
        dealerCards = [deck.draw(), deck.draw()]
        gameOver = false
        resultMessage = ""
    }

    func hit() {
        guard !gameOver else { return }
        playerCards.append(deck.draw())

        if playerScore > 21 {
            finishGame()
        }
    }

    func stand() {
        guard !gameOver else { return }
        dealerTurn()
        finishGame()
    }

    private func dealerTurn() {
        while dealerScore < 17 {
            dealerCards.append(deck.draw())
        }
    }

    private func finishGame() {
        gameOver = true

        if playerScore > 21 {
            resultMessage = "You bust! Dealer wins."
        } else if dealerScore > 21 {
            resultMessage = "Dealer busts! You win!"
        } else if playerScore > dealerScore {
            resultMessage = "You win!"
        } else if dealerScore > playerScore {
            resultMessage = "Dealer wins."
        } else {
            resultMessage = "It's a tie!"
        }
    }

    private func handValue(_ cards: [Card]) -> Int {
        var total = cards.map { $0.value }.reduce(0, +)
        let aces = cards.filter { $0.rank == "A" }.count

        // Convert Aces from 11 to 1 as needed
        var adjustedTotal = total
        var aceCount = aces
        while adjustedTotal > 21 && aceCount > 0 {
            adjustedTotal -= 10
            aceCount -= 1
        }

        return adjustedTotal
    }
}
