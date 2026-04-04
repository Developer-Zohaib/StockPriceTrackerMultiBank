//
//  StockSymbolTests.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Testing
import Foundation
@testable import StockPriceTrackerMultiBank

// MARK: - Stock Symbol Tests -

struct StockSymbolTests {

    // MARK: - Price Change Calculation -

    @Test func priceChangeReturnsCorrectPositiveDifference() {
        let stock = StockSymbol.stub(price: 155.0, previousPrice: 150.0)
        #expect(stock.priceChange == 5.0)
    }

    @Test func priceChangeReturnsCorrectNegativeDifference() {
        let stock = StockSymbol.stub(price: 140.0, previousPrice: 150.0)
        #expect(stock.priceChange == -10.0)
    }

    @Test func priceChangeReturnsZeroWhenUnchanged() {
        let stock = StockSymbol.stub(price: 100.0, previousPrice: 100.0)
        #expect(stock.priceChange == 0.0)
    }

    // MARK: - Price Change Percentage -

    @Test func priceChangePercentageCalculatesCorrectly() {
        let stock = StockSymbol.stub(price: 110.0, previousPrice: 100.0)
        #expect(stock.priceChangePercentage == 10.0)
    }

    @Test func priceChangePercentageReturnsZeroForZeroPreviousPrice() {
        let stock = StockSymbol.stub(price: 50.0, previousPrice: 0.0)
        #expect(stock.priceChangePercentage == 0.0)
    }

    @Test func negativePercentageCalculatesCorrectly() {
        let stock = StockSymbol.stub(price: 90.0, previousPrice: 100.0)
        #expect(stock.priceChangePercentage == -10.0)
    }

    // MARK: - Direction Indicator -

    @Test func isPositiveChangeReturnsTrueForPriceIncrease() {
        let stock = StockSymbol.stub(price: 160.0, previousPrice: 150.0)
        #expect(stock.isPositiveChange == true)
    }

    @Test func isPositiveChangeReturnsFalseForPriceDecrease() {
        let stock = StockSymbol.stub(price: 140.0, previousPrice: 150.0)
        #expect(stock.isPositiveChange == false)
    }

    @Test func isPositiveChangeReturnsTrueForNoChange() {
        let stock = StockSymbol.stub(price: 150.0, previousPrice: 150.0)
        #expect(stock.isPositiveChange == true)
    }

    // MARK: - Equatable -

    @Test func equalStocksAreEqual() {
        let date = Date()
        let stock1 = StockSymbol.stub(price: 100.0, previousPrice: 95.0, timestamp: date)
        let stock2 = StockSymbol.stub(price: 100.0, previousPrice: 95.0, timestamp: date)
        #expect(stock1 == stock2)
    }

    @Test func differentPricesAreNotEqual() {
        let date = Date()
        let stock1 = StockSymbol.stub(price: 100.0, timestamp: date)
        let stock2 = StockSymbol.stub(price: 200.0, timestamp: date)
        #expect(stock1 != stock2)
    }

    // MARK: - Hashable -

    @Test func hashableConformanceWorks() {
        let date = Date()
        let stock1 = StockSymbol.stub(price: 100.0, previousPrice: 95.0, timestamp: date)
        let stock2 = StockSymbol.stub(price: 100.0, previousPrice: 95.0, timestamp: date)
        #expect(stock1.hashValue == stock2.hashValue)

        var set = Set<StockSymbol>()
        set.insert(stock1)
        #expect(set.contains(stock2))
    }

    @Test func differentStocksHaveDifferentHashes() {
        let date = Date()
        let stock1 = StockSymbol.stub(id: "AAPL", price: 100.0, timestamp: date)
        let stock2 = StockSymbol.stub(id: "GOOG", price: 200.0, timestamp: date)

        var set = Set<StockSymbol>()
        set.insert(stock1)
        set.insert(stock2)
        #expect(set.count == 2)
    }
}
