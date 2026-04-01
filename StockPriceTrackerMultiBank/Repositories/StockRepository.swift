//
//  StockRepository.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
import Combine

// MARK: - Stock Repository -

final class StockRepository: StockRepositoryProtocol, @unchecked Sendable {

    // MARK: - Properties -

    private let stocksSubject = CurrentValueSubject<[StockSymbol], Never>([])

    var stocksPublisher: AnyPublisher<[StockSymbol], Never> {
        stocksSubject.eraseToAnyPublisher()
    }

    var connectionStatePublisher: AnyPublisher<ConnectionState, Never> {
        Just(.disconnected).eraseToAnyPublisher()
    }

    // MARK: - Initialization -

    init(webSocketService: WebSocketServiceProtocol) {}

    // MARK: - StockRepositoryProtocol -

    func startFeed() {}
    func stopFeed() {}
}
