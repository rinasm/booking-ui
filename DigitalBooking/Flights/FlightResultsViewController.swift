import UIKit

class FlightResultsViewController: UIViewController {

    private let titleLabel = UILabel()
    private let filterButton = UIButton(type: .system)
    private let sortButton = UIButton(type: .system)
    private let flight1Card = UIButton(type: .system)
    private let flight2Card = UIButton(type: .system)
    private let flight3Card = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Flight Results"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Available Flights"
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        // Filter & Sort buttons
        view.addSubview(filterButton)
        filterButton.setTitle("Filter", for: .normal)
        filterButton.backgroundColor = .white
        filterButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        filterButton.layer.cornerRadius = 8
        filterButton.layer.borderWidth = 1
        filterButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        filterButton.translatesAutoresizingMaskIntoConstraints = false
        filterButton.accessibilityIdentifier = "filterButton"
        filterButton.addTarget(self, action: #selector(filterTapped), for: .touchUpInside)

        view.addSubview(sortButton)
        sortButton.setTitle("Sort", for: .normal)
        sortButton.backgroundColor = .white
        sortButton.setTitleColor(UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0), for: .normal)
        sortButton.layer.cornerRadius = 8
        sortButton.layer.borderWidth = 1
        sortButton.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
        sortButton.translatesAutoresizingMaskIntoConstraints = false
        sortButton.accessibilityIdentifier = "sortButton"
        sortButton.addTarget(self, action: #selector(sortTapped), for: .touchUpInside)

        // Flight cards
        view.addSubview(flight1Card)
        flight1Card.setTitle("Emirates EK005\n08:00 - 13:30 • $450", for: .normal)
        flight1Card.titleLabel?.numberOfLines = 2
        flight1Card.titleLabel?.textAlignment = .center
        flight1Card.backgroundColor = .white
        flight1Card.setTitleColor(.darkGray, for: .normal)
        flight1Card.layer.cornerRadius = 12
        flight1Card.layer.shadowColor = UIColor.black.cgColor
        flight1Card.layer.shadowOpacity = 0.1
        flight1Card.layer.shadowOffset = CGSize(width: 0, height: 2)
        flight1Card.translatesAutoresizingMaskIntoConstraints = false
        flight1Card.accessibilityIdentifier = "emiratesFlightCard1"
        flight1Card.addTarget(self, action: #selector(flightTapped), for: .touchUpInside)

        view.addSubview(flight2Card)
        flight2Card.setTitle("Etihad EY200\n12:30 - 18:00 • $420", for: .normal)
        flight2Card.titleLabel?.numberOfLines = 2
        flight2Card.titleLabel?.textAlignment = .center
        flight2Card.backgroundColor = .white
        flight2Card.setTitleColor(.darkGray, for: .normal)
        flight2Card.layer.cornerRadius = 12
        flight2Card.layer.shadowColor = UIColor.black.cgColor
        flight2Card.layer.shadowOpacity = 0.1
        flight2Card.layer.shadowOffset = CGSize(width: 0, height: 2)
        flight2Card.translatesAutoresizingMaskIntoConstraints = false
        flight2Card.accessibilityIdentifier = "etihadFlightCard2"
        flight2Card.addTarget(self, action: #selector(flightTapped), for: .touchUpInside)

        view.addSubview(flight3Card)
        flight3Card.setTitle("Fly Dubai FZ100\n18:00 - 23:30 • $380", for: .normal)
        flight3Card.titleLabel?.numberOfLines = 2
        flight3Card.titleLabel?.textAlignment = .center
        flight3Card.backgroundColor = .white
        flight3Card.setTitleColor(.darkGray, for: .normal)
        flight3Card.layer.cornerRadius = 12
        flight3Card.layer.shadowColor = UIColor.black.cgColor
        flight3Card.layer.shadowOpacity = 0.1
        flight3Card.layer.shadowOffset = CGSize(width: 0, height: 2)
        flight3Card.translatesAutoresizingMaskIntoConstraints = false
        flight3Card.accessibilityIdentifier = "flyDubaiFlightCard3"
        flight3Card.addTarget(self, action: #selector(flightTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            filterButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            filterButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            filterButton.widthAnchor.constraint(equalToConstant: 100),
            filterButton.heightAnchor.constraint(equalToConstant: 40),

            sortButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            sortButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            sortButton.widthAnchor.constraint(equalToConstant: 100),
            sortButton.heightAnchor.constraint(equalToConstant: 40),

            flight1Card.topAnchor.constraint(equalTo: filterButton.bottomAnchor, constant: 24),
            flight1Card.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flight1Card.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            flight1Card.heightAnchor.constraint(equalToConstant: 70),

            flight2Card.topAnchor.constraint(equalTo: flight1Card.bottomAnchor, constant: 16),
            flight2Card.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flight2Card.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            flight2Card.heightAnchor.constraint(equalToConstant: 70),

            flight3Card.topAnchor.constraint(equalTo: flight2Card.bottomAnchor, constant: 16),
            flight3Card.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            flight3Card.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            flight3Card.heightAnchor.constraint(equalToConstant: 70)
        ])
    }

    @objc private func filterTapped() {
        print("👆 [FlightResultsVC] Filter tapped")
        // Show filter options
    }

    @objc private func sortTapped() {
        print("👆 [FlightResultsVC] Sort tapped")
        // Show sort options
    }

    @objc private func flightTapped() {
        print("👆 [FlightResultsVC] Flight tapped")
        navigationController?.pushViewController(FlightDetailViewController(), animated: true)
    }
}
