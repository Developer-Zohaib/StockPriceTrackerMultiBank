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

    // MARK: - Initialization -

    init(repository: StockRepositoryProtocol) {}

    // MARK: - Public Methods -

    func toggleFeed() {}
}
