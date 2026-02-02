import Foundation
import Combine

@MainActor
final class CurrencyViewModel: ObservableObject {

    @Published var rates: [String: Double] = [:]
    @Published var result: Double = 0
    @Published var isLoading = false
    @Published var errorMessage: String?

    func loadRates() async {
        isLoading = true
        errorMessage = nil

        do {
            rates = try await APIService.shared.fetchRates()
        } catch {
            errorMessage = "Failed to load currency rates"
        }

        isLoading = false
    }

    func convert(amount: Double, from: String, to: String) {
        guard
            let fromRate = rates[from],
            let toRate = rates[to]
        else {
            result = 0
            return
        }

        // 🔑 Correct formula (USD-based API)
        result = (amount / fromRate) * toRate
    }
}

