//
//  StockSymbol.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation

// MARK: - Stock Symbol -

struct StockSymbol: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let description: String
    let price: Double
    let previousPrice: Double
    let timestamp: Date

    // MARK: - Computed Properties -

    var priceChange: Double {
        price - previousPrice
    }

    var priceChangePercentage: Double {
        guard previousPrice > 0 else { return 0 }
        return (priceChange / previousPrice) * 100
    }

    var isPositiveChange: Bool {
        priceChange >= 0
    }
}
