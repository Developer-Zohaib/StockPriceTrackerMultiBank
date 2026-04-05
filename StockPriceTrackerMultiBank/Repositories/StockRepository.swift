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

    private let webSocketService: WebSocketServiceProtocol
    private let serialQueue = DispatchQueue(label: "com.stockpricetracker.repository", qos: .userInitiated)
    private let stocksSubject = CurrentValueSubject<[StockSymbol], Never>([])
    private var cancellables = Set<AnyCancellable>()
    private var feedTimerCancellable: AnyCancellable?

    var stocksPublisher: AnyPublisher<[StockSymbol], Never> {
        stocksSubject.eraseToAnyPublisher()
    }

    var connectionStatePublisher: AnyPublisher<ConnectionState, Never> {
        webSocketService.connectionStatePublisher
    }

    // MARK: - Initialization -

    init(webSocketService: WebSocketServiceProtocol, dataSource: StockDataSourceProtocol) {
        self.webSocketService = webSocketService
        loadSymbols(from: dataSource)
        bindWebSocketMessages()
    }

    // MARK: - Feed Control -

    func startFeed() {
        webSocketService.connect()
        startPriceGeneration()
    }

    func stopFeed() {
        serialQueue.async { [weak self] in
            self?.feedTimerCancellable?.cancel()
            self?.feedTimerCancellable = nil
        }
        webSocketService.disconnect()
    }

    // MARK: - Private Methods -

    private func loadSymbols(from dataSource: StockDataSourceProtocol) {
        guard let symbols = try? dataSource.fetchSymbols() else { return }

        let stocks = symbols.map { info in
            StockSymbol(
                id: info.ticker,
                name: info.name,
                description: info.description,
                price: info.basePrice,
                previousPrice: info.basePrice,
                timestamp: Date()
            )
        }
        stocksSubject.send(stocks)
    }

    private func bindWebSocketMessages() {
        webSocketService.messagePublisher
            .compactMap { [weak self] message -> StockPriceUpdate? in
                self?.decodePriceUpdate(from: message)
            }
            .receive(on: serialQueue)
            .sink { [weak self] update in
                self?.applyPriceUpdate(update)
            }
            .store(in: &cancellables)
    }

    private func startPriceGeneration() {
        serialQueue.async { [weak self] in
            self?.feedTimerCancellable?.cancel()
            self?.feedTimerCancellable = Timer.publish(every: 1.0, on: .main, in: .common)
                .autoconnect()
                .receive(on: self?.serialQueue ?? .main)
                .sink { [weak self] _ in
                    self?.generateAndSendPriceUpdate()
                }
        }
    }

    private func generateAndSendPriceUpdate() {
        let currentStocks = stocksSubject.value
        guard let randomStock = currentStocks.randomElement() else { return }

        let priceChange = Double.random(in: -5.0...5.0)
        let newPrice = max(1.0, randomStock.price + priceChange)

        let update = StockPriceUpdate(
            symbol: randomStock.id,
            price: (newPrice * 100).rounded() / 100,
            timestamp: Date()
        )

        guard let jsonData = try? JSONEncoder().encode(update),
              let jsonString = String(data: jsonData, encoding: .utf8) else {
            return
        }

        webSocketService.send(message: jsonString)
    }

    private func decodePriceUpdate(from message: String) -> StockPriceUpdate? {
        guard let data = message.data(using: .utf8) else { return nil }
        return try? JSONDecoder().decode(StockPriceUpdate.self, from: data)
    }

    private func applyPriceUpdate(_ update: StockPriceUpdate) {
        let currentStocks = stocksSubject.value
        let updatedStocks = currentStocks.map { stock -> StockSymbol in
            guard stock.id == update.symbol else { return stock }
            return StockSymbol(
                id: stock.id,
                name: stock.name,
                description: stock.description,
                price: update.price,
                previousPrice: stock.price,
                timestamp: update.timestamp
            )
        }
        stocksSubject.send(updatedStocks)
    }
}
