import UIKit

class FlightDetailViewController: UIViewController {

    private let titleLabel = UILabel()
    private let scheduleLabel = UILabel()
    private let seatButton = UIButton(type: .system)
    private let mealButton = UIButton(type: .system)
    private let baggageButton = UIButton(type: .system)
    private let proceedButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Flight Details"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Emirates EK005"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scheduleLabel)
        scheduleLabel.text = "Dubai (DXB) → London (LHR)\nDeparture: 08:00 AM\nArrival: 13:30 PM"
        scheduleLabel.font = UIFont.systemFont(ofSize: 16)
        scheduleLabel.textColor = .darkGray
        scheduleLabel.numberOfLines = 3
        scheduleLabel.textAlignment = .center
        scheduleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(seatButton)
        seatButton.setTitle("Select Seat 💺", for: .normal)
        seatButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        seatButton.setTitleColor(.white, for: .normal)
        seatButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        seatButton.layer.cornerRadius = 12
        seatButton.translatesAutoresizingMaskIntoConstraints = false
        seatButton.accessibilityIdentifier = "selectSeatButton"
        seatButton.addTarget(self, action: #selector(seatTapped), for: .touchUpInside)

        view.addSubview(mealButton)
        mealButton.setTitle("Meal Preference 🍽️", for: .normal)
        mealButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        mealButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        mealButton.backgroundColor = .white
        mealButton.layer.cornerRadius = 12
        mealButton.layer.borderWidth = 2
        mealButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        mealButton.translatesAutoresizingMaskIntoConstraints = false
        mealButton.accessibilityIdentifier = "mealPreferenceButton"
        mealButton.addTarget(self, action: #selector(mealTapped), for: .touchUpInside)

        view.addSubview(baggageButton)
        baggageButton.setTitle("Baggage Options 🧳", for: .normal)
        baggageButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        baggageButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        baggageButton.backgroundColor = .white
        baggageButton.layer.cornerRadius = 12
        baggageButton.layer.borderWidth = 2
        baggageButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        baggageButton.translatesAutoresizingMaskIntoConstraints = false
        baggageButton.accessibilityIdentifier = "baggageOptionsButton"
        baggageButton.addTarget(self, action: #selector(baggageTapped), for: .touchUpInside)

        view.addSubview(proceedButton)
        proceedButton.setTitle("Proceed to Payment", for: .normal)
        proceedButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        proceedButton.setTitleColor(.white, for: .normal)
        proceedButton.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        proceedButton.layer.cornerRadius = 12
        proceedButton.translatesAutoresizingMaskIntoConstraints = false
        proceedButton.accessibilityIdentifier = "proceedToPaymentButton"
        proceedButton.addTarget(self, action: #selector(proceedTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            scheduleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            scheduleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            scheduleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            seatButton.topAnchor.constraint(equalTo: scheduleLabel.bottomAnchor, constant: 40),
            seatButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            seatButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            seatButton.heightAnchor.constraint(equalToConstant: 55),

            mealButton.topAnchor.constraint(equalTo: seatButton.bottomAnchor, constant: 16),
            mealButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            mealButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            mealButton.heightAnchor.constraint(equalToConstant: 55),

            baggageButton.topAnchor.constraint(equalTo: mealButton.bottomAnchor, constant: 16),
            baggageButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            baggageButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            baggageButton.heightAnchor.constraint(equalToConstant: 55),

            proceedButton.topAnchor.constraint(equalTo: baggageButton.bottomAnchor, constant: 30),
            proceedButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            proceedButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            proceedButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func seatTapped() {
        print("👆 [FlightDetailVC] Seat selection tapped")
        navigationController?.pushViewController(SeatSelectionViewController(), animated: true)
    }

    @objc private func mealTapped() {
        print("👆 [FlightDetailVC] Meal preference tapped")
        // Show meal options
    }

    @objc private func baggageTapped() {
        print("👆 [FlightDetailVC] Baggage options tapped")
        // Show baggage options
    }

    @objc private func proceedTapped() {
        print("👆 [FlightDetailVC] Proceed to payment tapped")
        // Navigate to payment
    }
}
