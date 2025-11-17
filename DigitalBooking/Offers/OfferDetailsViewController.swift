import UIKit

class OfferDetailsViewController: UIViewController {

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let termsLabel = UILabel()
    private let discountLabel = UILabel()
    private let validityLabel = UILabel()
    private let checkEligibilityButton = UIButton(type: .system)
    private let termsButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Offer Details"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Summer Sale Special"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(discountLabel)
        discountLabel.text = "30% OFF"
        discountLabel.font = UIFont.systemFont(ofSize: 48, weight: .heavy)
        discountLabel.textColor = UIColor(red: 0.9, green: 0.4, blue: 0.2, alpha: 1.0)
        discountLabel.textAlignment = .center
        discountLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(descriptionLabel)
        descriptionLabel.text = "Book your summer getaway and enjoy massive savings on flights to all destinations!"
        descriptionLabel.font = UIFont.systemFont(ofSize: 16)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.numberOfLines = 3
        descriptionLabel.textAlignment = .center
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(validityLabel)
        validityLabel.text = "Valid until: Dec 31, 2025"
        validityLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        validityLabel.textColor = .systemRed
        validityLabel.textAlignment = .center
        validityLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(termsLabel)
        termsLabel.text = "Terms & Conditions Apply"
        termsLabel.font = UIFont.systemFont(ofSize: 14)
        termsLabel.textColor = .gray
        termsLabel.textAlignment = .center
        termsLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(termsButton)
        termsButton.setTitle("View Full Terms", for: .normal)
        termsButton.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        termsButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        termsButton.backgroundColor = .white
        termsButton.layer.cornerRadius = 8
        termsButton.layer.borderWidth = 1
        termsButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        termsButton.translatesAutoresizingMaskIntoConstraints = false
        termsButton.accessibilityIdentifier = "viewTermsButton"
        termsButton.addTarget(self, action: #selector(termsTapped), for: .touchUpInside)

        view.addSubview(checkEligibilityButton)
        checkEligibilityButton.setTitle("Check Eligibility", for: .normal)
        checkEligibilityButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        checkEligibilityButton.setTitleColor(.white, for: .normal)
        checkEligibilityButton.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        checkEligibilityButton.layer.cornerRadius = 12
        checkEligibilityButton.translatesAutoresizingMaskIntoConstraints = false
        checkEligibilityButton.accessibilityIdentifier = "checkEligibilityButton"
        checkEligibilityButton.addTarget(self, action: #selector(checkEligibilityTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            discountLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            discountLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            discountLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            descriptionLabel.topAnchor.constraint(equalTo: discountLabel.bottomAnchor, constant: 20),
            descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            validityLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 24),
            validityLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            validityLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            termsLabel.topAnchor.constraint(equalTo: validityLabel.bottomAnchor, constant: 32),
            termsLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            termsLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            termsButton.topAnchor.constraint(equalTo: termsLabel.bottomAnchor, constant: 12),
            termsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            termsButton.widthAnchor.constraint(equalToConstant: 180),
            termsButton.heightAnchor.constraint(equalToConstant: 44),

            checkEligibilityButton.topAnchor.constraint(equalTo: termsButton.bottomAnchor, constant: 32),
            checkEligibilityButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            checkEligibilityButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            checkEligibilityButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func termsTapped() {
        print("👆 [OfferDetailsVC] Terms button tapped")
        // Show terms popup or sheet
    }

    @objc private func checkEligibilityTapped() {
        print("👆 [OfferDetailsVC] Check eligibility tapped")
        navigationController?.pushViewController(EligibilityCheckViewController(), animated: true)
    }
}
