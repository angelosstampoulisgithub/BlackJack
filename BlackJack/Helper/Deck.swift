//
//  Deck.swift
//  BlackJack
//
//  Created by Angelos Staboulis on 16/11/25.
//

import Foundation
class Deck {
    private var cards: [Card] = []

    init() {
        reset()
    }

    func reset() {
        cards = []
        let suits = ["♠️", "♥️", "♦️", "♣️"]
        let ranks = [
            ("A", 11),
            ("2", 2), ("3", 3), ("4", 4), ("5", 5), ("6", 6), ("7", 7),
            ("8", 8), ("9", 9), ("10", 10),
            ("J", 10), ("Q", 10), ("K", 10)
        ]

        for suit in suits {
            for (rank, value) in ranks {
                cards.append(Card(rank: rank, suit: suit, value: value))
            }
        }
        cards.shuffle()
    }

    func draw() -> Card {
        if cards.isEmpty { reset() }
        return cards.removeLast()
    }
}
