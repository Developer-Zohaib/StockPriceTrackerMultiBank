//
//  StockListViewModel.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
import Combine

// MARK: - Stock List ViewModel -

final class StockListViewModel: ObservableObject {

    // MARK: - Published Properties -

    @Published private(set) var stocks: [StockSymbol] = []
    @Published private(set) var connectionState: ConnectionState = .disconnected
    @Published var sortOption: SortOption = .price

    // MARK: - Properties -

    private let repository: StockRepositoryProtocol
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Initialization -

    init(repository: StockRepositoryProtocol) {
        self.repository = repository
        bindRepository()
    }

    // MARK: - Public Methods -

    func toggleFeed() {
        switch connectionState {
        case .connected, .connecting:
            repository.stopFeed()
        case .disconnected:
            repository.startFeed()
        }
    }

    // MARK: - Private Methods -

    private func bindRepository() {
        repository.stocksPublisher
            .combineLatest($sortOption)
            .map { stocks, sortOption in
                Self.sortStocks(stocks, by: sortOption)
            }
            .assign(to: &$stocks)

        repository.connectionStatePublisher
            .assign(to: &$connectionState)
    }

    // MARK: - Sorting -

    static func sortStocks(_ stocks: [StockSymbol], by option: SortOption) -> [StockSymbol] {
        switch option {
        case .price:
            return stocks.sorted { $0.price > $1.price }
        case .priceChange:
            return stocks.sorted { abs($0.priceChange) > abs($1.priceChange) }
        }
    }
}
