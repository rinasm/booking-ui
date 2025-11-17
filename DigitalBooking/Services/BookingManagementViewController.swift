import UIKit

class BookingManagementViewController: UIViewController {

    private let titleLabel = UILabel()
    private let bookingRefLabel = UILabel()
    private let refValueLabel = UILabel()
    private let flightInfoLabel = UILabel()
    private let statusLabel = UILabel()
    private let passengerLabel = UILabel()
    private let modifyBookingButton = UIButton(type: .system)
    private let cancelBookingButton = UIButton(type: .system)
    private let downloadTicketButton = UIButton(type: .system)
    private let addExtrasButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Booking Management"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Booking Details"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(bookingRefLabel)
        bookingRefLabel.text = "Booking Reference:"
        bookingRefLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        bookingRefLabel.textColor = .darkGray
        bookingRefLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(refValueLabel)
        refValueLabel.text = "EK123456789"
        refValueLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        refValueLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        refValueLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(flightInfoLabel)
        flightInfoLabel.text = "Emirates EK005\nDubai → London\nDeparture: Dec 25, 2025 at 08:00 AM"
        flightInfoLabel.font = UIFont.systemFont(ofSize: 16)
        flightInfoLabel.textColor = .darkGray
        flightInfoLabel.numberOfLines = 3
        flightInfoLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(statusLabel)
        statusLabel.text = "Status: Confirmed ✓"
        statusLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        statusLabel.textColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        statusLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(passengerLabel)
        passengerLabel.text = "Passenger: John Smith\nSeat: 12A (Economy)\nMeal: Vegetarian"
        passengerLabel.font = UIFont.systemFont(ofSize: 14)
        passengerLabel.textColor = .darkGray
        passengerLabel.numberOfLines = 3
        passengerLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(modifyBookingButton)
        modifyBookingButton.setTitle("Modify Booking", for: .normal)
        modifyBookingButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        modifyBookingButton.setTitleColor(.white, for: .normal)
        modifyBookingButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        modifyBookingButton.layer.cornerRadius = 12
        modifyBookingButton.translatesAutoresizingMaskIntoConstraints = false
        modifyBookingButton.accessibilityIdentifier = "modifyBookingButton"
        modifyBookingButton.addTarget(self, action: #selector(modifyTapped), for: .touchUpInside)

        view.addSubview(addExtrasButton)
        addExtrasButton.setTitle("Add Extras (Baggage/Meal)", for: .normal)
        addExtrasButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        addExtrasButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        addExtrasButton.backgroundColor = .white
        addExtrasButton.layer.cornerRadius = 12
        addExtrasButton.layer.borderWidth = 2
        addExtrasButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        addExtrasButton.translatesAutoresizingMaskIntoConstraints = false
        addExtrasButton.accessibilityIdentifier = "addExtrasButton"
        addExtrasButton.addTarget(self, action: #selector(extrasTapped), for: .touchUpInside)

        view.addSubview(downloadTicketButton)
        downloadTicketButton.setTitle("Download E-Ticket", for: .normal)
        downloadTicketButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        downloadTicketButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        downloadTicketButton.backgroundColor = .white
        downloadTicketButton.layer.cornerRadius = 12
        downloadTicketButton.layer.borderWidth = 2
        downloadTicketButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        downloadTicketButton.translatesAutoresizingMaskIntoConstraints = false
        downloadTicketButton.accessibilityIdentifier = "downloadTicketButton"
        downloadTicketButton.addTarget(self, action: #selector(downloadTapped), for: .touchUpInside)

        view.addSubview(cancelBookingButton)
        cancelBookingButton.setTitle("Cancel Booking", for: .normal)
        cancelBookingButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        cancelBookingButton.setTitleColor(.systemRed, for: .normal)
        cancelBookingButton.backgroundColor = .white
        cancelBookingButton.layer.cornerRadius = 12
        cancelBookingButton.layer.borderWidth = 2
        cancelBookingButton.layer.borderColor = UIColor.systemRed.cgColor
        cancelBookingButton.translatesAutoresizingMaskIntoConstraints = false
        cancelBookingButton.accessibilityIdentifier = "cancelBookingButton"
        cancelBookingButton.addTarget(self, action: #selector(cancelTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            bookingRefLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            bookingRefLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            refValueLabel.topAnchor.constraint(equalTo: bookingRefLabel.bottomAnchor, constant: 4),
            refValueLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            flightInfoLabel.topAnchor.constraint(equalTo: refValueLabel.bottomAnchor, constant: 20),
            flightInfoLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flightInfoLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            statusLabel.topAnchor.constraint(equalTo: flightInfoLabel.bottomAnchor, constant: 16),
            statusLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            passengerLabel.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 16),
            passengerLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            passengerLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            modifyBookingButton.topAnchor.constraint(equalTo: passengerLabel.bottomAnchor, constant: 32),
            modifyBookingButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            modifyBookingButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            modifyBookingButton.heightAnchor.constraint(equalToConstant: 55),

            addExtrasButton.topAnchor.constraint(equalTo: modifyBookingButton.bottomAnchor, constant: 12),
            addExtrasButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            addExtrasButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            addExtrasButton.heightAnchor.constraint(equalToConstant: 55),

            downloadTicketButton.topAnchor.constraint(equalTo: addExtrasButton.bottomAnchor, constant: 12),
            downloadTicketButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            downloadTicketButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            downloadTicketButton.heightAnchor.constraint(equalToConstant: 55),

            cancelBookingButton.topAnchor.constraint(equalTo: downloadTicketButton.bottomAnchor, constant: 12),
            cancelBookingButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            cancelBookingButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            cancelBookingButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func modifyTapped() {
        print("👆 [BookingManagementVC] Modify booking tapped")
        navigationController?.pushViewController(ModifyBookingViewController(), animated: true)
    }

    @objc private func extrasTapped() {
        print("👆 [BookingManagementVC] Add extras tapped")
        // Show extras options
    }

    @objc private func downloadTapped() {
        print("👆 [BookingManagementVC] Download ticket tapped")
        // Download e-ticket
    }

    @objc private func cancelTapped() {
        print("👆 [BookingManagementVC] Cancel booking tapped")
        let alert = UIAlertController(title: "Cancel Booking?", message: "Are you sure you want to cancel this booking?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "No", style: .cancel))
        alert.addAction(UIAlertAction(title: "Yes, Cancel", style: .destructive))
        present(alert, animated: true)
    }
}
