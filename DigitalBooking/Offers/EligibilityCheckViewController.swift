import UIKit

class EligibilityCheckViewController: UIViewController {

    private let titleLabel = UILabel()
    private let instructionLabel = UILabel()
    private let membershipField = UITextField()
    private let bookingCountField = UITextField()
    private let loyaltyTierLabel = UILabel()
    private let tierSegmentedControl = UISegmentedControl(items: ["Silver", "Gold", "Platinum"])
    private let checkButton = UIButton(type: .system)
    private let skipButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Eligibility Check"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Check Your Eligibility"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(instructionLabel)
        instructionLabel.text = "Please provide your details to verify eligibility for this special offer."
        instructionLabel.font = UIFont.systemFont(ofSize: 14)
        instructionLabel.textColor = .darkGray
        instructionLabel.numberOfLines = 2
        instructionLabel.textAlignment = .center
        instructionLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(membershipField)
        membershipField.placeholder = "Membership ID"
        membershipField.backgroundColor = .white
        membershipField.borderStyle = .none
        membershipField.layer.cornerRadius = 10
        membershipField.layer.borderWidth = 1
        membershipField.layer.borderColor = UIColor.lightGray.cgColor
        membershipField.font = UIFont.systemFont(ofSize: 16)
        membershipField.translatesAutoresizingMaskIntoConstraints = false
        membershipField.accessibilityIdentifier = "membershipIdField"
        let membershipPadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        membershipField.leftView = membershipPadding
        membershipField.leftViewMode = .always

        view.addSubview(bookingCountField)
        bookingCountField.placeholder = "Previous Bookings Count"
        bookingCountField.backgroundColor = .white
        bookingCountField.borderStyle = .none
        bookingCountField.layer.cornerRadius = 10
        bookingCountField.layer.borderWidth = 1
        bookingCountField.layer.borderColor = UIColor.lightGray.cgColor
        bookingCountField.font = UIFont.systemFont(ofSize: 16)
        bookingCountField.keyboardType = .numberPad
        bookingCountField.translatesAutoresizingMaskIntoConstraints = false
        bookingCountField.accessibilityIdentifier = "bookingCountField"
        let bookingPadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        bookingCountField.leftView = bookingPadding
        bookingCountField.leftViewMode = .always

        view.addSubview(loyaltyTierLabel)
        loyaltyTierLabel.text = "Loyalty Tier"
        loyaltyTierLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        loyaltyTierLabel.textColor = .darkGray
        loyaltyTierLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(tierSegmentedControl)
        tierSegmentedControl.selectedSegmentIndex = 0
        tierSegmentedControl.translatesAutoresizingMaskIntoConstraints = false
        tierSegmentedControl.accessibilityIdentifier = "loyaltyTierSegment"

        view.addSubview(checkButton)
        checkButton.setTitle("Verify Eligibility", for: .normal)
        checkButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        checkButton.setTitleColor(.white, for: .normal)
        checkButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        checkButton.layer.cornerRadius = 12
        checkButton.translatesAutoresizingMaskIntoConstraints = false
        checkButton.accessibilityIdentifier = "verifyEligibilityButton"
        checkButton.addTarget(self, action: #selector(checkTapped), for: .touchUpInside)

        view.addSubview(skipButton)
        skipButton.setTitle("Skip Verification", for: .normal)
        skipButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        skipButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        skipButton.backgroundColor = .white
        skipButton.layer.cornerRadius = 12
        skipButton.layer.borderWidth = 2
        skipButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        skipButton.translatesAutoresizingMaskIntoConstraints = false
        skipButton.accessibilityIdentifier = "skipVerificationButton"
        skipButton.addTarget(self, action: #selector(skipTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            instructionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            instructionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            instructionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            membershipField.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 32),
            membershipField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            membershipField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            membershipField.heightAnchor.constraint(equalToConstant: 50),

            bookingCountField.topAnchor.constraint(equalTo: membershipField.bottomAnchor, constant: 16),
            bookingCountField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            bookingCountField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            bookingCountField.heightAnchor.constraint(equalToConstant: 50),

            loyaltyTierLabel.topAnchor.constraint(equalTo: bookingCountField.bottomAnchor, constant: 24),
            loyaltyTierLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            tierSegmentedControl.topAnchor.constraint(equalTo: loyaltyTierLabel.bottomAnchor, constant: 12),
            tierSegmentedControl.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tierSegmentedControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tierSegmentedControl.heightAnchor.constraint(equalToConstant: 40),

            checkButton.topAnchor.constraint(equalTo: tierSegmentedControl.bottomAnchor, constant: 32),
            checkButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            checkButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            checkButton.heightAnchor.constraint(equalToConstant: 55),

            skipButton.topAnchor.constraint(equalTo: checkButton.bottomAnchor, constant: 12),
            skipButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            skipButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            skipButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func checkTapped() {
        print("👆 [EligibilityCheckVC] Verify eligibility tapped")
        navigationController?.pushViewController(OfferConfirmationViewController(), animated: true)
    }

    @objc private func skipTapped() {
        print("👆 [EligibilityCheckVC] Skip verification tapped")
        navigationController?.pushViewController(OfferConfirmationViewController(), animated: true)
    }
}
