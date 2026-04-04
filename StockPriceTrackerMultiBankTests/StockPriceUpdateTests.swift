//
//  StockPriceUpdateTests.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Testing
import Foundation
@testable import StockPriceTrackerMultiBank

// MARK: - Stock Price Update Tests -

struct StockPriceUpdateTests {

    // MARK: - JSON Encoding -

    @Test func encodesToJSON() throws {
        let update = StockPriceUpdate(
            symbol: "AAPL",
            price: 150.50,
            timestamp: Date(timeIntervalSince1970: 1000000)
        )

        let data = try JSONEncoder().encode(update)
        let jsonString = String(data: data, encoding: .utf8)

        #expect(jsonString != nil)
        #expect(jsonString!.contains("AAPL"))
        #expect(jsonString!.contains("150.5"))
    }

    // MARK: - JSON Decoding -

    @Test func decodesFromJSON() throws {
        let update = StockPriceUpdate(
            symbol: "GOOG",
            price: 280.75,
            timestamp: Date(timeIntervalSince1970: 1000000)
        )

        let data = try JSONEncoder().encode(update)
        let decoded = try JSONDecoder().decode(StockPriceUpdate.self, from: data)

        #expect(decoded.symbol == "GOOG")
        #expect(decoded.price == 280.75)
        #expect(decoded == update)
    }

    // MARK: - Equatable -

    @Test func equalUpdatesAreEqual() {
        let date = Date(timeIntervalSince1970: 1000000)
        let update1 = StockPriceUpdate(symbol: "AAPL", price: 150.0, timestamp: date)
        let update2 = StockPriceUpdate(symbol: "AAPL", price: 150.0, timestamp: date)
        #expect(update1 == update2)
    }

    @Test func differentUpdatesAreNotEqual() {
        let date = Date(timeIntervalSince1970: 1000000)
        let update1 = StockPriceUpdate(symbol: "AAPL", price: 150.0, timestamp: date)
        let update2 = StockPriceUpdate(symbol: "GOOG", price: 150.0, timestamp: date)
        #expect(update1 != update2)
    }
}
