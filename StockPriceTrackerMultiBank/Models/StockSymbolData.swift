//
//  StockSymbolData.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation

// MARK: - Stock Symbol Data -

struct StockSymbolInfo: Codable, Sendable {
    let ticker: String
    let name: String
    let description: String
    let basePrice: Double
}
