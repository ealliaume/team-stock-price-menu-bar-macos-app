import Foundation
import Combine

class StockPriceModel: ObservableObject {
    @Published var currentPrice: Double = 0.0
    @Published var changeAmount: Double = 0.0
    @Published var changePercent: Double = 0.0
    @Published var lastUpdated: String = "Never"
    @Published var isLoading: Bool = false
    
    private var timer: Timer?
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Set initial mock data
        currentPrice = 185.42
        changeAmount = 4.24
        changePercent = 2.34
        updateLastUpdatedTime()
        
        print("📊 StockPriceModel initialized with mock data")
    }
    
    func startPeriodicUpdates() {
        print("⏰ Starting periodic updates every 30 seconds")
        fetchStockPrice() // Initial fetch
        
        timer = Timer.scheduledTimer(withTimeInterval: 30.0, repeats: true) { _ in
            self.fetchStockPrice()
        }
    }
    
    func fetchStockPrice() {
        print("🔄 Fetching TEAM stock price...")
        isLoading = true
        
        // Use Yahoo Finance API
        let urlString = "https://query1.finance.yahoo.com/v8/finance/chart/TEAM"
        
        guard let url = URL(string: urlString) else {
            print("❌ Invalid URL")
            fallbackToMockData()
            return
        }
        
        URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: YahooFinanceResponse.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { completion in
                    switch completion {
                    case .failure(let error):
                        print("❌ Error fetching stock price: \(error)")
                        self.fallbackToMockData()
                    case .finished:
                        print("✅ Successfully fetched stock price")
                    }
                },
                receiveValue: { response in
                    self.updateWithRealData(response)
                }
            )
            .store(in: &cancellables)
    }
    
    private func updateWithRealData(_ response: YahooFinanceResponse) {
        guard let chart = response.chart.result.first,
              let meta = chart.meta,
              let currentPrice = meta.regularMarketPrice else {
            print("⚠️ Failed to parse Yahoo Finance data, using mock data")
            fallbackToMockData()
            return
        }
        
        let previousClose = meta.previousClose ?? currentPrice
        let change = currentPrice - previousClose
        let changePercent = (change / previousClose) * 100
        
        print("💰 Real TEAM price: $\(currentPrice)")
        
        self.currentPrice = currentPrice
        self.changeAmount = change
        self.changePercent = changePercent
        self.isLoading = false
        self.updateLastUpdatedTime()
    }
    
    private func fallbackToMockData() {
        print("🎭 Using mock data")
        // Simulate some price movement
        let randomChange = Double.random(in: -2.0...2.0)
        currentPrice = 185.42 + randomChange
        changeAmount = randomChange
        changePercent = (randomChange / 183.18) * 100
        isLoading = false
        updateLastUpdatedTime()
    }
    
    private func updateLastUpdatedTime() {
        let formatter = DateFormatter()
        formatter.timeStyle = .medium
        lastUpdated = formatter.string(from: Date())
    }
    
    deinit {
        timer?.invalidate()
    }
}

// MARK: - Yahoo Finance Response Models
struct YahooFinanceResponse: Codable {
    let chart: Chart
}

struct Chart: Codable {
    let result: [ChartResult]
}

struct ChartResult: Codable {
    let meta: ChartMeta?
}

struct ChartMeta: Codable {
    let regularMarketPrice: Double?
    let previousClose: Double?
}