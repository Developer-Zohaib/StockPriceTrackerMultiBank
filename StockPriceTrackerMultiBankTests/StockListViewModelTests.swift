//
//  StockListViewModelTests.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Testing
import Combine
@testable import StockPriceTrackerMultiBank

// MARK: - Stock List ViewModel Tests -

@MainActor
struct StockListViewModelTests {

    // MARK: - Initialization -

    @Test func initialStateIsDisconnected() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)
        #expect(viewModel.connectionState == .disconnected)
    }

    @Test func initialStocksListIsEmpty() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)
        #expect(viewModel.stocks.isEmpty)
    }

    @Test func initialSortOptionIsPrice() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)
        #expect(viewModel.sortOption == .price)
    }

    // MARK: - Toggle Feed -

    @Test func toggleFeedStartsWhenDisconnected() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)

        viewModel.toggleFeed()
        #expect(mockRepo.startFeedCallCount == 1)
        #expect(mockRepo.stopFeedCallCount == 0)
    }

    @Test func toggleFeedStopsWhenConnected() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)

        mockRepo.sendConnectionState(.connected)

        #expect(viewModel.connectionState == .connected)
        viewModel.toggleFeed()
        #expect(mockRepo.stopFeedCallCount == 1)
    }

    @Test func toggleFeedStopsWhenConnecting() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)

        mockRepo.sendConnectionState(.connecting)

        #expect(viewModel.connectionState == .connecting)
        viewModel.toggleFeed()
        #expect(mockRepo.stopFeedCallCount == 1)
        #expect(mockRepo.startFeedCallCount == 0)
    }

    // MARK: - Stock Updates -

    @Test func stocksUpdateWhenRepositoryPublishes() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)

        let stocks: [StockSymbol] = [
            .stub(id: "AAPL", price: 150.0),
            .stub(id: "GOOG", price: 280.0),
        ]
        mockRepo.sendStocks(stocks)

        #expect(viewModel.stocks.count == 2)
    }

    @Test func stocksAreSortedBySelectedOption() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)

        let stocks: [StockSymbol] = [
            .stub(id: "AAPL", price: 150.0, previousPrice: 140.0),
            .stub(id: "GOOG", price: 280.0, previousPrice: 285.0),
        ]
        mockRepo.sendStocks(stocks)

        // Default sort is by price descending
        #expect(viewModel.stocks.first?.id == "GOOG")

        // Switch to price change
        viewModel.sortOption = .priceChange
        // AAPL has +10 change (abs), GOOG has -5 change (abs)
        #expect(viewModel.stocks.first?.id == "AAPL")
    }

    // MARK: - Connection State -

    @Test func connectionStateUpdatesFromRepository() {
        let mockRepo = MockStockRepository()
        let viewModel = StockListViewModel(repository: mockRepo)

        mockRepo.sendConnectionState(.connected)
        #expect(viewModel.connectionState == .connected)

        mockRepo.sendConnectionState(.disconnected)
        #expect(viewModel.connectionState == .disconnected)
    }
}
