//
//  StockListViewController.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import UIKit
import Combine

// MARK: - Stock List ViewController -

final class StockListViewController: UIViewController {

    // MARK: - Properties -

    private let viewModel: StockListViewModel
    private weak var coordinator: AppCoordinator?
    private var cancellables = Set<AnyCancellable>()
    private var displayedStocks: [StockSymbol] = []

    // MARK: - UI Elements -

    private lazy var tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .plain)
        table.register(StockSymbolCell.self, forCellReuseIdentifier: StockSymbolCell.reuseIdentifier)
        table.dataSource = self
        table.delegate = self
        table.rowHeight = 60
        table.translatesAutoresizingMaskIntoConstraints = false
        return table
    }()

    private lazy var sortSegmentedControl: UISegmentedControl = {
        let items = SortOption.allCases.map { $0.rawValue }
        let control = UISegmentedControl(items: items)
        control.selectedSegmentIndex = 0
        control.addTarget(self, action: #selector(sortOptionChanged(_:)), for: .valueChanged)
        return control
    }()

    private let connectionStatusView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 5
        view.translatesAutoresizingMaskIntoConstraints = false
        view.accessibilityElementsHidden = true
        return view
    }()

    private let connectionStatusLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private lazy var feedButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.cornerStyle = .medium
        config.buttonSize = .medium
        let button = UIButton(configuration: config)
        button.addTarget(self, action: #selector(feedButtonTapped), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let headerContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // MARK: - Initialization -

    init(viewModel: StockListViewModel, coordinator: AppCoordinator) {
        self.viewModel = viewModel
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle -

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Stock Tracker"
        view.backgroundColor = .systemBackground
        setupNavigationBar()
        setupLayout()
        configureAccessibility()
        bindViewModel()
    }

    // MARK: - UI Setup -

    private func setupNavigationBar() {
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationItem.titleView = sortSegmentedControl
    }

    private func setupLayout() {
        let statusStack = UIStackView(arrangedSubviews: [connectionStatusView, connectionStatusLabel])
        statusStack.axis = .horizontal
        statusStack.spacing = 6
        statusStack.alignment = .center
        statusStack.translatesAutoresizingMaskIntoConstraints = false

        headerContainerView.addSubview(statusStack)
        headerContainerView.addSubview(feedButton)

        view.addSubview(headerContainerView)
        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            connectionStatusView.widthAnchor.constraint(equalToConstant: 10),
            connectionStatusView.heightAnchor.constraint(equalToConstant: 10),

            headerContainerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerContainerView.heightAnchor.constraint(equalToConstant: 50),

            statusStack.leadingAnchor.constraint(equalTo: headerContainerView.leadingAnchor, constant: 16),
            statusStack.centerYAnchor.constraint(equalTo: headerContainerView.centerYAnchor),

            feedButton.trailingAnchor.constraint(equalTo: headerContainerView.trailingAnchor, constant: -16),
            feedButton.centerYAnchor.constraint(equalTo: headerContainerView.centerYAnchor),
            feedButton.leadingAnchor.constraint(greaterThanOrEqualTo: statusStack.trailingAnchor, constant: 12),

            tableView.topAnchor.constraint(equalTo: headerContainerView.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }

    // MARK: - Accessibility -

    private func configureAccessibility() {
        sortSegmentedControl.accessibilityLabel = "Sort Options"
        feedButton.accessibilityHint = "Double tap to toggle the stock price feed"
    }

    // MARK: - Bindings -

    private func bindViewModel() {
        viewModel.$stocks
            .receive(on: DispatchQueue.main)
            .sink { [weak self] newStocks in
                self?.updateTable(with: newStocks)
            }
            .store(in: &cancellables)

        viewModel.$connectionState
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                self?.updateConnectionUI(for: state)
            }
            .store(in: &cancellables)
    }

    // MARK: - Table Updates -

    private func updateTable(with newStocks: [StockSymbol]) {
        let oldStocks = displayedStocks
        displayedStocks = newStocks

        guard oldStocks.count == newStocks.count else {
            tableView.reloadData()
            return
        }

        var indexPathsToReload: [IndexPath] = []
        for (index, newStock) in newStocks.enumerated() {
            if index < oldStocks.count, oldStocks[index] != newStock {
                indexPathsToReload.append(IndexPath(row: index, section: 0))
            }
        }

        guard !indexPathsToReload.isEmpty else { return }

        tableView.reconfigureRows(at: indexPathsToReload)
    }

    // MARK: - Connection UI -

    private func updateConnectionUI(for state: ConnectionState) {
        switch state {
        case .connected:
            connectionStatusView.backgroundColor = .systemGreen
            connectionStatusLabel.text = "Connected"
            connectionStatusLabel.textColor = .systemGreen
            connectionStatusLabel.accessibilityLabel = "Connection status: Connected"
            updateFeedButton(title: "Stop Feed", color: .systemRed)

        case .connecting:
            connectionStatusView.backgroundColor = .systemOrange
            connectionStatusLabel.text = "Connecting..."
            connectionStatusLabel.textColor = .systemOrange
            connectionStatusLabel.accessibilityLabel = "Connection status: Connecting"
            updateFeedButton(title: "Stop Feed", color: .systemOrange)

        case .disconnected:
            connectionStatusView.backgroundColor = .systemGray
            connectionStatusLabel.text = "Disconnected"
            connectionStatusLabel.textColor = .secondaryLabel
            connectionStatusLabel.accessibilityLabel = "Connection status: Disconnected"
            updateFeedButton(title: "Start Feed", color: .systemBlue)
        }
    }

    private func updateFeedButton(title: String, color: UIColor) {
        var config = feedButton.configuration ?? UIButton.Configuration.filled()
        config.title = title
        config.baseBackgroundColor = color
        feedButton.configuration = config
        feedButton.isEnabled = true
        feedButton.accessibilityLabel = title
    }

    // MARK: - Actions -

    @objc private func sortOptionChanged(_ sender: UISegmentedControl) {
        let selectedOption = SortOption.allCases[sender.selectedSegmentIndex]
        viewModel.sortOption = selectedOption
    }

    @objc private func feedButtonTapped() {
        viewModel.toggleFeed()
    }
}

// MARK: - UITableViewDataSource -

extension StockListViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        displayedStocks.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: StockSymbolCell.reuseIdentifier,
            for: indexPath
        ) as? StockSymbolCell else {
            return UITableViewCell()
        }

        let stock = displayedStocks[indexPath.row]
        cell.configure(with: stock)
        return cell
    }
}

// MARK: - UITableViewDelegate -

extension StockListViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let stock = displayedStocks[indexPath.row]
        coordinator?.showStockDetail(for: stock)
    }
}
