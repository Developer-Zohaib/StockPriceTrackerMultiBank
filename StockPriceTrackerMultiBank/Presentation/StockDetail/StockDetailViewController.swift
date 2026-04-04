//
//  StockDetailViewController.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import UIKit
import Combine

// MARK: - Stock Detail ViewController -

final class StockDetailViewController: UIViewController {

    // MARK: - Properties -

    private let viewModel: StockDetailViewModel
    private var cancellables = Set<AnyCancellable>()

    // MARK: - UI Elements -

    private let symbolLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 34, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.accessibilityTraits = .header
        return label
    }()

    private let companyNameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17, weight: .regular)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .monospacedDigitSystemFont(ofSize: 48, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let changeContainerView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 8
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let changeLabel: UILabel = {
        let label = UILabel()
        label.font = .monospacedDigitSystemFont(ofSize: 17, weight: .semibold)
        label.textAlignment = .center
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let descriptionHeaderLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.text = "About"
        label.translatesAutoresizingMaskIntoConstraints = false
        label.accessibilityTraits = .header
        return label
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .separator
        view.translatesAutoresizingMaskIntoConstraints = false
        view.accessibilityElementsHidden = true
        return view
    }()

    // MARK: - Initialization -

    init(viewModel: StockDetailViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle -

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupLayout()
        bindViewModel()
    }

    // MARK: - UI Setup -

    private func setupLayout() {
        changeContainerView.addSubview(changeLabel)

        let priceStack = UIStackView(arrangedSubviews: [priceLabel, changeContainerView])
        priceStack.axis = .vertical
        priceStack.alignment = .center
        priceStack.spacing = 8
        priceStack.translatesAutoresizingMaskIntoConstraints = false

        let headerStack = UIStackView(arrangedSubviews: [symbolLabel, companyNameLabel])
        headerStack.axis = .vertical
        headerStack.alignment = .center
        headerStack.spacing = 4
        headerStack.translatesAutoresizingMaskIntoConstraints = false

        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false

        let contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        contentView.addSubview(headerStack)
        contentView.addSubview(priceStack)
        contentView.addSubview(separatorView)
        contentView.addSubview(descriptionHeaderLabel)
        contentView.addSubview(descriptionLabel)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            headerStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 24),
            headerStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            headerStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            priceStack.topAnchor.constraint(equalTo: headerStack.bottomAnchor, constant: 24),
            priceStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            priceStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            changeLabel.topAnchor.constraint(equalTo: changeContainerView.topAnchor, constant: 6),
            changeLabel.bottomAnchor.constraint(equalTo: changeContainerView.bottomAnchor, constant: -6),
            changeLabel.leadingAnchor.constraint(equalTo: changeContainerView.leadingAnchor, constant: 12),
            changeLabel.trailingAnchor.constraint(equalTo: changeContainerView.trailingAnchor, constant: -12),

            separatorView.topAnchor.constraint(equalTo: priceStack.bottomAnchor, constant: 24),
            separatorView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            separatorView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            separatorView.heightAnchor.constraint(equalToConstant: 1),

            descriptionHeaderLabel.topAnchor.constraint(equalTo: separatorView.bottomAnchor, constant: 20),
            descriptionHeaderLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            descriptionHeaderLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            descriptionLabel.topAnchor.constraint(equalTo: descriptionHeaderLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            descriptionLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -24),
        ])
    }

    // MARK: - Bindings -

    private func bindViewModel() {
        viewModel.$stock
            .receive(on: DispatchQueue.main)
            .sink { [weak self] stock in
                self?.updateUI(with: stock)
            }
            .store(in: &cancellables)
    }

    private func updateUI(with stock: StockSymbol) {
        title = stock.id
        symbolLabel.text = stock.id
        companyNameLabel.text = stock.name
        priceLabel.text = StockPriceFormatter.formatPrice(stock.price)
        descriptionLabel.text = stock.description

        let changeText = StockPriceFormatter.formatChange(for: stock)
        changeLabel.text = changeText

        let color: UIColor = stock.isPositiveChange ? .systemGreen : .systemRed
        changeContainerView.backgroundColor = color

        configureAccessibility(for: stock, changeText: changeText)
    }

    // MARK: - Accessibility -

    private func configureAccessibility(for stock: StockSymbol, changeText: String) {
        let direction = stock.isPositiveChange ? "up" : "down"
        priceLabel.accessibilityLabel = "Current price: \(StockPriceFormatter.formatPrice(stock.price))"
        changeContainerView.accessibilityLabel = "Price change: \(direction), \(changeText)"
    }
}
