import UIKit
// TODO: Add SnapTestSDK integration after Xcode project setup
// import SnapTestSDK

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        // TODO: Initialize SnapTest SDK for automated test recording
        #if DEBUG
        print("🔵 [DigitalBooking] App launching...")
        print("⚠️ [DigitalBooking] SnapTest SDK integration pending - add package dependency in Xcode")
        // Use hardcoded IP address for iPhone hotspot connection (172.20.10.2)
        // SnapTest.shared.startWithDefaultServer()
        #endif

        // Create window
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.backgroundColor = .white

        // Set root view controller
        let mainTabBar = MainTabBarController()
        window?.rootViewController = mainTabBar

        // Make window key and visible
        window?.makeKeyAndVisible()

        return true
    }
}
