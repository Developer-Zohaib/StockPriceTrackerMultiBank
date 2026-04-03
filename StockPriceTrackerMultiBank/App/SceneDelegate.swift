//
//  SceneDelegate.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import UIKit

// MARK: - Scene Delegate -

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    // MARK: - Properties -

    var window: UIWindow?
    private var appCoordinator: AppCoordinator?
    private var dependencyContainer: DependencyContainer?

    // MARK: - Scene Lifecycle -

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }

        let container = DependencyContainer()
        self.dependencyContainer = container

        let navigationController = UINavigationController()
        let coordinator = AppCoordinator(
            navigationController: navigationController,
            dependencyContainer: container
        )
        self.appCoordinator = coordinator
        coordinator.start()

        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
        self.window = window
    }
}
