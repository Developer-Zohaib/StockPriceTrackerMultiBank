//
//  StockSymbolCell.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import UIKit

// MARK: - Stock Symbol Cell -

final class StockSymbolCell: UITableViewCell {

    // MARK: - Constants -

    static let reuseIdentifier = "StockSymbolCell"

    // MARK: - UI Elements -

    private let symbolLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .monospacedDigitSystemFont(ofSize: 17, weight: .semibold)
        label.textAlignment = .right
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let changeLabel: UILabel = {
        let label = UILabel()
        label.font = .monospacedDigitSystemFont(ofSize: 13, weight: .medium)
        label.textAlignment = .right
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let changeIndicator: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 4
        view.translatesAutoresizingMaskIntoConstraints = false
        view.accessibilityElementsHidden = true
        return view
    }()

    // MARK: - Initialization -

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Reuse -

    override func prepareForReuse() {
        super.prepareForReuse()
        symbolLabel.text = nil
        nameLabel.text = nil
        priceLabel.text = nil
        changeLabel.text = nil
        changeIndicator.backgroundColor = nil
        accessibilityLabel = nil
        accessibilityValue = nil
    }

    // MARK: - Configuration -

    func configure(with stock: StockSymbol) {
        symbolLabel.text = stock.id
        nameLabel.text = stock.name
        priceLabel.text = StockPriceFormatter.formatPrice(stock.price)
        changeLabel.text = StockPriceFormatter.formatChange(for: stock)

        let color: UIColor = stock.isPositiveChange ? .systemGreen : .systemRed
        changeLabel.textColor = color
        changeIndicator.backgroundColor = color

        configureAccessibility(for: stock)
    }

    // MARK: - Private Methods -

    private func setupUI() {
        accessoryType = .disclosureIndicator
        isAccessibilityElement = true

        let leftStack = UIStackView(arrangedSubviews: [symbolLabel, nameLabel])
        leftStack.axis = .vertical
        leftStack.spacing = 2
        leftStack.translatesAutoresizingMaskIntoConstraints = false

        let rightStack = UIStackView(arrangedSubviews: [priceLabel, changeLabel])
        rightStack.axis = .vertical
        rightStack.alignment = .trailing
        rightStack.spacing = 2
        rightStack.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(changeIndicator)
        contentView.addSubview(leftStack)
        contentView.addSubview(rightStack)

        NSLayoutConstraint.activate([
            changeIndicator.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            changeIndicator.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            changeIndicator.widthAnchor.constraint(equalToConstant: 8),
            changeIndicator.heightAnchor.constraint(equalToConstant: 8),

            leftStack.leadingAnchor.constraint(equalTo: changeIndicator.trailingAnchor, constant: 10),
            leftStack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            leftStack.topAnchor.constraint(greaterThanOrEqualTo: contentView.topAnchor, constant: 10),
            leftStack.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -10),

            rightStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            rightStack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            rightStack.leadingAnchor.constraint(greaterThanOrEqualTo: leftStack.trailingAnchor, constant: 12),
        ])
    }

    private func configureAccessibility(for stock: StockSymbol) {
        let direction = stock.isPositiveChange ? "up" : "down"
        accessibilityLabel = "\(stock.id), \(stock.name)"
        accessibilityValue = "\(StockPriceFormatter.formatPrice(stock.price)), \(direction) \(StockPriceFormatter.formatChange(for: stock))"
    }
}
