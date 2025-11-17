import UIKit

class OfferConfirmationViewController: UIViewController {

    private let iconLabel = UILabel()
    private let titleLabel = UILabel()
    private let messageLabel = UILabel()
    private let offerCodeLabel = UILabel()
    private let codeValueLabel = UILabel()
    private let instructionsLabel = UILabel()
    private let copyCodeButton = UIButton(type: .system)
    private let applyNowButton = UIButton(type: .system)
    private let backToOffersButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Offer Confirmed"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(iconLabel)
        iconLabel.text = "✅"
        iconLabel.font = UIFont.systemFont(ofSize: 80)
        iconLabel.textAlignment = .center
        iconLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(titleLabel)
        titleLabel.text = "Congratulations!"
        titleLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(messageLabel)
        messageLabel.text = "You're eligible for this exclusive offer!"
        messageLabel.font = UIFont.systemFont(ofSize: 18)
        messageLabel.textColor = .darkGray
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 2
        messageLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(offerCodeLabel)
        offerCodeLabel.text = "Your Offer Code:"
        offerCodeLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        offerCodeLabel.textColor = .darkGray
        offerCodeLabel.textAlignment = .center
        offerCodeLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(codeValueLabel)
        codeValueLabel.text = "SUMMER30"
        codeValueLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        codeValueLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        codeValueLabel.textAlignment = .center
        codeValueLabel.backgroundColor = .white
        codeValueLabel.layer.cornerRadius = 12
        codeValueLabel.layer.borderWidth = 2
        codeValueLabel.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        codeValueLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(instructionsLabel)
        instructionsLabel.text = "Copy this code and apply it at checkout to get your discount!"
        instructionsLabel.font = UIFont.systemFont(ofSize: 14)
        instructionsLabel.textColor = .gray
        instructionsLabel.textAlignment = .center
        instructionsLabel.numberOfLines = 2
        instructionsLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(copyCodeButton)
        copyCodeButton.setTitle("Copy Code", for: .normal)
        copyCodeButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        copyCodeButton.setTitleColor(.white, for: .normal)
        copyCodeButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        copyCodeButton.layer.cornerRadius = 12
        copyCodeButton.translatesAutoresizingMaskIntoConstraints = false
        copyCodeButton.accessibilityIdentifier = "copyOfferCodeButton"
        copyCodeButton.addTarget(self, action: #selector(copyCodeTapped), for: .touchUpInside)

        view.addSubview(applyNowButton)
        applyNowButton.setTitle("Apply to Booking", for: .normal)
        applyNowButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        applyNowButton.setTitleColor(.white, for: .normal)
        applyNowButton.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        applyNowButton.layer.cornerRadius = 12
        applyNowButton.translatesAutoresizingMaskIntoConstraints = false
        applyNowButton.accessibilityIdentifier = "applyToBookingButton"
        applyNowButton.addTarget(self, action: #selector(applyNowTapped), for: .touchUpInside)

        view.addSubview(backToOffersButton)
        backToOffersButton.setTitle("Back to Offers", for: .normal)
        backToOffersButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        backToOffersButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        backToOffersButton.backgroundColor = .white
        backToOffersButton.layer.cornerRadius = 12
        backToOffersButton.layer.borderWidth = 2
        backToOffersButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        backToOffersButton.translatesAutoresizingMaskIntoConstraints = false
        backToOffersButton.accessibilityIdentifier = "backToOffersButton"
        backToOffersButton.addTarget(self, action: #selector(backToOffersTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            iconLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            iconLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            iconLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            titleLabel.topAnchor.constraint(equalTo: iconLabel.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            messageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            messageLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            messageLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            offerCodeLabel.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 32),
            offerCodeLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            offerCodeLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            codeValueLabel.topAnchor.constraint(equalTo: offerCodeLabel.bottomAnchor, constant: 12),
            codeValueLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            codeValueLabel.widthAnchor.constraint(equalToConstant: 200),
            codeValueLabel.heightAnchor.constraint(equalToConstant: 60),

            instructionsLabel.topAnchor.constraint(equalTo: codeValueLabel.bottomAnchor, constant: 16),
            instructionsLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            instructionsLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            copyCodeButton.topAnchor.constraint(equalTo: instructionsLabel.bottomAnchor, constant: 24),
            copyCodeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            copyCodeButton.widthAnchor.constraint(equalToConstant: 160),
            copyCodeButton.heightAnchor.constraint(equalToConstant: 44),

            applyNowButton.topAnchor.constraint(equalTo: copyCodeButton.bottomAnchor, constant: 20),
            applyNowButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            applyNowButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            applyNowButton.heightAnchor.constraint(equalToConstant: 55),

            backToOffersButton.topAnchor.constraint(equalTo: applyNowButton.bottomAnchor, constant: 12),
            backToOffersButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            backToOffersButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            backToOffersButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func copyCodeTapped() {
        print("👆 [OfferConfirmationVC] Copy code tapped")
        UIPasteboard.general.string = "SUMMER30"
        // Show brief confirmation
        let alert = UIAlertController(title: "Copied!", message: "Offer code copied to clipboard", preferredStyle: .alert)
        present(alert, animated: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            self?.dismiss(animated: true)
        }
    }

    @objc private func applyNowTapped() {
        print("👆 [OfferConfirmationVC] Apply to booking tapped")
        // Navigate to booking flow
    }

    @objc private func backToOffersTapped() {
        print("👆 [OfferConfirmationVC] Back to offers tapped")
        navigationController?.popToRootViewController(animated: true)
    }
}
