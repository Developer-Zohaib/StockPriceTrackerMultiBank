//
//  SortingTests.swift
//  StockPriceTrackerTests
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Testing
@testable import StockPriceTrackerMultiBank

// MARK: - Sorting Tests -

struct SortingTests {

    // MARK: - Test Data -

    private let testStocks: [StockSymbol] = [
        .stub(id: "AAPL", price: 150.0, previousPrice: 145.0),
        .stub(id: "GOOG", price: 280.0, previousPrice: 290.0),
        .stub(id: "TSLA", price: 200.0, previousPrice: 195.0),
        .stub(id: "MSFT", price: 350.0, previousPrice: 350.0),
    ]

    // MARK: - Sort by Price -

    @Test func sortByPriceDescending() {
        let sorted = StockListViewModel.sortStocks(testStocks, by: .price)

        #expect(sorted[0].id == "MSFT")
        #expect(sorted[1].id == "GOOG")
        #expect(sorted[2].id == "TSLA")
        #expect(sorted[3].id == "AAPL")
    }

    @Test func sortByPriceWithEqualPricesIsStable() {
        let stocks: [StockSymbol] = [
            .stub(id: "A", price: 100.0),
            .stub(id: "B", price: 100.0),
        ]
        let sorted = StockListViewModel.sortStocks(stocks, by: .price)
        #expect(sorted.count == 2)
        #expect(sorted[0].price == 100.0)
        #expect(sorted[1].price == 100.0)
    }

    // MARK: - Sort by Price Change -

    @Test func sortByPriceChangeDescendingByAbsoluteValue() {
        let sorted = StockListViewModel.sortStocks(testStocks, by: .priceChange)

        // GOOG has -10 change (abs 10), AAPL has +5, TSLA has +5, MSFT has 0
        #expect(sorted[0].id == "GOOG")
        #expect(sorted[3].id == "MSFT")
    }

    @Test func sortByPriceChangeWithZeroChange() {
        let stocks: [StockSymbol] = [
            .stub(id: "A", price: 100.0, previousPrice: 100.0),
            .stub(id: "B", price: 100.0, previousPrice: 90.0),
        ]
        let sorted = StockListViewModel.sortStocks(stocks, by: .priceChange)

        #expect(sorted[0].id == "B")
        #expect(sorted[1].id == "A")
    }

    // MARK: - Empty List -

    @Test func sortEmptyListReturnsEmptyList() {
        let sorted = StockListViewModel.sortStocks([], by: .price)
        #expect(sorted.isEmpty)
    }

    // MARK: - Single Element -

    @Test func sortSingleElementReturnsSameElement() {
        let stocks: [StockSymbol] = [.stub(id: "AAPL", price: 150.0)]
        let sortedByPrice = StockListViewModel.sortStocks(stocks, by: .price)
        let sortedByChange = StockListViewModel.sortStocks(stocks, by: .priceChange)

        #expect(sortedByPrice.count == 1)
        #expect(sortedByPrice[0].id == "AAPL")
        #expect(sortedByChange.count == 1)
        #expect(sortedByChange[0].id == "AAPL")
    }

    // MARK: - SortOption Enum -

    @Test func sortOptionHasCorrectRawValues() {
        #expect(SortOption.price.rawValue == "Price")
        #expect(SortOption.priceChange.rawValue == "Price Change")
    }

    @Test func sortOptionAllCasesContainsBothOptions() {
        #expect(SortOption.allCases.count == 2)
        #expect(SortOption.allCases.contains(.price))
        #expect(SortOption.allCases.contains(.priceChange))
    }
}
