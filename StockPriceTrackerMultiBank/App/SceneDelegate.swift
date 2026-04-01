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

    // MARK: - Scene Lifecycle -

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let _ = scene as? UIWindowScene else { return }
    }
}
