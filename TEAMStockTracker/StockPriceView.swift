import SwiftUI

struct StockPriceView: View {
    @StateObject private var stockModel = StockPriceModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .foregroundColor(.blue)
                Text("TEAM Stock Tracker")
                    .font(.headline)
                    .fontWeight(.bold)
            }
            
            Divider()
            
            // Current Price
            VStack(alignment: .leading, spacing: 4) {
                Text("Atlassian Corporation (TEAM)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                HStack {
                    Text("$\(stockModel.currentPrice, specifier: "%.2f")")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                    HStack {
                        Image(systemName: stockModel.changeAmount >= 0 ? "arrow.up" : "arrow.down")
                            .foregroundColor(stockModel.changeAmount >= 0 ? .green : .red)
                        
                        VStack(alignment: .trailing) {
                            Text("\(stockModel.changeAmount >= 0 ? "+" : "")\(stockModel.changeAmount, specifier: "%.2f")")
                                .foregroundColor(stockModel.changeAmount >= 0 ? .green : .red)
                            Text("(\(stockModel.changeAmount >= 0 ? "+" : "")\(stockModel.changePercent, specifier: "%.2f")%)")
                                .font(.caption)
                                .foregroundColor(stockModel.changeAmount >= 0 ? .green : .red)
                        }
                    }
                }
            }
            
            Divider()
            
            // Status and Controls
            HStack {
                VStack(alignment: .leading) {
                    Text("Last updated:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(stockModel.lastUpdated)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Button("Refresh") {
                    stockModel.fetchStockPrice()
                }
                .buttonStyle(.bordered)
                .disabled(stockModel.isLoading)
            }
            
            if stockModel.isLoading {
                HStack {
                    ProgressView()
                        .scaleEffect(0.7)
                    Text("Updating...")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Divider()
            
            // Preferences
            PreferencesView()
            
            Divider()
            
            // Quit button
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
            .foregroundColor(.red)
        }
        .padding()
        .frame(width: 280)
        .onAppear {
            stockModel.startPeriodicUpdates()
        }
    }
}