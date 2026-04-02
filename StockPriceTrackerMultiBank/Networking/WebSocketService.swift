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

    private let url: URL
    private let serialQueue = DispatchQueue(label: "com.stockpricetracker.websocket", qos: .userInitiated)
    private var webSocketTask: URLSessionWebSocketTask?
    private var urlSession: URLSession?
    private var isIntentionalDisconnect = false
    private var reconnectAttempts = 0

    private let connectionStateSubject = CurrentValueSubject<ConnectionState, Never>(.disconnected)
    private let messageSubject = PassthroughSubject<String, Never>()

    private static let maxReconnectAttempts = 5
    private static let baseReconnectDelay: TimeInterval = 1.0

    var connectionStatePublisher: AnyPublisher<ConnectionState, Never> {
        connectionStateSubject.eraseToAnyPublisher()
    }

    var messagePublisher: AnyPublisher<String, Never> {
        messageSubject.eraseToAnyPublisher()
    }

    // MARK: - Initialization -

    init(url: URL) {
        self.url = url
        super.init()
    }

    // MARK: - Connection -

    func connect() {
        serialQueue.async { [weak self] in
            self?.performConnect()
        }
    }

    func disconnect() {
        serialQueue.async { [weak self] in
            self?.performDisconnect()
        }
    }

    func send(message: String) {
        serialQueue.async { [weak self] in
            self?.performSend(message: message)
        }
    }

    // MARK: - Private Connection Methods -

    private func performConnect() {
        let currentState = connectionStateSubject.value
        guard currentState == .disconnected else { return }

        isIntentionalDisconnect = false
        connectionStateSubject.send(.connecting)

        let session = URLSession(
            configuration: .default,
            delegate: self,
            delegateQueue: OperationQueue()
        )
        self.urlSession = session

        let task = session.webSocketTask(with: url)
        self.webSocketTask = task
        task.resume()

        listenForMessages()
    }

    private func performDisconnect() {
        guard connectionStateSubject.value != .disconnected else { return }

        isIntentionalDisconnect = true
        reconnectAttempts = 0

        let task = webSocketTask
        let session = urlSession
        webSocketTask = nil
        urlSession = nil

        task?.cancel(with: .goingAway, reason: nil)
        session?.invalidateAndCancel()

        connectionStateSubject.send(.disconnected)
    }

    private func performSend(message: String) {
        guard connectionStateSubject.value == .connected,
              let task = webSocketTask else { return }

        let wsMessage = URLSessionWebSocketTask.Message.string(message)
        task.send(wsMessage) { [weak self] error in
            guard let self, error != nil else { return }
            self.serialQueue.async {
                if !self.isIntentionalDisconnect {
                    self.handleUnexpectedDisconnect()
                }
            }
        }
    }

    // MARK: - Message Listening -

    private func listenForMessages() {
        webSocketTask?.receive { [weak self] result in
            guard let self else { return }

            self.serialQueue.async {
                switch result {
                case .success(let message):
                    switch message {
                    case .string(let text):
                        self.messageSubject.send(text)
                    case .data(let data):
                        if let text = String(data: data, encoding: .utf8) {
                            self.messageSubject.send(text)
                        }
                    @unknown default:
                        break
                    }
                    self.listenForMessages()

                case .failure:
                    if !self.isIntentionalDisconnect {
                        self.handleUnexpectedDisconnect()
                    }
                }
            }
        }
    }

    // MARK: - Reconnection -

    private func handleUnexpectedDisconnect() {
        connectionStateSubject.send(.disconnected)

        let task = webSocketTask
        let session = urlSession
        webSocketTask = nil
        urlSession = nil

        task?.cancel(with: .goingAway, reason: nil)
        session?.invalidateAndCancel()

        attemptReconnect()
    }

    private func attemptReconnect() {
        guard !isIntentionalDisconnect,
              reconnectAttempts < Self.maxReconnectAttempts else {
            reconnectAttempts = 0
            return
        }

        reconnectAttempts += 1
        let delay = Self.baseReconnectDelay * pow(2.0, Double(reconnectAttempts - 1))

        serialQueue.asyncAfter(deadline: .now() + delay) { [weak self] in
            guard let self, !self.isIntentionalDisconnect else { return }
            self.performConnect()
        }
    }
}

// MARK: - URLSessionWebSocketDelegate -

extension WebSocketService: URLSessionWebSocketDelegate {

    nonisolated func urlSession(
        _ session: URLSession,
        webSocketTask: URLSessionWebSocketTask,
        didOpenWithProtocol protocol: String?
    ) {
        serialQueue.async { [weak self] in
            guard let self else { return }
            self.reconnectAttempts = 0
            self.connectionStateSubject.send(.connected)
        }
    }

    nonisolated func urlSession(
        _ session: URLSession,
        webSocketTask: URLSessionWebSocketTask,
        didCloseWith closeCode: URLSessionWebSocketTask.CloseCode,
        reason: Data?
    ) {
        serialQueue.async { [weak self] in
            guard let self else { return }
            if !self.isIntentionalDisconnect {
                self.handleUnexpectedDisconnect()
            }
        }
    }
}
