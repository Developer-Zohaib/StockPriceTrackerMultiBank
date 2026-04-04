//
//  MockWebSocketService.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
import Combine
@testable import StockPriceTrackerMultiBank

// MARK: - Mock WebSocket Service -

final class MockWebSocketService: WebSocketServiceProtocol, @unchecked Sendable {

    // MARK: - Properties -

    private let connectionStateSubject = CurrentValueSubject<ConnectionState, Never>(.disconnected)
    private let messageSubject = PassthroughSubject<String, Never>()

    var connectionStatePublisher: AnyPublisher<ConnectionState, Never> {
        connectionStateSubject.eraseToAnyPublisher()
    }

    var messagePublisher: AnyPublisher<String, Never> {
        messageSubject.eraseToAnyPublisher()
    }

    // MARK: - Call Tracking -

    private(set) var connectCallCount = 0
    private(set) var disconnectCallCount = 0
    private(set) var sentMessages: [String] = []

    // MARK: - Protocol Methods -

    func connect() {
        connectCallCount += 1
        connectionStateSubject.send(.connecting)
        connectionStateSubject.send(.connected)
    }

    func disconnect() {
        disconnectCallCount += 1
        connectionStateSubject.send(.disconnected)
    }

    func send(message: String) {
        sentMessages.append(message)
        messageSubject.send(message)
    }

    // MARK: - Test Helpers -

    func sendConnectionState(_ state: ConnectionState) {
        connectionStateSubject.send(state)
    }

    func simulateIncomingMessage(_ message: String) {
        messageSubject.send(message)
    }
}
