//
//  MockStockRepository.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
import Combine
@testable import StockPriceTrackerMultiBank

// MARK: - Mock Stock Repository -

final class MockStockRepository: StockRepositoryProtocol, @unchecked Sendable {

    // MARK: - Properties -

    private let stocksSubject = CurrentValueSubject<[StockSymbol], Never>([])
    private let connectionStateSubject = CurrentValueSubject<ConnectionState, Never>(.disconnected)

    var stocksPublisher: AnyPublisher<[StockSymbol], Never> {
        stocksSubject.eraseToAnyPublisher()
    }

    var connectionStatePublisher: AnyPublisher<ConnectionState, Never> {
        connectionStateSubject.eraseToAnyPublisher()
    }

    // MARK: - Call Tracking -

    private(set) var startFeedCallCount = 0
    private(set) var stopFeedCallCount = 0

    // MARK: - Protocol Methods -

    func startFeed() {
        startFeedCallCount += 1
        connectionStateSubject.send(.connected)
    }

    func stopFeed() {
        stopFeedCallCount += 1
        connectionStateSubject.send(.disconnected)
    }

    // MARK: - Test Helpers -

    func sendStocks(_ stocks: [StockSymbol]) {
        stocksSubject.send(stocks)
    }

    func sendConnectionState(_ state: ConnectionState) {
        connectionStateSubject.send(state)
    }
}
