import UIKit

class BookingSummaryViewController: UIViewController {

    private let titleLabel = UILabel()
    private let flightLabel = UILabel()
    private let passengerLabel = UILabel()
    private let nameField = UITextField()
    private let emailField = UITextField()
    private let priceLabel = UILabel()
    private let confirmButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Booking Summary"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Booking Summary"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(flightLabel)
        flightLabel.text = "Dubai - Emirates\n08:00 AM Departure"
        flightLabel.font = UIFont.systemFont(ofSize: 16)
        flightLabel.textColor = .darkGray
        flightLabel.numberOfLines = 2
        flightLabel.textAlignment = .center
        flightLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(passengerLabel)
        passengerLabel.text = "Passenger Information"
        passengerLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        passengerLabel.textColor = .darkGray
        passengerLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(nameField)
        nameField.placeholder = "Full Name"
        nameField.backgroundColor = .white
        nameField.borderStyle = .none
        nameField.layer.cornerRadius = 10
        nameField.layer.borderWidth = 1
        nameField.layer.borderColor = UIColor.lightGray.cgColor
        nameField.font = UIFont.systemFont(ofSize: 16)
        nameField.autocapitalizationType = .words
        nameField.translatesAutoresizingMaskIntoConstraints = false
        nameField.accessibilityIdentifier = "passengerNameField"
        let namePadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        nameField.leftView = namePadding
        nameField.leftViewMode = .always

        view.addSubview(emailField)
        emailField.placeholder = "Email Address"
        emailField.backgroundColor = .white
        emailField.borderStyle = .none
        emailField.layer.cornerRadius = 10
        emailField.layer.borderWidth = 1
        emailField.layer.borderColor = UIColor.lightGray.cgColor
        emailField.font = UIFont.systemFont(ofSize: 16)
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none
        emailField.translatesAutoresizingMaskIntoConstraints = false
        emailField.accessibilityIdentifier = "passengerEmailField"
        let emailPadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        emailField.leftView = emailPadding
        emailField.leftViewMode = .always

        view.addSubview(priceLabel)
        priceLabel.text = "Total: $450"
        priceLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        priceLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        priceLabel.textAlignment = .center
        priceLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(confirmButton)
        confirmButton.setTitle("Confirm Booking", for: .normal)
        confirmButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        confirmButton.setTitleColor(.white, for: .normal)
        confirmButton.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        confirmButton.layer.cornerRadius = 12
        confirmButton.translatesAutoresizingMaskIntoConstraints = false
        confirmButton.accessibilityIdentifier = "confirmBookingButton"
        confirmButton.addTarget(self, action: #selector(confirmTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            flightLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            flightLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flightLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            passengerLabel.topAnchor.constraint(equalTo: flightLabel.bottomAnchor, constant: 30),
            passengerLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            nameField.topAnchor.constraint(equalTo: passengerLabel.bottomAnchor, constant: 12),
            nameField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            nameField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            nameField.heightAnchor.constraint(equalToConstant: 50),

            emailField.topAnchor.constraint(equalTo: nameField.bottomAnchor, constant: 12),
            emailField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            emailField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            emailField.heightAnchor.constraint(equalToConstant: 50),

            priceLabel.topAnchor.constraint(equalTo: emailField.bottomAnchor, constant: 30),
            priceLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            priceLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            confirmButton.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 24),
            confirmButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            confirmButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            confirmButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func confirmTapped() {
        print("👆 [BookingSummaryVC] Confirm booking tapped")
        let alert = UIAlertController(title: "Success!", message: "Your booking has been confirmed", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
