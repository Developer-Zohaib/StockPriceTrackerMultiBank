//
//  StockDetailViewModelTests.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Testing
import Combine
@testable import StockPriceTrackerMultiBank

// MARK: - Stock Detail ViewModel Tests -

@MainActor
struct StockDetailViewModelTests {

    // MARK: - Initialization -

    @Test func initialStockMatchesProvidedSymbol() {
        let mockRepo = MockStockRepository()
        let symbol = StockSymbol.stub(id: "AAPL", price: 150.0)
        let viewModel = StockDetailViewModel(symbol: symbol, repository: mockRepo)

        #expect(viewModel.stock.id == "AAPL")
        #expect(viewModel.stock.price == 150.0)
    }

    // MARK: - Real-Time Updates -

    @Test func stockUpdatesWhenRepositoryPublishesMatchingSymbol() {
        let mockRepo = MockStockRepository()
        let symbol = StockSymbol.stub(id: "AAPL", price: 150.0)
        let viewModel = StockDetailViewModel(symbol: symbol, repository: mockRepo)

        let updatedStocks: [StockSymbol] = [
            .stub(id: "AAPL", price: 175.0, previousPrice: 150.0),
            .stub(id: "GOOG", price: 280.0),
        ]
        mockRepo.sendStocks(updatedStocks)

        #expect(viewModel.stock.price == 175.0)
        #expect(viewModel.stock.previousPrice == 150.0)
    }

    @Test func stockDoesNotUpdateForDifferentSymbol() {
        let mockRepo = MockStockRepository()
        let symbol = StockSymbol.stub(id: "AAPL", price: 150.0)
        let viewModel = StockDetailViewModel(symbol: symbol, repository: mockRepo)

        let updatedStocks: [StockSymbol] = [
            .stub(id: "GOOG", price: 300.0),
        ]
        mockRepo.sendStocks(updatedStocks)

        #expect(viewModel.stock.id == "AAPL")
        #expect(viewModel.stock.price == 150.0)
    }

    @Test func stockRetainsPreviousPriceAfterUpdate() {
        let mockRepo = MockStockRepository()
        let symbol = StockSymbol.stub(id: "TSLA", price: 200.0, previousPrice: 190.0)
        let viewModel = StockDetailViewModel(symbol: symbol, repository: mockRepo)

        let updatedStocks: [StockSymbol] = [
            .stub(id: "TSLA", price: 210.0, previousPrice: 200.0),
        ]
        mockRepo.sendStocks(updatedStocks)

        #expect(viewModel.stock.price == 210.0)
        #expect(viewModel.stock.previousPrice == 200.0)
        #expect(viewModel.stock.priceChange == 10.0)
    }
}
