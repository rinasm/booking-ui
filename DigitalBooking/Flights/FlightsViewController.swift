import UIKit

class FlightsViewController: UIViewController {

    private let titleLabel = UILabel()
    private let fromField = UITextField()
    private let toField = UITextField()
    private let dateField = UITextField()
    private let searchButton = UIButton(type: .system)
    private let popularLabel = UILabel()
    private let route1Button = UIButton(type: .system)
    private let route2Button = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Flights"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 0.99, alpha: 1.0)
        setupUI()
    }

    private func setupUI() {
        view.addSubview(titleLabel)
        titleLabel.text = "Search Flights"
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(fromField)
        fromField.placeholder = "From (e.g., DXB)"
        fromField.backgroundColor = .white
        fromField.borderStyle = .none
        fromField.layer.cornerRadius = 10
        fromField.layer.borderWidth = 1
        fromField.layer.borderColor = UIColor.lightGray.cgColor
        fromField.font = UIFont.systemFont(ofSize: 16)
        fromField.autocapitalizationType = .allCharacters
        fromField.translatesAutoresizingMaskIntoConstraints = false
        fromField.accessibilityIdentifier = "fromAirportField"
        let fromPadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        fromField.leftView = fromPadding
        fromField.leftViewMode = .always

        view.addSubview(toField)
        toField.placeholder = "To (e.g., LHR)"
        toField.backgroundColor = .white
        toField.borderStyle = .none
        toField.layer.cornerRadius = 10
        toField.layer.borderWidth = 1
        toField.layer.borderColor = UIColor.lightGray.cgColor
        toField.font = UIFont.systemFont(ofSize: 16)
        toField.autocapitalizationType = .allCharacters
        toField.translatesAutoresizingMaskIntoConstraints = false
        toField.accessibilityIdentifier = "toAirportField"
        let toPadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        toField.leftView = toPadding
        toField.leftViewMode = .always

        view.addSubview(dateField)
        dateField.placeholder = "Date (DD/MM/YYYY)"
        dateField.backgroundColor = .white
        dateField.borderStyle = .none
        dateField.layer.cornerRadius = 10
        dateField.layer.borderWidth = 1
        dateField.layer.borderColor = UIColor.lightGray.cgColor
        dateField.font = UIFont.systemFont(ofSize: 16)
        dateField.translatesAutoresizingMaskIntoConstraints = false
        dateField.accessibilityIdentifier = "departureDateField"
        let datePadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        dateField.leftView = datePadding
        dateField.leftViewMode = .always

        view.addSubview(searchButton)
        searchButton.setTitle("Search Flights", for: .normal)
        searchButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        searchButton.setTitleColor(.white, for: .normal)
        searchButton.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0)
        searchButton.layer.cornerRadius = 12
        searchButton.translatesAutoresizingMaskIntoConstraints = false
        searchButton.accessibilityIdentifier = "searchFlightsButton"
        searchButton.addTarget(self, action: #selector(searchTapped), for: .touchUpInside)

        view.addSubview(popularLabel)
        popularLabel.text = "Popular Routes"
        popularLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        popularLabel.textColor = .darkGray
        popularLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(route1Button)
        route1Button.setTitle("Dubai → London", for: .normal)
        route1Button.backgroundColor = .white
        route1Button.setTitleColor(.darkGray, for: .normal)
        route1Button.layer.cornerRadius = 10
        route1Button.layer.borderWidth = 1
        route1Button.layer.borderColor = UIColor.lightGray.cgColor
        route1Button.translatesAutoresizingMaskIntoConstraints = false
        route1Button.accessibilityIdentifier = "dubaiLondonRouteButton"
        route1Button.addTarget(self, action: #selector(routeTapped), for: .touchUpInside)

        view.addSubview(route2Button)
        route2Button.setTitle("Dubai → New York", for: .normal)
        route2Button.backgroundColor = .white
        route2Button.setTitleColor(.darkGray, for: .normal)
        route2Button.layer.cornerRadius = 10
        route2Button.layer.borderWidth = 1
        route2Button.layer.borderColor = UIColor.lightGray.cgColor
        route2Button.translatesAutoresizingMaskIntoConstraints = false
        route2Button.accessibilityIdentifier = "dubaiNewYorkRouteButton"
        route2Button.addTarget(self, action: #selector(routeTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            fromField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            fromField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            fromField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            fromField.heightAnchor.constraint(equalToConstant: 50),

            toField.topAnchor.constraint(equalTo: fromField.bottomAnchor, constant: 12),
            toField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            toField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            toField.heightAnchor.constraint(equalToConstant: 50),

            dateField.topAnchor.constraint(equalTo: toField.bottomAnchor, constant: 12),
            dateField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            dateField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            dateField.heightAnchor.constraint(equalToConstant: 50),

            searchButton.topAnchor.constraint(equalTo: dateField.bottomAnchor, constant: 20),
            searchButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            searchButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            searchButton.heightAnchor.constraint(equalToConstant: 55),

            popularLabel.topAnchor.constraint(equalTo: searchButton.bottomAnchor, constant: 30),
            popularLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            route1Button.topAnchor.constraint(equalTo: popularLabel.bottomAnchor, constant: 12),
            route1Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            route1Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            route1Button.heightAnchor.constraint(equalToConstant: 50),

            route2Button.topAnchor.constraint(equalTo: route1Button.bottomAnchor, constant: 12),
            route2Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            route2Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            route2Button.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc private func searchTapped() {
        print("👆 [FlightsVC] Search tapped")
        navigationController?.pushViewController(FlightResultsViewController(), animated: true)
    }

    @objc private func routeTapped() {
        print("👆 [FlightsVC] Route tapped")
        navigationController?.pushViewController(FlightResultsViewController(), animated: true)
    }
}
