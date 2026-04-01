//
//  StockSymbolData.swift
//  StockPriceTracker
//
//  Created by Zohaib Afzal on 01/04/2026.
//

import Foundation

// MARK: - Stock Symbol Data -

enum StockSymbolData {

    struct Info {
        let ticker: String
        let name: String
        let description: String
        let basePrice: Double
    }

    // MARK: - All Symbols -

    static let allSymbols: [Info] = [
        Info(ticker: "AAPL", name: "Apple Inc.", description: "Apple designs, manufactures, and markets smartphones, personal computers, tablets, wearables, and accessories worldwide.", basePrice: 178.50),
        Info(ticker: "GOOG", name: "Alphabet Inc.", description: "Alphabet is a holding company that gives ambitious projects the resources, freedom, and focus to make their ideas happen.", basePrice: 141.80),
        Info(ticker: "TSLA", name: "Tesla Inc.", description: "Tesla designs, develops, manufactures, and sells electric vehicles, energy generation, and storage systems.", basePrice: 245.30),
        Info(ticker: "AMZN", name: "Amazon.com Inc.", description: "Amazon is a multinational technology company focusing on e-commerce, cloud computing, digital streaming, and artificial intelligence.", basePrice: 178.25),
        Info(ticker: "MSFT", name: "Microsoft Corp.", description: "Microsoft develops, licenses, and supports software, services, devices, and solutions worldwide.", basePrice: 378.90),
        Info(ticker: "NVDA", name: "NVIDIA Corp.", description: "NVIDIA designs and manufactures graphics processing units and system-on-chip units for gaming, professional visualization, and data centers.", basePrice: 875.40),
        Info(ticker: "META", name: "Meta Platforms Inc.", description: "Meta builds technologies that help people connect, find communities, and grow businesses through social networking platforms.", basePrice: 505.75),
        Info(ticker: "NFLX", name: "Netflix Inc.", description: "Netflix is a streaming entertainment service offering TV series, documentaries, feature films, and mobile games across genres and languages.", basePrice: 628.50),
        Info(ticker: "JPM", name: "JPMorgan Chase & Co.", description: "JPMorgan Chase is a leading global financial services firm and one of the largest banking institutions in the United States.", basePrice: 198.40),
        Info(ticker: "V", name: "Visa Inc.", description: "Visa is a global payments technology company that connects consumers, businesses, banks, and governments in over 200 countries.", basePrice: 279.60),
        Info(ticker: "WMT", name: "Walmart Inc.", description: "Walmart operates a chain of hypermarkets, discount department stores, and grocery stores across the globe.", basePrice: 165.20),
        Info(ticker: "DIS", name: "Walt Disney Co.", description: "Disney is a diversified international entertainment and media enterprise with operations in theme parks, media networks, and streaming.", basePrice: 112.80),
        Info(ticker: "PYPL", name: "PayPal Holdings Inc.", description: "PayPal operates a technology platform for digital payments on behalf of consumers and merchants worldwide.", basePrice: 68.45),
        Info(ticker: "INTC", name: "Intel Corp.", description: "Intel designs, manufactures, and sells computer components and related products for the computing industry worldwide.", basePrice: 31.20),
        Info(ticker: "AMD", name: "Advanced Micro Devices", description: "AMD operates as a semiconductor company offering x86 microprocessors, GPUs, and adaptive SoC products.", basePrice: 165.80),
        Info(ticker: "CRM", name: "Salesforce Inc.", description: "Salesforce provides customer relationship management technology that brings companies and customers together.", basePrice: 272.35),
        Info(ticker: "UBER", name: "Uber Technologies Inc.", description: "Uber develops and operates proprietary technology applications for ride-hailing, delivery, and freight transport.", basePrice: 78.90),
        Info(ticker: "BA", name: "Boeing Co.", description: "Boeing designs, develops, manufactures, sells, and services commercial jetliners, military aircraft, and satellites.", basePrice: 195.50),
        Info(ticker: "SPOT", name: "Spotify Technology", description: "Spotify is a digital music, podcast, and video service providing access to millions of songs and other content.", basePrice: 312.40),
        Info(ticker: "SQ", name: "Block Inc.", description: "Block provides financial services and digital payment solutions for merchants, individuals, and artists.", basePrice: 72.15),
        Info(ticker: "SNAP", name: "Snap Inc.", description: "Snap operates as a camera and social media company, developing Snapchat, a visual messaging application.", basePrice: 14.80),
        Info(ticker: "COIN", name: "Coinbase Global Inc.", description: "Coinbase provides the leading cryptocurrency exchange platform for buying, selling, and managing digital assets.", basePrice: 225.60),
        Info(ticker: "RIVN", name: "Rivian Automotive Inc.", description: "Rivian designs, develops, and manufactures electric adventure vehicles and accessories.", basePrice: 18.45),
        Info(ticker: "PLTR", name: "Palantir Technologies", description: "Palantir builds and deploys software platforms for the intelligence community and commercial enterprises.", basePrice: 24.70),
        Info(ticker: "ABNB", name: "Airbnb Inc.", description: "Airbnb operates an online marketplace for lodging, primarily homestays for vacation rentals, and tourism activities.", basePrice: 155.30)
    ]
}
