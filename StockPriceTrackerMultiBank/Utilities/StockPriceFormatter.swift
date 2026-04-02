//
//  StockPriceFormatter.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation

// MARK: - Stock Price Formatter -

enum StockPriceFormatter {

    // MARK: - Formatters -

    private static let currencyFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter
    }()

    private static let percentFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter
    }()

    // MARK: - Formatting Methods -

    static func formatPrice(_ price: Double) -> String {
        currencyFormatter.string(from: NSNumber(value: price)) ?? "$0.00"
    }

    static func formatChange(for stock: StockSymbol) -> String {
        let arrow = stock.isPositiveChange ? "▲" : "▼"
        let change = percentFormatter.string(from: NSNumber(value: abs(stock.priceChange))) ?? "0.00"
        let percentage = percentFormatter.string(from: NSNumber(value: abs(stock.priceChangePercentage))) ?? "0.00"
        return "\(arrow) \(change) (\(percentage)%)"
    }
}
