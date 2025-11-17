import UIKit

class FlightOptionsViewController: UIViewController {

    private let titleLabel = UILabel()
    private let flight1Button = UIButton(type: .system)
    private let flight2Button = UIButton(type: .system)
    private let flight3Button = UIButton(type: .system)
    private let compareButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Flight Options"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Available Flights"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        // Flight 1
        view.addSubview(flight1Button)
        flight1Button.setTitle("Emirates • 08:00 AM • $450", for: .normal)
        flight1Button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        flight1Button.setTitleColor(.darkGray, for: .normal)
        flight1Button.backgroundColor = .white
        flight1Button.layer.cornerRadius = 12
        flight1Button.layer.borderWidth = 1
        flight1Button.layer.borderColor = UIColor.lightGray.cgColor
        flight1Button.translatesAutoresizingMaskIntoConstraints = false
        flight1Button.accessibilityIdentifier = "emiratesFlight1Button"
        flight1Button.addTarget(self, action: #selector(flightSelected), for: .touchUpInside)

        // Flight 2
        view.addSubview(flight2Button)
        flight2Button.setTitle("Etihad • 12:30 PM • $420", for: .normal)
        flight2Button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        flight2Button.setTitleColor(.darkGray, for: .normal)
        flight2Button.backgroundColor = .white
        flight2Button.layer.cornerRadius = 12
        flight2Button.layer.borderWidth = 1
        flight2Button.layer.borderColor = UIColor.lightGray.cgColor
        flight2Button.translatesAutoresizingMaskIntoConstraints = false
        flight2Button.accessibilityIdentifier = "ethiadFlight2Button"
        flight2Button.addTarget(self, action: #selector(flightSelected), for: .touchUpInside)

        // Flight 3
        view.addSubview(flight3Button)
        flight3Button.setTitle("Fly Dubai • 06:00 PM • $380", for: .normal)
        flight3Button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        flight3Button.setTitleColor(.darkGray, for: .normal)
        flight3Button.backgroundColor = .white
        flight3Button.layer.cornerRadius = 12
        flight3Button.layer.borderWidth = 1
        flight3Button.layer.borderColor = UIColor.lightGray.cgColor
        flight3Button.translatesAutoresizingMaskIntoConstraints = false
        flight3Button.accessibilityIdentifier = "flyDubaiFlight3Button"
        flight3Button.addTarget(self, action: #selector(flightSelected), for: .touchUpInside)

        // Compare Button
        view.addSubview(compareButton)
        compareButton.setTitle("Compare Prices", for: .normal)
        compareButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        compareButton.setTitleColor(.white, for: .normal)
        compareButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        compareButton.layer.cornerRadius = 12
        compareButton.translatesAutoresizingMaskIntoConstraints = false
        compareButton.accessibilityIdentifier = "comparePricesButton"
        compareButton.addTarget(self, action: #selector(compareTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            flight1Button.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            flight1Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flight1Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            flight1Button.heightAnchor.constraint(equalToConstant: 60),

            flight2Button.topAnchor.constraint(equalTo: flight1Button.bottomAnchor, constant: 16),
            flight2Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flight2Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            flight2Button.heightAnchor.constraint(equalToConstant: 60),

            flight3Button.topAnchor.constraint(equalTo: flight2Button.bottomAnchor, constant: 16),
            flight3Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flight3Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            flight3Button.heightAnchor.constraint(equalToConstant: 60),

            compareButton.topAnchor.constraint(equalTo: flight3Button.bottomAnchor, constant: 30),
            compareButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            compareButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            compareButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc private func flightSelected() {
        print("👆 [FlightOptionsVC] Flight selected")
        navigationController?.pushViewController(BookingSummaryViewController(), animated: true)
    }

    @objc private func compareTapped() {
        print("👆 [FlightOptionsVC] Compare prices tapped")
        // Show comparison view
    }
}
