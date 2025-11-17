import UIKit

class ServicesViewController: UIViewController {

    private let titleLabel = UILabel()
    private let myBookingsButton = UIButton(type: .system)
    private let checkInButton = UIButton(type: .system)
    private let flightStatusButton = UIButton(type: .system)
    private let specialAssistanceButton = UIButton(type: .system)
    private let upgradeSeatButton = UIButton(type: .system)
    private let contactSupportButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Services"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Travel Services"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(myBookingsButton)
        myBookingsButton.setTitle("My Bookings", for: .normal)
        myBookingsButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        myBookingsButton.setTitleColor(.white, for: .normal)
        myBookingsButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        myBookingsButton.layer.cornerRadius = 12
        myBookingsButton.translatesAutoresizingMaskIntoConstraints = false
        myBookingsButton.accessibilityIdentifier = "myBookingsButton"
        myBookingsButton.addTarget(self, action: #selector(myBookingsTapped), for: .touchUpInside)

        view.addSubview(checkInButton)
        checkInButton.setTitle("Online Check-In", for: .normal)
        checkInButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        checkInButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        checkInButton.backgroundColor = .white
        checkInButton.layer.cornerRadius = 12
        checkInButton.layer.borderWidth = 2
        checkInButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        checkInButton.translatesAutoresizingMaskIntoConstraints = false
        checkInButton.accessibilityIdentifier = "onlineCheckInButton"
        checkInButton.addTarget(self, action: #selector(checkInTapped), for: .touchUpInside)

        view.addSubview(flightStatusButton)
        flightStatusButton.setTitle("Flight Status", for: .normal)
        flightStatusButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        flightStatusButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        flightStatusButton.backgroundColor = .white
        flightStatusButton.layer.cornerRadius = 12
        flightStatusButton.layer.borderWidth = 2
        flightStatusButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        flightStatusButton.translatesAutoresizingMaskIntoConstraints = false
        flightStatusButton.accessibilityIdentifier = "flightStatusButton"
        flightStatusButton.addTarget(self, action: #selector(flightStatusTapped), for: .touchUpInside)

        view.addSubview(specialAssistanceButton)
        specialAssistanceButton.setTitle("Special Assistance", for: .normal)
        specialAssistanceButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        specialAssistanceButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        specialAssistanceButton.backgroundColor = .white
        specialAssistanceButton.layer.cornerRadius = 12
        specialAssistanceButton.layer.borderWidth = 2
        specialAssistanceButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        specialAssistanceButton.translatesAutoresizingMaskIntoConstraints = false
        specialAssistanceButton.accessibilityIdentifier = "specialAssistanceButton"
        specialAssistanceButton.addTarget(self, action: #selector(assistanceTapped), for: .touchUpInside)

        view.addSubview(upgradeSeatButton)
        upgradeSeatButton.setTitle("Upgrade Seat Class", for: .normal)
        upgradeSeatButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        upgradeSeatButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        upgradeSeatButton.backgroundColor = .white
        upgradeSeatButton.layer.cornerRadius = 12
        upgradeSeatButton.layer.borderWidth = 2
        upgradeSeatButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        upgradeSeatButton.translatesAutoresizingMaskIntoConstraints = false
        upgradeSeatButton.accessibilityIdentifier = "upgradeSeatButton"
        upgradeSeatButton.addTarget(self, action: #selector(upgradeTapped), for: .touchUpInside)

        view.addSubview(contactSupportButton)
        contactSupportButton.setTitle("Contact Support", for: .normal)
        contactSupportButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        contactSupportButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        contactSupportButton.backgroundColor = .white
        contactSupportButton.layer.cornerRadius = 12
        contactSupportButton.layer.borderWidth = 2
        contactSupportButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        contactSupportButton.translatesAutoresizingMaskIntoConstraints = false
        contactSupportButton.accessibilityIdentifier = "contactSupportButton"
        contactSupportButton.addTarget(self, action: #selector(supportTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            myBookingsButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            myBookingsButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            myBookingsButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            myBookingsButton.heightAnchor.constraint(equalToConstant: 60),

            checkInButton.topAnchor.constraint(equalTo: myBookingsButton.bottomAnchor, constant: 16),
            checkInButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            checkInButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            checkInButton.heightAnchor.constraint(equalToConstant: 60),

            flightStatusButton.topAnchor.constraint(equalTo: checkInButton.bottomAnchor, constant: 16),
            flightStatusButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flightStatusButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            flightStatusButton.heightAnchor.constraint(equalToConstant: 60),

            specialAssistanceButton.topAnchor.constraint(equalTo: flightStatusButton.bottomAnchor, constant: 16),
            specialAssistanceButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            specialAssistanceButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            specialAssistanceButton.heightAnchor.constraint(equalToConstant: 60),

            upgradeSeatButton.topAnchor.constraint(equalTo: specialAssistanceButton.bottomAnchor, constant: 16),
            upgradeSeatButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            upgradeSeatButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            upgradeSeatButton.heightAnchor.constraint(equalToConstant: 60),

            contactSupportButton.topAnchor.constraint(equalTo: upgradeSeatButton.bottomAnchor, constant: 16),
            contactSupportButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            contactSupportButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            contactSupportButton.heightAnchor.constraint(equalToConstant: 60)
        ])
    }

    @objc private func myBookingsTapped() {
        print("👆 [ServicesVC] My bookings tapped")
        navigationController?.pushViewController(MyBookingsViewController(), animated: true)
    }

    @objc private func checkInTapped() {
        print("👆 [ServicesVC] Online check-in tapped")
        // Show check-in flow
    }

    @objc private func flightStatusTapped() {
        print("👆 [ServicesVC] Flight status tapped")
        // Show flight status
    }

    @objc private func assistanceTapped() {
        print("👆 [ServicesVC] Special assistance tapped")
        // Show assistance options
    }

    @objc private func upgradeTapped() {
        print("👆 [ServicesVC] Upgrade seat tapped")
        // Show upgrade options
    }

    @objc private func supportTapped() {
        print("👆 [ServicesVC] Contact support tapped")
        // Show support contact
    }
}
