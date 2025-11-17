import UIKit

class OffersViewController: UIViewController {

    private let titleLabel = UILabel()
    private let offer1Button = UIButton(type: .system)
    private let offer2Button = UIButton(type: .system)
    private let offer3Button = UIButton(type: .system)
    private let promoLabel = UILabel()
    private let promoCodeField = UITextField()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Offers"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Special Offers 🎁"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(offer1Button)
        offer1Button.setTitle("Summer Sale - 30% OFF", for: .normal)
        offer1Button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        offer1Button.setTitleColor(.white, for: .normal)
        offer1Button.backgroundColor = UIColor(red: 0.9, green: 0.4, blue: 0.2, alpha: 1.0)
        offer1Button.layer.cornerRadius = 12
        offer1Button.translatesAutoresizingMaskIntoConstraints = false
        offer1Button.accessibilityIdentifier = "summerSaleOfferButton"
        offer1Button.addTarget(self, action: #selector(offerTapped), for: .touchUpInside)

        view.addSubview(offer2Button)
        offer2Button.setTitle("Early Bird - 20% OFF", for: .normal)
        offer2Button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        offer2Button.setTitleColor(.white, for: .normal)
        offer2Button.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        offer2Button.layer.cornerRadius = 12
        offer2Button.translatesAutoresizingMaskIntoConstraints = false
        offer2Button.accessibilityIdentifier = "earlyBirdOfferButton"
        offer2Button.addTarget(self, action: #selector(offerTapped), for: .touchUpInside)

        view.addSubview(offer3Button)
        offer3Button.setTitle("Weekend Special - 15% OFF", for: .normal)
        offer3Button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        offer3Button.setTitleColor(.white, for: .normal)
        offer3Button.backgroundColor = UIColor(red: 0.6, green: 0.2, blue: 0.8, alpha: 1.0)
        offer3Button.layer.cornerRadius = 12
        offer3Button.translatesAutoresizingMaskIntoConstraints = false
        offer3Button.accessibilityIdentifier = "weekendOfferButton"
        offer3Button.addTarget(self, action: #selector(offerTapped), for: .touchUpInside)

        view.addSubview(promoLabel)
        promoLabel.text = "Have a Promo Code?"
        promoLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        promoLabel.textColor = .darkGray
        promoLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(promoCodeField)
        promoCodeField.placeholder = "Enter promo code"
        promoCodeField.backgroundColor = .white
        promoCodeField.borderStyle = .none
        promoCodeField.layer.cornerRadius = 10
        promoCodeField.layer.borderWidth = 1
        promoCodeField.layer.borderColor = UIColor.lightGray.cgColor
        promoCodeField.font = UIFont.systemFont(ofSize: 16)
        promoCodeField.autocapitalizationType = .allCharacters
        promoCodeField.translatesAutoresizingMaskIntoConstraints = false
        promoCodeField.accessibilityIdentifier = "promoCodeField"
        let padding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        promoCodeField.leftView = padding
        promoCodeField.leftViewMode = .always

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            offer1Button.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            offer1Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            offer1Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            offer1Button.heightAnchor.constraint(equalToConstant: 60),

            offer2Button.topAnchor.constraint(equalTo: offer1Button.bottomAnchor, constant: 16),
            offer2Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            offer2Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            offer2Button.heightAnchor.constraint(equalToConstant: 60),

            offer3Button.topAnchor.constraint(equalTo: offer2Button.bottomAnchor, constant: 16),
            offer3Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            offer3Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            offer3Button.heightAnchor.constraint(equalToConstant: 60),

            promoLabel.topAnchor.constraint(equalTo: offer3Button.bottomAnchor, constant: 32),
            promoLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            promoCodeField.topAnchor.constraint(equalTo: promoLabel.bottomAnchor, constant: 12),
            promoCodeField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            promoCodeField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            promoCodeField.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc private func offerTapped() {
        print("👆 [OffersVC] Offer tapped")
        navigationController?.pushViewController(OfferDetailsViewController(), animated: true)
    }
}
