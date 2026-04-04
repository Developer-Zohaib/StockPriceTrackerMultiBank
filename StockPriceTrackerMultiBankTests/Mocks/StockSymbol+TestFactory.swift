//
//  StockSymbol+TestFactory.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
@testable import StockPriceTrackerMultiBank

// MARK: - Test Factory -

extension StockSymbol {

    static func stub(
        id: String = "AAPL",
        name: String = "Apple Inc.",
        description: String = "A technology company.",
        price: Double = 150.0,
        previousPrice: Double = 145.0,
        timestamp: Date = Date()
    ) -> StockSymbol {
        StockSymbol(
            id: id,
            name: name,
            description: description,
            price: price,
            previousPrice: previousPrice,
            timestamp: timestamp
        )
    }
}
