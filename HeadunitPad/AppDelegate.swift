//
//  AppDelegate.swift
//  HeadunitPad
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    static let videoOnlyWindowActivityType = "com.headunitpad.scene.video-only"
    static let trackpadWindowActivityType = "com.headunitpad.scene.trackpad"

    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        if #available(iOS 13.0, *) {
            // iOS 13 and later use the scene lifecycle.
        } else {
            let window = UIWindow(frame: UIScreen.main.bounds)
            window.rootViewController = MainViewController()
            window.makeKeyAndVisible()
            self.window = window
        }
        return true
    }

    @available(iOS 13.0, *)
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let isAuxiliaryWindow = options.userActivities.contains(where: {
            $0.activityType == Self.videoOnlyWindowActivityType || $0.activityType == Self.trackpadWindowActivityType
        })
        let configName = isAuxiliaryWindow ? "Video Window Configuration" : "Default Configuration"
        return UISceneConfiguration(name: configName, sessionRole: connectingSceneSession.role)
    }

    @available(iOS 13.0, *)
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }
}
