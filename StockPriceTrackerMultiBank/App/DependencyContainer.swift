//
//  DependencyContainer.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation

// MARK: - DependencyContainer Protocol -

protocol DependencyContainerProtocol: AnyObject {
    func makeStockListViewModel() -> StockListViewModel
    func makeStockDetailViewModel(symbol: StockSymbol) -> StockDetailViewModel
}

// MARK: - Dependency Container -

final class DependencyContainer: DependencyContainerProtocol {

    // MARK: - Constants -

    private static let webSocketURL = URL(string: "wss://ws.postman-echo.com/raw")!

    // MARK: - Properties -

    private let webSocketService: WebSocketServiceProtocol
    private let stockRepository: StockRepositoryProtocol

    // MARK: - Initialization -

    init(dataSource: StockDataSourceProtocol = MockStockDataSource()) {
        let webSocket = WebSocketService(url: Self.webSocketURL)
        self.webSocketService = webSocket
        self.stockRepository = StockRepository(webSocketService: webSocket, dataSource: dataSource)
    }

    // MARK: - Factory Methods -

    func makeStockListViewModel() -> StockListViewModel {
        StockListViewModel(repository: stockRepository)
    }

    func makeStockDetailViewModel(symbol: StockSymbol) -> StockDetailViewModel {
        StockDetailViewModel(symbol: symbol, repository: stockRepository)
    }
}
