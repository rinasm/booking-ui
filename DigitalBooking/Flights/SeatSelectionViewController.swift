import UIKit

class SeatSelectionViewController: UIViewController {

    private let titleLabel = UILabel()
    private let seatMapLabel = UILabel()
    private let seat1Button = UIButton(type: .system)
    private let seat2Button = UIButton(type: .system)
    private let seat3Button = UIButton(type: .system)
    private let seat4Button = UIButton(type: .system)
    private let seat5Button = UIButton(type: .system)
    private let seat6Button = UIButton(type: .system)
    private let priceLabel = UILabel()
    private let confirmButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Seat Selection"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Select Your Seat"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(seatMapLabel)
        seatMapLabel.text = "Economy Class"
        seatMapLabel.font = UIFont.systemFont(ofSize: 16)
        seatMapLabel.textColor = .darkGray
        seatMapLabel.textAlignment = .center
        seatMapLabel.translatesAutoresizingMaskIntoConstraints = false

        // Seat buttons - Row 1
        view.addSubview(seat1Button)
        seat1Button.setTitle("1A", for: .normal)
        seat1Button.backgroundColor = .white
        seat1Button.setTitleColor(.darkGray, for: .normal)
        seat1Button.layer.cornerRadius = 8
        seat1Button.layer.borderWidth = 1
        seat1Button.layer.borderColor = UIColor.lightGray.cgColor
        seat1Button.translatesAutoresizingMaskIntoConstraints = false
        seat1Button.accessibilityIdentifier = "seat1AButton"
        seat1Button.addTarget(self, action: #selector(seatTapped), for: .touchUpInside)

        view.addSubview(seat2Button)
        seat2Button.setTitle("1B", for: .normal)
        seat2Button.backgroundColor = .white
        seat2Button.setTitleColor(.darkGray, for: .normal)
        seat2Button.layer.cornerRadius = 8
        seat2Button.layer.borderWidth = 1
        seat2Button.layer.borderColor = UIColor.lightGray.cgColor
        seat2Button.translatesAutoresizingMaskIntoConstraints = false
        seat2Button.accessibilityIdentifier = "seat1BButton"
        seat2Button.addTarget(self, action: #selector(seatTapped), for: .touchUpInside)

        view.addSubview(seat3Button)
        seat3Button.setTitle("1C", for: .normal)
        seat3Button.backgroundColor = .white
        seat3Button.setTitleColor(.darkGray, for: .normal)
        seat3Button.layer.cornerRadius = 8
        seat3Button.layer.borderWidth = 1
        seat3Button.layer.borderColor = UIColor.lightGray.cgColor
        seat3Button.translatesAutoresizingMaskIntoConstraints = false
        seat3Button.accessibilityIdentifier = "seat1CButton"
        seat3Button.addTarget(self, action: #selector(seatTapped), for: .touchUpInside)

        // Seat buttons - Row 2
        view.addSubview(seat4Button)
        seat4Button.setTitle("2A", for: .normal)
        seat4Button.backgroundColor = .white
        seat4Button.setTitleColor(.darkGray, for: .normal)
        seat4Button.layer.cornerRadius = 8
        seat4Button.layer.borderWidth = 1
        seat4Button.layer.borderColor = UIColor.lightGray.cgColor
        seat4Button.translatesAutoresizingMaskIntoConstraints = false
        seat4Button.accessibilityIdentifier = "seat2AButton"
        seat4Button.addTarget(self, action: #selector(seatTapped), for: .touchUpInside)

        view.addSubview(seat5Button)
        seat5Button.setTitle("2B", for: .normal)
        seat5Button.backgroundColor = .white
        seat5Button.setTitleColor(.darkGray, for: .normal)
        seat5Button.layer.cornerRadius = 8
        seat5Button.layer.borderWidth = 1
        seat5Button.layer.borderColor = UIColor.lightGray.cgColor
        seat5Button.translatesAutoresizingMaskIntoConstraints = false
        seat5Button.accessibilityIdentifier = "seat2BButton"
        seat5Button.addTarget(self, action: #selector(seatTapped), for: .touchUpInside)

        view.addSubview(seat6Button)
        seat6Button.setTitle("2C", for: .normal)
        seat6Button.backgroundColor = .white
        seat6Button.setTitleColor(.darkGray, for: .normal)
        seat6Button.layer.cornerRadius = 8
        seat6Button.layer.borderWidth = 1
        seat6Button.layer.borderColor = UIColor.lightGray.cgColor
        seat6Button.translatesAutoresizingMaskIntoConstraints = false
        seat6Button.accessibilityIdentifier = "seat2CButton"
        seat6Button.addTarget(self, action: #selector(seatTapped), for: .touchUpInside)

        view.addSubview(priceLabel)
        priceLabel.text = "Seat: $0"
        priceLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        priceLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        priceLabel.textAlignment = .center
        priceLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(confirmButton)
        confirmButton.setTitle("Confirm Seat", for: .normal)
        confirmButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        confirmButton.setTitleColor(.white, for: .normal)
        confirmButton.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        confirmButton.layer.cornerRadius = 12
        confirmButton.translatesAutoresizingMaskIntoConstraints = false
        confirmButton.accessibilityIdentifier = "confirmSeatButton"
        confirmButton.addTarget(self, action: #selector(confirmTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            seatMapLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            seatMapLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            seatMapLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            // Row 1
            seat1Button.topAnchor.constraint(equalTo: seatMapLabel.bottomAnchor, constant: 40),
            seat1Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            seat1Button.widthAnchor.constraint(equalToConstant: 70),
            seat1Button.heightAnchor.constraint(equalToConstant: 70),

            seat2Button.topAnchor.constraint(equalTo: seatMapLabel.bottomAnchor, constant: 40),
            seat2Button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            seat2Button.widthAnchor.constraint(equalToConstant: 70),
            seat2Button.heightAnchor.constraint(equalToConstant: 70),

            seat3Button.topAnchor.constraint(equalTo: seatMapLabel.bottomAnchor, constant: 40),
            seat3Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            seat3Button.widthAnchor.constraint(equalToConstant: 70),
            seat3Button.heightAnchor.constraint(equalToConstant: 70),

            // Row 2
            seat4Button.topAnchor.constraint(equalTo: seat1Button.bottomAnchor, constant: 16),
            seat4Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            seat4Button.widthAnchor.constraint(equalToConstant: 70),
            seat4Button.heightAnchor.constraint(equalToConstant: 70),

            seat5Button.topAnchor.constraint(equalTo: seat2Button.bottomAnchor, constant: 16),
            seat5Button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            seat5Button.widthAnchor.constraint(equalToConstant: 70),
            seat5Button.heightAnchor.constraint(equalToConstant: 70),

            seat6Button.topAnchor.constraint(equalTo: seat3Button.bottomAnchor, constant: 16),
            seat6Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            seat6Button.widthAnchor.constraint(equalToConstant: 70),
            seat6Button.heightAnchor.constraint(equalToConstant: 70),

            priceLabel.topAnchor.constraint(equalTo: seat4Button.bottomAnchor, constant: 30),
            priceLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            priceLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            confirmButton.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 24),
            confirmButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            confirmButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            confirmButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func seatTapped(_ sender: UIButton) {
        print("👆 [SeatSelectionVC] Seat tapped: \(sender.titleLabel?.text ?? "")")
        priceLabel.text = "Seat: $20"
        // Highlight selected seat
        seat1Button.backgroundColor = .white
        seat2Button.backgroundColor = .white
        seat3Button.backgroundColor = .white
        seat4Button.backgroundColor = .white
        seat5Button.backgroundColor = .white
        seat6Button.backgroundColor = .white
        sender.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 0.2)
    }

    @objc private func confirmTapped() {
        print("👆 [SeatSelectionVC] Confirm seat tapped")
        let alert = UIAlertController(title: "Seat Confirmed!", message: "Your seat has been selected", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        })
        present(alert, animated: true)
    }
}
