//
//  StockListViewController.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import UIKit

// MARK: - Stock List ViewController -

final class StockListViewController: UIViewController {

    // MARK: - Properties -

    private let viewModel: StockListViewModel
    private weak var coordinator: AppCoordinator?

    // MARK: - Initialization -

    init(viewModel: StockListViewModel, coordinator: AppCoordinator) {
        self.viewModel = viewModel
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
