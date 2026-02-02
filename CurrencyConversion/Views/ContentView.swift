import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = CurrencyViewModel()

    @State private var amount = ""
    @State private var fromCurrency = "USD"
    @State private var toCurrency = "INR"

    let currencies = [
        "AUD","BGN","BRL","CAD","CHF","CNY","CZK","DKK","EUR",
        "GBP","HKD","HRK","HUF","IDR","ILS","INR","ISK","JPY",
        "KRW","MXN","MYR","NOK","NZD","PHP","PLN","RON","RUB",
        "SEK","SGD","THB","TRY","USD","ZAR"
    ]

    var body: some View {
        VStack(spacing: 20) {

            Text("Currency Converter")
                .font(.largeTitle)
                .bold()

            TextField("Enter amount", text: $amount)
                .keyboardType(.decimalPad)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray)
                )

            HStack {

                Picker("From", selection: $fromCurrency) {
                    ForEach(currencies, id: \.self) {
                        Text($0)
                    }
                }

                Picker("To", selection: $toCurrency) {
                    ForEach(currencies, id: \.self) {
                        Text($0)
                    }
                }
            }

            Button {
                Task {
                    let value = Double(amount) ?? 0

                    if viewModel.rates.isEmpty {
                        await viewModel.loadRates()
                    }

                    viewModel.convert(
                        amount: value,
                        from: fromCurrency,
                        to: toCurrency
                    )
                }
            } label: {
                Text("Convert")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }

            if viewModel.isLoading {
                ProgressView()
            }

            Text("Result: \(viewModel.result, specifier: "%.2f")")
                .font(.title2)
                .padding(.top)

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            }

            Spacer()
        }
        .padding()
    }
}

