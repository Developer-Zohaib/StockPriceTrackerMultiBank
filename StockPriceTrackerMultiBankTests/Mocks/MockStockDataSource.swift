//
//  MockStockDataSource.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 05/04/2026.
//

import Foundation
@testable import StockPriceTrackerMultiBank

// MARK: - Mock Stock Data Source -

final class MockStockDataSource: StockDataSourceProtocol {

    // MARK: - Properties -

    private let symbols: [StockSymbolInfo]

    // MARK: - Initialization -

    init(symbols: [StockSymbolInfo] = StockSymbolInfo.testDefaults) {
        self.symbols = symbols
    }

    // MARK: - StockDataSourceProtocol -

    func fetchSymbols() throws -> [StockSymbolInfo] {
        symbols
    }
}

// MARK: - Test Defaults -

extension StockSymbolInfo {

    static let testDefaults: [StockSymbolInfo] = [
        StockSymbolInfo(ticker: "AAPL", name: "Apple Inc.", description: "A technology company.", basePrice: 178.50),
        StockSymbolInfo(ticker: "GOOG", name: "Alphabet Inc.", description: "A search company.", basePrice: 141.80),
        StockSymbolInfo(ticker: "TSLA", name: "Tesla Inc.", description: "An EV company.", basePrice: 245.30),
        StockSymbolInfo(ticker: "AMZN", name: "Amazon.com Inc.", description: "An e-commerce company.", basePrice: 178.25),
        StockSymbolInfo(ticker: "MSFT", name: "Microsoft Corp.", description: "A software company.", basePrice: 378.90),
        StockSymbolInfo(ticker: "NVDA", name: "NVIDIA Corp.", description: "A GPU company.", basePrice: 875.40),
        StockSymbolInfo(ticker: "META", name: "Meta Platforms Inc.", description: "A social media company.", basePrice: 505.75),
        StockSymbolInfo(ticker: "NFLX", name: "Netflix Inc.", description: "A streaming company.", basePrice: 628.50),
        StockSymbolInfo(ticker: "JPM", name: "JPMorgan Chase & Co.", description: "A banking company.", basePrice: 198.40),
        StockSymbolInfo(ticker: "V", name: "Visa Inc.", description: "A payments company.", basePrice: 279.60),
        StockSymbolInfo(ticker: "WMT", name: "Walmart Inc.", description: "A retail company.", basePrice: 165.20),
        StockSymbolInfo(ticker: "DIS", name: "Walt Disney Co.", description: "An entertainment company.", basePrice: 112.80),
        StockSymbolInfo(ticker: "PYPL", name: "PayPal Holdings Inc.", description: "A payments company.", basePrice: 68.45),
        StockSymbolInfo(ticker: "INTC", name: "Intel Corp.", description: "A semiconductor company.", basePrice: 31.20),
        StockSymbolInfo(ticker: "AMD", name: "Advanced Micro Devices", description: "A semiconductor company.", basePrice: 165.80),
        StockSymbolInfo(ticker: "CRM", name: "Salesforce Inc.", description: "A CRM company.", basePrice: 272.35),
        StockSymbolInfo(ticker: "UBER", name: "Uber Technologies Inc.", description: "A ride-hailing company.", basePrice: 78.90),
        StockSymbolInfo(ticker: "BA", name: "Boeing Co.", description: "An aerospace company.", basePrice: 195.50),
        StockSymbolInfo(ticker: "SPOT", name: "Spotify Technology", description: "A music streaming company.", basePrice: 312.40),
        StockSymbolInfo(ticker: "SQ", name: "Block Inc.", description: "A fintech company.", basePrice: 72.15),
        StockSymbolInfo(ticker: "SNAP", name: "Snap Inc.", description: "A social media company.", basePrice: 14.80),
        StockSymbolInfo(ticker: "COIN", name: "Coinbase Global Inc.", description: "A crypto exchange.", basePrice: 225.60),
        StockSymbolInfo(ticker: "RIVN", name: "Rivian Automotive Inc.", description: "An EV company.", basePrice: 18.45),
        StockSymbolInfo(ticker: "PLTR", name: "Palantir Technologies", description: "A data analytics company.", basePrice: 24.70),
        StockSymbolInfo(ticker: "ABNB", name: "Airbnb Inc.", description: "A lodging marketplace.", basePrice: 155.30),
    ]
}
