//
//  MockStockDataSource.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 05/04/2026.
//

import Foundation

// MARK: - Data Source Error -

enum DataSourceError: Error {
    case fileNotFound
    case decodingFailed
}

// MARK: - Mock Stock Data Source -

final class MockStockDataSource: StockDataSourceProtocol {

    // MARK: - Properties -

    private let bundle: Bundle
    private let fileName: String

    // MARK: - Initialization -

    init(bundle: Bundle = .main, fileName: String = "MockStockData") {
        self.bundle = bundle
        self.fileName = fileName
    }

    // MARK: - StockDataSourceProtocol -

    func fetchSymbols() throws -> [StockSymbolInfo] {
        guard let url = bundle.url(forResource: fileName, withExtension: "json") else {
            throw DataSourceError.fileNotFound
        }

        let data = try Data(contentsOf: url)
        let symbols = try JSONDecoder().decode([StockSymbolInfo].self, from: data)
        return symbols
    }
}
