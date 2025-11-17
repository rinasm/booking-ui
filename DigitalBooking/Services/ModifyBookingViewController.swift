import UIKit

class ModifyBookingViewController: UIViewController {

    private let titleLabel = UILabel()
    private let instructionLabel = UILabel()
    private let changeFlightButton = UIButton(type: .system)
    private let changeSeatButton = UIButton(type: .system)
    private let changeDateButton = UIButton(type: .system)
    private let updatePassengerButton = UIButton(type: .system)
    private let newDateField = UITextField()
    private let newSeatField = UITextField()
    private let remarksField = UITextField()
    private let feeLabel = UILabel()
    private let saveChangesButton = UIButton(type: .system)
    private let discardButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Modify Booking"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Modify Your Booking"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(instructionLabel)
        instructionLabel.text = "Select what you'd like to modify:"
        instructionLabel.font = UIFont.systemFont(ofSize: 14)
        instructionLabel.textColor = .darkGray
        instructionLabel.textAlignment = .center
        instructionLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(changeFlightButton)
        changeFlightButton.setTitle("Change Flight", for: .normal)
        changeFlightButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        changeFlightButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        changeFlightButton.backgroundColor = .white
        changeFlightButton.layer.cornerRadius = 10
        changeFlightButton.layer.borderWidth = 2
        changeFlightButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        changeFlightButton.translatesAutoresizingMaskIntoConstraints = false
        changeFlightButton.accessibilityIdentifier = "changeFlightButton"
        changeFlightButton.addTarget(self, action: #selector(changeFlightTapped), for: .touchUpInside)

        view.addSubview(changeDateButton)
        changeDateButton.setTitle("Change Date", for: .normal)
        changeDateButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        changeDateButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        changeDateButton.backgroundColor = .white
        changeDateButton.layer.cornerRadius = 10
        changeDateButton.layer.borderWidth = 2
        changeDateButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        changeDateButton.translatesAutoresizingMaskIntoConstraints = false
        changeDateButton.accessibilityIdentifier = "changeDateButton"
        changeDateButton.addTarget(self, action: #selector(changeDateTapped), for: .touchUpInside)

        view.addSubview(newDateField)
        newDateField.placeholder = "New Date (DD/MM/YYYY)"
        newDateField.backgroundColor = .white
        newDateField.borderStyle = .none
        newDateField.layer.cornerRadius = 10
        newDateField.layer.borderWidth = 1
        newDateField.layer.borderColor = UIColor.lightGray.cgColor
        newDateField.font = UIFont.systemFont(ofSize: 16)
        newDateField.translatesAutoresizingMaskIntoConstraints = false
        newDateField.accessibilityIdentifier = "newDateField"
        let datePadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        newDateField.leftView = datePadding
        newDateField.leftViewMode = .always

        view.addSubview(changeSeatButton)
        changeSeatButton.setTitle("Change Seat", for: .normal)
        changeSeatButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        changeSeatButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        changeSeatButton.backgroundColor = .white
        changeSeatButton.layer.cornerRadius = 10
        changeSeatButton.layer.borderWidth = 2
        changeSeatButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        changeSeatButton.translatesAutoresizingMaskIntoConstraints = false
        changeSeatButton.accessibilityIdentifier = "changeSeatButton"
        changeSeatButton.addTarget(self, action: #selector(changeSeatTapped), for: .touchUpInside)

        view.addSubview(newSeatField)
        newSeatField.placeholder = "New Seat Number"
        newSeatField.backgroundColor = .white
        newSeatField.borderStyle = .none
        newSeatField.layer.cornerRadius = 10
        newSeatField.layer.borderWidth = 1
        newSeatField.layer.borderColor = UIColor.lightGray.cgColor
        newSeatField.font = UIFont.systemFont(ofSize: 16)
        newSeatField.translatesAutoresizingMaskIntoConstraints = false
        newSeatField.accessibilityIdentifier = "newSeatField"
        let seatPadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        newSeatField.leftView = seatPadding
        newSeatField.leftViewMode = .always

        view.addSubview(remarksField)
        remarksField.placeholder = "Additional Remarks (Optional)"
        remarksField.backgroundColor = .white
        remarksField.borderStyle = .none
        remarksField.layer.cornerRadius = 10
        remarksField.layer.borderWidth = 1
        remarksField.layer.borderColor = UIColor.lightGray.cgColor
        remarksField.font = UIFont.systemFont(ofSize: 16)
        remarksField.translatesAutoresizingMaskIntoConstraints = false
        remarksField.accessibilityIdentifier = "remarksField"
        let remarksPadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        remarksField.leftView = remarksPadding
        remarksField.leftViewMode = .always

        view.addSubview(feeLabel)
        feeLabel.text = "Modification Fee: $50"
        feeLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        feeLabel.textColor = .systemRed
        feeLabel.textAlignment = .center
        feeLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(saveChangesButton)
        saveChangesButton.setTitle("Save Changes", for: .normal)
        saveChangesButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        saveChangesButton.setTitleColor(.white, for: .normal)
        saveChangesButton.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.3, alpha: 1.0)
        saveChangesButton.layer.cornerRadius = 12
        saveChangesButton.translatesAutoresizingMaskIntoConstraints = false
        saveChangesButton.accessibilityIdentifier = "saveChangesButton"
        saveChangesButton.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)

        view.addSubview(discardButton)
        discardButton.setTitle("Discard Changes", for: .normal)
        discardButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        discardButton.setTitleColor(.systemRed, for: .normal)
        discardButton.backgroundColor = .white
        discardButton.layer.cornerRadius = 12
        discardButton.layer.borderWidth = 2
        discardButton.layer.borderColor = UIColor.systemRed.cgColor
        discardButton.translatesAutoresizingMaskIntoConstraints = false
        discardButton.accessibilityIdentifier = "discardChangesButton"
        discardButton.addTarget(self, action: #selector(discardTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            instructionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            instructionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            instructionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            changeFlightButton.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 24),
            changeFlightButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            changeFlightButton.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.43),
            changeFlightButton.heightAnchor.constraint(equalToConstant: 50),

            changeDateButton.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 24),
            changeDateButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            changeDateButton.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.43),
            changeDateButton.heightAnchor.constraint(equalToConstant: 50),

            newDateField.topAnchor.constraint(equalTo: changeFlightButton.bottomAnchor, constant: 16),
            newDateField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            newDateField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            newDateField.heightAnchor.constraint(equalToConstant: 50),

            changeSeatButton.topAnchor.constraint(equalTo: newDateField.bottomAnchor, constant: 16),
            changeSeatButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            changeSeatButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            changeSeatButton.heightAnchor.constraint(equalToConstant: 50),

            newSeatField.topAnchor.constraint(equalTo: changeSeatButton.bottomAnchor, constant: 16),
            newSeatField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            newSeatField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            newSeatField.heightAnchor.constraint(equalToConstant: 50),

            remarksField.topAnchor.constraint(equalTo: newSeatField.bottomAnchor, constant: 16),
            remarksField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            remarksField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            remarksField.heightAnchor.constraint(equalToConstant: 50),

            feeLabel.topAnchor.constraint(equalTo: remarksField.bottomAnchor, constant: 20),
            feeLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            feeLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            saveChangesButton.topAnchor.constraint(equalTo: feeLabel.bottomAnchor, constant: 24),
            saveChangesButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            saveChangesButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            saveChangesButton.heightAnchor.constraint(equalToConstant: 55),

            discardButton.topAnchor.constraint(equalTo: saveChangesButton.bottomAnchor, constant: 12),
            discardButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            discardButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            discardButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }

    @objc private func changeFlightTapped() {
        print("👆 [ModifyBookingVC] Change flight tapped")
        // Show flight selection
    }

    @objc private func changeDateTapped() {
        print("👆 [ModifyBookingVC] Change date tapped")
        // Show date picker
    }

    @objc private func changeSeatTapped() {
        print("👆 [ModifyBookingVC] Change seat tapped")
        // Show seat selection
    }

    @objc private func saveTapped() {
        print("👆 [ModifyBookingVC] Save changes tapped")
        let alert = UIAlertController(title: "Changes Saved!", message: "Your booking has been successfully modified", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { [weak self] _ in
            self?.navigationController?.popToRootViewController(animated: true)
        })
        present(alert, animated: true)
    }

    @objc private func discardTapped() {
        print("👆 [ModifyBookingVC] Discard changes tapped")
        navigationController?.popViewController(animated: true)
    }
}
