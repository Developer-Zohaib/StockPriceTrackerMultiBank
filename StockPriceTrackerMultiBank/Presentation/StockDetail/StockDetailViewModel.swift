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

    // MARK: - Initialization -

    init(symbol: StockSymbol, repository: StockRepositoryProtocol) {
        self.stock = symbol
    }
}
