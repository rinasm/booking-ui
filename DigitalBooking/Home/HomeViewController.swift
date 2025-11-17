import UIKit

class HomeViewController: UIViewController {

    private let welcomeLabel = UILabel()
    private let searchButton = UIButton(type: .system)
    private let popularLabel = UILabel()
    private let destination1Button = UIButton(type: .system)
    private let destination2Button = UIButton(type: .system)
    private let destination3Button = UIButton(type: .system)
    private let recentLabel = UILabel()
    private let recentBookingButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Home"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        // Welcome Label
        view.addSubview(welcomeLabel)
        welcomeLabel.text = "Welcome to Digital Booking"
        welcomeLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        welcomeLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        welcomeLabel.textAlignment = .center
        welcomeLabel.translatesAutoresizingMaskIntoConstraints = false
        welcomeLabel.accessibilityIdentifier = "welcomeLabel"

        // Quick Search Button
        view.addSubview(searchButton)
        searchButton.setTitle("Quick Flight Search", for: .normal)
        searchButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        searchButton.setTitleColor(.white, for: .normal)
        searchButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        searchButton.layer.cornerRadius = 12
        searchButton.translatesAutoresizingMaskIntoConstraints = false
        searchButton.accessibilityIdentifier = "quickSearchButton"
        searchButton.addTarget(self, action: #selector(quickSearchTapped), for: .touchUpInside)

        // Popular Destinations Label
        view.addSubview(popularLabel)
        popularLabel.text = "Popular Destinations"
        popularLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        popularLabel.textColor = .darkGray
        popularLabel.translatesAutoresizingMaskIntoConstraints = false

        // Destination Buttons
        view.addSubview(destination1Button)
        destination1Button.setTitle("Dubai 🇦🇪", for: .normal)
        destination1Button.backgroundColor = .white
        destination1Button.setTitleColor(.darkGray, for: .normal)
        destination1Button.layer.cornerRadius = 10
        destination1Button.layer.borderWidth = 1
        destination1Button.layer.borderColor = UIColor.lightGray.cgColor
        destination1Button.translatesAutoresizingMaskIntoConstraints = false
        destination1Button.accessibilityIdentifier = "dubaiDestinationButton"
        destination1Button.addTarget(self, action: #selector(destinationTapped), for: .touchUpInside)

        view.addSubview(destination2Button)
        destination2Button.setTitle("London 🇬🇧", for: .normal)
        destination2Button.backgroundColor = .white
        destination2Button.setTitleColor(.darkGray, for: .normal)
        destination2Button.layer.cornerRadius = 10
        destination2Button.layer.borderWidth = 1
        destination2Button.layer.borderColor = UIColor.lightGray.cgColor
        destination2Button.translatesAutoresizingMaskIntoConstraints = false
        destination2Button.accessibilityIdentifier = "londonDestinationButton"
        destination2Button.addTarget(self, action: #selector(destinationTapped), for: .touchUpInside)

        view.addSubview(destination3Button)
        destination3Button.setTitle("New York 🇺🇸", for: .normal)
        destination3Button.backgroundColor = .white
        destination3Button.setTitleColor(.darkGray, for: .normal)
        destination3Button.layer.cornerRadius = 10
        destination3Button.layer.borderWidth = 1
        destination3Button.layer.borderColor = UIColor.lightGray.cgColor
        destination3Button.translatesAutoresizingMaskIntoConstraints = false
        destination3Button.accessibilityIdentifier = "newYorkDestinationButton"
        destination3Button.addTarget(self, action: #selector(destinationTapped), for: .touchUpInside)

        // Recent Bookings Label
        view.addSubview(recentLabel)
        recentLabel.text = "Recent Bookings"
        recentLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        recentLabel.textColor = .darkGray
        recentLabel.translatesAutoresizingMaskIntoConstraints = false

        // Recent Booking Button
        view.addSubview(recentBookingButton)
        recentBookingButton.setTitle("View Last Booking", for: .normal)
        recentBookingButton.backgroundColor = .white
        recentBookingButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        recentBookingButton.layer.cornerRadius = 10
        recentBookingButton.layer.borderWidth = 1
        recentBookingButton.layer.borderColor = UIColor.lightGray.cgColor
        recentBookingButton.translatesAutoresizingMaskIntoConstraints = false
        recentBookingButton.accessibilityIdentifier = "recentBookingButton"
        recentBookingButton.addTarget(self, action: #selector(recentBookingTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            welcomeLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            welcomeLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            welcomeLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            searchButton.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 24),
            searchButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            searchButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            searchButton.heightAnchor.constraint(equalToConstant: 50),

            popularLabel.topAnchor.constraint(equalTo: searchButton.bottomAnchor, constant: 32),
            popularLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            destination1Button.topAnchor.constraint(equalTo: popularLabel.bottomAnchor, constant: 12),
            destination1Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            destination1Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            destination1Button.heightAnchor.constraint(equalToConstant: 50),

            destination2Button.topAnchor.constraint(equalTo: destination1Button.bottomAnchor, constant: 12),
            destination2Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            destination2Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            destination2Button.heightAnchor.constraint(equalToConstant: 50),

            destination3Button.topAnchor.constraint(equalTo: destination2Button.bottomAnchor, constant: 12),
            destination3Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            destination3Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            destination3Button.heightAnchor.constraint(equalToConstant: 50),

            recentLabel.topAnchor.constraint(equalTo: destination3Button.bottomAnchor, constant: 32),
            recentLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            recentBookingButton.topAnchor.constraint(equalTo: recentLabel.bottomAnchor, constant: 12),
            recentBookingButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            recentBookingButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            recentBookingButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc private func quickSearchTapped() {
        print("👆 [HomeVC] Quick search tapped")
        navigationController?.pushViewController(FlightOptionsViewController(), animated: true)
    }

    @objc private func destinationTapped(_ sender: UIButton) {
        print("👆 [HomeVC] Destination tapped")
        navigationController?.pushViewController(DestinationDetailsViewController(), animated: true)
    }

    @objc private func recentBookingTapped() {
        print("👆 [HomeVC] Recent booking tapped")
        navigationController?.pushViewController(BookingSummaryViewController(), animated: true)
    }
}
