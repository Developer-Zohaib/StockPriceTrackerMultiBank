//
//  StockDataSourceProtocol.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 05/04/2026.
//

import Foundation

// MARK: - Stock Data Source Protocol -

protocol StockDataSourceProtocol: Sendable {
    func fetchSymbols() throws -> [StockSymbolInfo]
}
