import UIKit

class DestinationDetailsViewController: UIViewController {

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let flightOptionsButton = UIButton(type: .system)
    private let hotelOptionsButton = UIButton(type: .system)
    private let carRentalButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Destination Details"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Explore Dubai"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(descriptionLabel)
        descriptionLabel.text = "Discover amazing flight deals to Dubai,\nthe city of gold and innovation"
        descriptionLabel.font = UIFont.systemFont(ofSize: 16)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 2
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(flightOptionsButton)
        flightOptionsButton.setTitle("View Flight Options ✈️", for: .normal)
        flightOptionsButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        flightOptionsButton.setTitleColor(.white, for: .normal)
        flightOptionsButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        flightOptionsButton.layer.cornerRadius = 12
        flightOptionsButton.translatesAutoresizingMaskIntoConstraints = false
        flightOptionsButton.accessibilityIdentifier = "viewFlightOptionsButton"
        flightOptionsButton.addTarget(self, action: #selector(flightOptionsTapped), for: .touchUpInside)

        view.addSubview(hotelOptionsButton)
        hotelOptionsButton.setTitle("Hotel Options 🏨", for: .normal)
        hotelOptionsButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        hotelOptionsButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        hotelOptionsButton.backgroundColor = .white
        hotelOptionsButton.layer.cornerRadius = 12
        hotelOptionsButton.layer.borderWidth = 2
        hotelOptionsButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        hotelOptionsButton.translatesAutoresizingMaskIntoConstraints = false
        hotelOptionsButton.accessibilityIdentifier = "hotelOptionsButton"
        hotelOptionsButton.addTarget(self, action: #selector(hotelOptionsTapped), for: .touchUpInside)

        view.addSubview(carRentalButton)
        carRentalButton.setTitle("Car Rental 🚗", for: .normal)
        carRentalButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        carRentalButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        carRentalButton.backgroundColor = .white
        carRentalButton.layer.cornerRadius = 12
        carRentalButton.layer.borderWidth = 2
        carRentalButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        carRentalButton.translatesAutoresizingMaskIntoConstraints = false
        carRentalButton.accessibilityIdentifier = "carRentalButton"
        carRentalButton.addTarget(self, action: #selector(carRentalTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            flightOptionsButton.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 40),
            flightOptionsButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flightOptionsButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            flightOptionsButton.heightAnchor.constraint(equalToConstant: 55),

            hotelOptionsButton.topAnchor.constraint(equalTo: flightOptionsButton.bottomAnchor, constant: 16),
            hotelOptionsButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            hotelOptionsButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            hotelOptionsButton.heightAnchor.constraint(equalToConstant: 55),

            carRentalButton.topAnchor.constraint(equalTo: hotelOptionsButton.bottomAnchor, constant: 16),
            carRentalButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            carRentalButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            carRentalButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func flightOptionsTapped() {
        print("👆 [DestinationDetailsVC] Flight options tapped")
        navigationController?.pushViewController(FlightOptionsViewController(), animated: true)
    }

    @objc private func hotelOptionsTapped() {
        print("👆 [DestinationDetailsVC] Hotel options tapped")
        // Navigate to hotel options (same level navigation)
    }

    @objc private func carRentalTapped() {
        print("👆 [DestinationDetailsVC] Car rental tapped")
        // Navigate to car rental (same level navigation)
    }
}
