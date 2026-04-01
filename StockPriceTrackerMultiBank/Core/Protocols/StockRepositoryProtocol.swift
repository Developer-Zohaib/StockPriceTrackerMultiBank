//
//  StockRepositoryProtocol.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation
import Combine

// MARK: - Stock Repository Protocol -

protocol StockRepositoryProtocol: AnyObject, Sendable {
    var stocksPublisher: AnyPublisher<[StockSymbol], Never> { get }
    var connectionStatePublisher: AnyPublisher<ConnectionState, Never> { get }

    func startFeed()
    func stopFeed()
}
