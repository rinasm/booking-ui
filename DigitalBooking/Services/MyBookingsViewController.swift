import UIKit

class MyBookingsViewController: UIViewController {

    private let titleLabel = UILabel()
    private let filterLabel = UILabel()
    private let upcomingButton = UIButton(type: .system)
    private let pastButton = UIButton(type: .system)
    private let booking1Card = UIButton(type: .system)
    private let booking2Card = UIButton(type: .system)
    private let booking3Card = UIButton(type: .system)
    private let noBookingsLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "My Bookings"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Your Bookings"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(filterLabel)
        filterLabel.text = "Filter:"
        filterLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        filterLabel.textColor = .darkGray
        filterLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(upcomingButton)
        upcomingButton.setTitle("Upcoming", for: .normal)
        upcomingButton.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        upcomingButton.setTitleColor(.white, for: .normal)
        upcomingButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        upcomingButton.layer.cornerRadius = 8
        upcomingButton.translatesAutoresizingMaskIntoConstraints = false
        upcomingButton.accessibilityIdentifier = "upcomingFilterButton"
        upcomingButton.addTarget(self, action: #selector(upcomingTapped), for: .touchUpInside)

        view.addSubview(pastButton)
        pastButton.setTitle("Past", for: .normal)
        pastButton.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        pastButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        pastButton.backgroundColor = .white
        pastButton.layer.cornerRadius = 8
        pastButton.layer.borderWidth = 1
        pastButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        pastButton.translatesAutoresizingMaskIntoConstraints = false
        pastButton.accessibilityIdentifier = "pastFilterButton"
        pastButton.addTarget(self, action: #selector(pastTapped), for: .touchUpInside)

        // Booking cards
        view.addSubview(booking1Card)
        booking1Card.setTitle("EK005 - London\nDec 25, 2025 • Confirmed", for: .normal)
        booking1Card.titleLabel?.numberOfLines = 2
        booking1Card.titleLabel?.textAlignment = .left
        booking1Card.contentHorizontalAlignment = .left
        booking1Card.titleEdgeInsets = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        booking1Card.backgroundColor = .white
        booking1Card.setTitleColor(.darkGray, for: .normal)
        booking1Card.layer.cornerRadius = 12
        booking1Card.layer.shadowColor = UIColor.black.cgColor
        booking1Card.layer.shadowOpacity = 0.1
        booking1Card.layer.shadowOffset = CGSize(width: 0, height: 2)
        booking1Card.translatesAutoresizingMaskIntoConstraints = false
        booking1Card.accessibilityIdentifier = "booking1Card"
        booking1Card.addTarget(self, action: #selector(bookingTapped), for: .touchUpInside)

        view.addSubview(booking2Card)
        booking2Card.setTitle("EY200 - New York\nJan 10, 2026 • Confirmed", for: .normal)
        booking2Card.titleLabel?.numberOfLines = 2
        booking2Card.titleLabel?.textAlignment = .left
        booking2Card.contentHorizontalAlignment = .left
        booking2Card.titleEdgeInsets = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        booking2Card.backgroundColor = .white
        booking2Card.setTitleColor(.darkGray, for: .normal)
        booking2Card.layer.cornerRadius = 12
        booking2Card.layer.shadowColor = UIColor.black.cgColor
        booking2Card.layer.shadowOpacity = 0.1
        booking2Card.layer.shadowOffset = CGSize(width: 0, height: 2)
        booking2Card.translatesAutoresizingMaskIntoConstraints = false
        booking2Card.accessibilityIdentifier = "booking2Card"
        booking2Card.addTarget(self, action: #selector(bookingTapped), for: .touchUpInside)

        view.addSubview(booking3Card)
        booking3Card.setTitle("FZ100 - Mumbai\nFeb 5, 2026 • Pending", for: .normal)
        booking3Card.titleLabel?.numberOfLines = 2
        booking3Card.titleLabel?.textAlignment = .left
        booking3Card.contentHorizontalAlignment = .left
        booking3Card.titleEdgeInsets = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        booking3Card.backgroundColor = .white
        booking3Card.setTitleColor(.darkGray, for: .normal)
        booking3Card.layer.cornerRadius = 12
        booking3Card.layer.shadowColor = UIColor.black.cgColor
        booking3Card.layer.shadowOpacity = 0.1
        booking3Card.layer.shadowOffset = CGSize(width: 0, height: 2)
        booking3Card.translatesAutoresizingMaskIntoConstraints = false
        booking3Card.accessibilityIdentifier = "booking3Card"
        booking3Card.addTarget(self, action: #selector(bookingTapped), for: .touchUpInside)

        view.addSubview(noBookingsLabel)
        noBookingsLabel.text = "No bookings found"
        noBookingsLabel.font = UIFont.systemFont(ofSize: 16)
        noBookingsLabel.textColor = .gray
        noBookingsLabel.textAlignment = .center
        noBookingsLabel.isHidden = true
        noBookingsLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            filterLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            filterLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            upcomingButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            upcomingButton.leadingAnchor.constraint(equalTo: filterLabel.trailingAnchor, constant: 12),
            upcomingButton.widthAnchor.constraint(equalToConstant: 100),
            upcomingButton.heightAnchor.constraint(equalToConstant: 36),

            pastButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            pastButton.leadingAnchor.constraint(equalTo: upcomingButton.trailingAnchor, constant: 8),
            pastButton.widthAnchor.constraint(equalToConstant: 100),
            pastButton.heightAnchor.constraint(equalToConstant: 36),

            booking1Card.topAnchor.constraint(equalTo: upcomingButton.bottomAnchor, constant: 24),
            booking1Card.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            booking1Card.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            booking1Card.heightAnchor.constraint(equalToConstant: 70),

            booking2Card.topAnchor.constraint(equalTo: booking1Card.bottomAnchor, constant: 12),
            booking2Card.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            booking2Card.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            booking2Card.heightAnchor.constraint(equalToConstant: 70),

            booking3Card.topAnchor.constraint(equalTo: booking2Card.bottomAnchor, constant: 12),
            booking3Card.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            booking3Card.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            booking3Card.heightAnchor.constraint(equalToConstant: 70),

            noBookingsLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            noBookingsLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @objc private func upcomingTapped() {
        print("👆 [MyBookingsVC] Upcoming filter tapped")
        upcomingButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        upcomingButton.setTitleColor(.white, for: .normal)
        pastButton.backgroundColor = .white
        pastButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
    }

    @objc private func pastTapped() {
        print("👆 [MyBookingsVC] Past filter tapped")
        pastButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        pastButton.setTitleColor(.white, for: .normal)
        upcomingButton.backgroundColor = .white
        upcomingButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
    }

    @objc private func bookingTapped() {
        print("👆 [MyBookingsVC] Booking card tapped")
        navigationController?.pushViewController(BookingManagementViewController(), animated: true)
    }
}
