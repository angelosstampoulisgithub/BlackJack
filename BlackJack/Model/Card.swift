//
//  Card.swift
//  BlackJack
//
//  Created by Angelos Staboulis on 16/11/25.
//

import Foundation
import SwiftUI

struct Card: Identifiable {
    let id = UUID()
    let rank: String
    let suit: String
    let value: Int
    
    var display: String {
        "\(rank)\(suit)"
    }
}
