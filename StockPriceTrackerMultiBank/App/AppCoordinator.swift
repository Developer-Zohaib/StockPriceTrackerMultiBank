//
//  AppCoordinator.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import UIKit

// MARK: - Coordinator Protocol -

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get }
    func start()
}

// MARK: - App Coordinator -

final class AppCoordinator: Coordinator {

    // MARK: - Properties -

    let navigationController: UINavigationController
    private let dependencyContainer: DependencyContainerProtocol

    // MARK: - Initialization -

    init(
        navigationController: UINavigationController,
        dependencyContainer: DependencyContainerProtocol
    ) {
        self.navigationController = navigationController
        self.dependencyContainer = dependencyContainer
    }

    // MARK: - Coordinator -

    func start() {
        showStockList()
    }

    // MARK: - Navigation -

    func showStockList() {
        let viewModel = dependencyContainer.makeStockListViewModel()
        let viewController = StockListViewController(
            viewModel: viewModel,
            coordinator: self
        )
        navigationController.setViewControllers([viewController], animated: false)
    }

    func showStockDetail(for symbol: StockSymbol) {
        let viewModel = dependencyContainer.makeStockDetailViewModel(symbol: symbol)
        let viewController = StockDetailViewController(viewModel: viewModel)
        navigationController.pushViewController(viewController, animated: true)
    }
}
