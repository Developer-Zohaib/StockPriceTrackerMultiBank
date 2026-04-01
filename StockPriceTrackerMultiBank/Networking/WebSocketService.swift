//
//  WebSocketService.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
import Combine

// MARK: - WebSocket Service -

final class WebSocketService: NSObject, WebSocketServiceProtocol, @unchecked Sendable {

    // MARK: - Properties -

    private let connectionStateSubject = CurrentValueSubject<ConnectionState, Never>(.disconnected)
    private let messageSubject = PassthroughSubject<String, Never>()

    var connectionStatePublisher: AnyPublisher<ConnectionState, Never> {
        connectionStateSubject.eraseToAnyPublisher()
    }

    var messagePublisher: AnyPublisher<String, Never> {
        messageSubject.eraseToAnyPublisher()
    }

    // MARK: - Initialization -

    init(url: URL) {
        super.init()
    }

    // MARK: - WebSocketServiceProtocol -

    func connect() {}
    func disconnect() {}
    func send(message: String) {}
}
