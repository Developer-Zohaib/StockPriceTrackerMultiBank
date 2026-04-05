//
//  StockRepositoryTests.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Testing
import Foundation
import Combine
@testable import StockPriceTrackerMultiBank

// MARK: - Stock Repository Tests -

struct StockRepositoryTests {

    // MARK: - Initialization -

    @Test func initializesWithAllStockSymbols() {
        let mockWebSocket = MockWebSocketService()
        let repository = StockRepository(webSocketService: mockWebSocket, dataSource: MockStockDataSource())
        var receivedStocks: [StockSymbol] = []

        let cancellable = repository.stocksPublisher
            .sink { receivedStocks = $0 }

        #expect(receivedStocks.count == 25)
        _ = cancellable
    }

    @Test func initialStocksHaveMatchingPriceAndPreviousPrice() {
        let mockWebSocket = MockWebSocketService()
        let repository = StockRepository(webSocketService: mockWebSocket, dataSource: MockStockDataSource())
        var receivedStocks: [StockSymbol] = []

        let cancellable = repository.stocksPublisher
            .sink { receivedStocks = $0 }

        for stock in receivedStocks {
            #expect(stock.price == stock.previousPrice, "Stock \(stock.id) should have price equal to previousPrice on init")
            #expect(stock.priceChange == 0, "Stock \(stock.id) should have zero price change on init")
        }
        _ = cancellable
    }

    // MARK: - Feed Control -

    @Test func startFeedConnectsWebSocket() {
        let mockWebSocket = MockWebSocketService()
        let repository = StockRepository(webSocketService: mockWebSocket, dataSource: MockStockDataSource())

        repository.startFeed()

        #expect(mockWebSocket.connectCallCount == 1)
    }

    @Test func stopFeedDisconnectsWebSocket() {
        let mockWebSocket = MockWebSocketService()
        let repository = StockRepository(webSocketService: mockWebSocket, dataSource: MockStockDataSource())

        repository.startFeed()
        repository.stopFeed()

        #expect(mockWebSocket.disconnectCallCount == 1)
    }

    // MARK: - Price Update Processing -

    @Test func appliesPriceUpdateFromWebSocketMessage() async throws {
        let mockWebSocket = MockWebSocketService()
        let repository = StockRepository(webSocketService: mockWebSocket, dataSource: MockStockDataSource())

        let update = StockPriceUpdate(
            symbol: "AAPL",
            price: 185.50,
            timestamp: Date()
        )
        let jsonData = try JSONEncoder().encode(update)
        let jsonString = String(data: jsonData, encoding: .utf8)!

        var latestStocks: [StockSymbol] = []

        let cancellable = repository.stocksPublisher
            .sink { latestStocks = $0 }

        mockWebSocket.simulateIncomingMessage(jsonString)

        try await Task.sleep(for: .milliseconds(200))

        let appleStock = latestStocks.first { $0.id == "AAPL" }
        #expect(appleStock != nil)
        #expect(appleStock?.price == 185.50)
        _ = cancellable
    }

    @Test func priceUpdateSetsPreviousPriceCorrectly() async throws {
        let mockWebSocket = MockWebSocketService()
        let repository = StockRepository(webSocketService: mockWebSocket, dataSource: MockStockDataSource())

        var latestStocks: [StockSymbol] = []

        let cancellable = repository.stocksPublisher
            .sink { latestStocks = $0 }

        let originalApple = latestStocks.first { $0.id == "AAPL" }
        let originalPrice = originalApple?.price ?? 0

        let update = StockPriceUpdate(
            symbol: "AAPL",
            price: 190.00,
            timestamp: Date()
        )
        let jsonData = try JSONEncoder().encode(update)
        let jsonString = String(data: jsonData, encoding: .utf8)!

        mockWebSocket.simulateIncomingMessage(jsonString)

        try await Task.sleep(for: .milliseconds(200))

        let updatedApple = latestStocks.first { $0.id == "AAPL" }
        #expect(updatedApple?.previousPrice == originalPrice)
        _ = cancellable
    }

    @Test func ignoresInvalidJsonMessages() async throws {
        let mockWebSocket = MockWebSocketService()
        let repository = StockRepository(webSocketService: mockWebSocket, dataSource: MockStockDataSource())

        var latestStocks: [StockSymbol] = []

        let cancellable = repository.stocksPublisher
            .sink { latestStocks = $0 }

        let initialStocks = latestStocks

        mockWebSocket.simulateIncomingMessage("not valid json")

        try await Task.sleep(for: .milliseconds(200))

        #expect(latestStocks == initialStocks)
        _ = cancellable
    }

    // MARK: - Connection State -

    @Test func connectionStateForwardsFromWebSocketService() {
        let mockWebSocket = MockWebSocketService()
        let repository = StockRepository(webSocketService: mockWebSocket, dataSource: MockStockDataSource())
        var receivedState: ConnectionState = .disconnected

        let cancellable = repository.connectionStatePublisher
            .sink { receivedState = $0 }

        mockWebSocket.sendConnectionState(.connected)
        #expect(receivedState == .connected)

        mockWebSocket.sendConnectionState(.disconnected)
        #expect(receivedState == .disconnected)

        _ = cancellable
    }
}
