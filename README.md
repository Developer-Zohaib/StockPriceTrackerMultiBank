# StockPriceTracker

A real-time stock price tracker for iOS. It tracks 25 stock symbols with live price updates over WebSocket, supports sorting, and shows per-symbol detail with price change indicators.

## What it does

The app connects to a WebSocket echo server (`wss://ws.postman-echo.com/raw`), generates random price updates for stock symbols, sends them through the socket, and displays the echoed results in real time. There are two screens:

- **Symbols List** — shows all 25 symbols with current price, price change indicator, sorting (by price or by change), a connection status dot, and a Start/Stop feed button.
- **Symbol Detail** — shows the selected symbol's price, change indicator, and a short company description. Prices continue updating in real time while you're on this screen.

## Architecture

The project uses MVVM with Clean Architecture principles:

- **Presentation layer** — `UIViewController` + `ViewModel` pairs, bound via Combine. No storyboards — everything is programmatic UIKit.
- **Domain layer** — Protocol definitions (`WebSocketServiceProtocol`, `StockRepositoryProtocol`) and model types (`StockSymbol`, `StockPriceUpdate`, `SortOption`).
- **Data layer** — `WebSocketService` handles the socket connection with `URLSessionWebSocketTask`. `StockRepository` orchestrates price generation, JSON encoding/decoding, and publishes updates.
- **Navigation** — Coordinator pattern via `AppCoordinator`. Dependencies are wired through `DependencyContainer` as the composition root.

All models are immutable value types — price updates produce new `StockSymbol` instances rather than mutating existing ones.

### How the data flows

A timer in `StockRepository` picks a random stock, generates a price change, JSON-encodes it, and sends it through the WebSocket. The echo server bounces it back. The repository decodes the response, creates an updated stock array, and publishes it via Combine. ViewModels subscribe and the UI reacts.

## Project structure

```
StockPriceTracker/
├── App/                          # AppDelegate, SceneDelegate, AppCoordinator, DependencyContainer
├── Core/Protocols/               # WebSocketServiceProtocol, StockRepositoryProtocol
├── Models/                       # StockSymbol, StockPriceUpdate, StockSymbolData, SortOption
├── Networking/                   # WebSocketService (URLSession-based)
├── Repositories/                 # StockRepository (price generation + Combine pipeline)
├── Utilities/                    # StockPriceFormatter
├── Presentation/StockList/       # StockListViewController, StockListViewModel, StockSymbolCell
├── Presentation/StockDetail/     # StockDetailViewController, StockDetailViewModel
└── Assets.xcassets/

StockPriceTrackerTests/
├── Mocks/                        # MockStockRepository, MockWebSocketService, StockSymbol+TestFactory
├── StockSymbolTests.swift        # 13 tests — price change, percentage, direction, hashable
├── SortingTests.swift            # 7 tests — sort by price, by change, edge cases
├── StockListViewModelTests.swift # 8 tests — init state, feed toggle, sorting, reactive updates
├── StockDetailViewModelTests.swift # 4 tests — symbol binding, filtering, price history
├── StockPriceUpdateTests.swift   # 4 tests — JSON roundtrip, equatable
└── StockRepositoryTests.swift    # 8 tests — init, feed control, price updates, connection state
```

## Getting started

You'll need Xcode 26.2+ and an iOS 26.2 simulator.

```bash
git clone <repository-url>
cd StockPriceTracker
open StockPriceTracker.xcodeproj
```

Select a simulator (e.g. iPhone 17 Pro), hit Cmd+R, then tap **Start Feed** to see prices update.

## Tests

44 tests across 6 suites, all using Swift Testing. No UI dependencies — they run fast and are CI-ready.

Run from Xcode with Cmd+U, or from the command line:

```bash
xcodebuild test \
  -project StockPriceTracker.xcodeproj \
  -scheme StockPriceTracker \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  -quiet
```

## Why these choices

- **UIKit (programmatic)** over SwiftUI — full layout control, no storyboard merge conflicts, better for teams.
- **Combine** over third-party reactive libs — native, no dependencies, works well with `@Published`.
- **Protocol-based DI** — makes testing straightforward with mock injection. Every dependency is behind a protocol.
- **Immutable value types** — `StockSymbol` is a struct. Updates create new instances, so there's no shared mutable state to worry about.
- **Swift Testing** over XCTest — cleaner syntax, better failure messages, parallel execution out of the box.

## What I'd add next

- Core Data / SwiftData for offline price caching
- Search and filtering by ticker or company name
- Watchlist for pinning favorites
- Price alerts with notifications
- Price history charts using Swift Charts
- Real market data API (Finnhub, Alpha Vantage) instead of the echo server

## Author

Zohaib Afzal
