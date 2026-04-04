//
//  StockDetailViewModel.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
import Combine

// MARK: - Stock Detail ViewModel -

final class StockDetailViewModel: ObservableObject {

    // MARK: - Published Properties -

    @Published private(set) var stock: StockSymbol

    // MARK: - Properties -

    private let repository: StockRepositoryProtocol
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Initialization -

    init(symbol: StockSymbol, repository: StockRepositoryProtocol) {
        self.stock = symbol
        self.repository = repository
        bindRepository()
    }

    // MARK: - Private Methods -

    private func bindRepository() {
        repository.stocksPublisher
            .compactMap { [weak self] stocks in
                stocks.first { $0.id == self?.stock.id }
            }
            .assign(to: &$stock)
    }
}
