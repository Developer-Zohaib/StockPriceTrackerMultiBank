//
//  StockPriceUpdate.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation

// MARK: - Stock Price Update -

struct StockPriceUpdate: Codable, Equatable, Sendable {
    let symbol: String
    let price: Double
    let timestamp: Date
}
