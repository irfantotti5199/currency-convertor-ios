import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decodingFailed
}

final class APIService {

    static let shared = APIService()
    private init() {}

    func fetchRates() async throws -> [String: Double] {

        let urlString =
        "https://api.freecurrencyapi.com/v1/latest?apikey=fca_live_7Msy1iRgdOPGdS2Tz87iY3IjyEgYB8DvmUyVfrI8"

        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw APIError.invalidResponse
        }

        let decoded = try JSONDecoder().decode(CurrencyModel.self, from: data)
        return decoded.data
    }
}

