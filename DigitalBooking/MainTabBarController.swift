import UIKit

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()

        print("📱 [MainTabBarController] Loading tab bar...")

        setupUI()
    }

    private func setupUI() {
        // Tab bar styling
        tabBar.backgroundColor = .white
        tabBar.tintColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0) // Blue
        tabBar.unselectedItemTintColor = UIColor(red: 0.6, green: 0.6, blue: 0.6, alpha: 1.0) // Gray

        // Create navigation controllers for each tab
        let homeNav = createNavController(
            for: HomeViewController(),
            title: "Home",
            image: UIImage(systemName: "house.fill"),
            tag: 0
        )

        let flightsNav = createNavController(
            for: FlightsViewController(),
            title: "Flights",
            image: UIImage(systemName: "airplane"),
            tag: 1
        )

        let offersNav = createNavController(
            for: OffersViewController(),
            title: "Offers",
            image: UIImage(systemName: "gift.fill"),
            tag: 2
        )

        let servicesNav = createNavController(
            for: ServicesViewController(),
            title: "Services",
            image: UIImage(systemName: "gearshape.fill"),
            tag: 3
        )

        viewControllers = [homeNav, flightsNav, offersNav, servicesNav]

        print("✅ [MainTabBarController] Tab bar setup complete")
    }

    private func createNavController(for rootViewController: UIViewController, title: String, image: UIImage?, tag: Int) -> UINavigationController {
        let navController = UINavigationController(rootViewController: rootViewController)
        navController.tabBarItem.title = title
        navController.tabBarItem.image = image
        navController.tabBarItem.tag = tag
        navController.navigationBar.prefersLargeTitles = false
        navController.navigationBar.tintColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        return navController
    }
}
