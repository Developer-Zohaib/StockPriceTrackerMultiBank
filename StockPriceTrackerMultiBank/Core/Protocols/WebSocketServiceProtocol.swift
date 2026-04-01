//
//  WebSocketServiceProtocol.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
import Combine

// MARK: - Connection State -

enum ConnectionState: Equatable {
    case connected
    case connecting
    case disconnected
}

// MARK: - WebSocket Service Protocol -

protocol WebSocketServiceProtocol: AnyObject, Sendable {
    var connectionStatePublisher: AnyPublisher<ConnectionState, Never> { get }
    var messagePublisher: AnyPublisher<String, Never> { get }

    func connect()
    func disconnect()
    func send(message: String)
}
