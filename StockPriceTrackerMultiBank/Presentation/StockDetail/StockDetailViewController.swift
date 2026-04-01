//
//  StockDetailViewController.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import UIKit

// MARK: - Stock Detail ViewController -

final class StockDetailViewController: UIViewController {

    // MARK: - Properties -

    private let viewModel: StockDetailViewModel

    // MARK: - Initialization -

    init(viewModel: StockDetailViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
