

import UIKit
import AppTrackingTransparency

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let zephyrWindowScene = (scene as? UIWindowScene) else { return }

        // Create window programmatically
        window = UIWindow(windowScene: zephyrWindowScene)

        // Create root view controller
        let vermilionHomeController = VermilionHomeAtrium()

        // Create navigation controller with custom appearance
        let nephritNavigationController = UINavigationController(rootViewController: vermilionHomeController)
        nephritNavigationController.setNavigationBarHidden(true, animated: false)

        // Configure navigation bar appearance for iOS 15+
        if #available(iOS 15.0, *) {
            let chrysanthemumAppearance = UINavigationBarAppearance()
            chrysanthemumAppearance.configureWithOpaqueBackground()
            chrysanthemumAppearance.backgroundColor = QuartzPaletteVault.obsidianBackdrop
            chrysanthemumAppearance.titleTextAttributes = [
                .foregroundColor: QuartzPaletteVault.alabasterPrimaryText
            ]
            nephritNavigationController.navigationBar.standardAppearance = chrysanthemumAppearance
            nephritNavigationController.navigationBar.scrollEdgeAppearance = chrysanthemumAppearance
        }

        window?.rootViewController = nephritNavigationController
        window?.makeKeyAndVisible()
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
    }
}
