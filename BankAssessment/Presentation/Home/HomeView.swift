import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Home")
                .task {
                    await viewModel.loadIfNeeded()
                }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView("Loading account summary…")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .accessibilityLabel("Loading account summary")
        case .failed(let message):
            ContentUnavailableView {
                Label("Unable to load", systemImage: "wifi.exclamationmark")
            } description: {
                Text(message)
            } actions: {
                Button("Retry") {
                    Task {
                        await viewModel.refresh()
                    }
                }
                .buttonStyle(.borderedProminent)
                .accessibilityHint("Tries to load customer information again")
            }
        case .loaded(let summary):
            List {
                Section {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Welcome, \(summary.customer.name)")
                            .font(.title2.weight(.semibold))
                            .accessibilityAddTraits(.isHeader)
                        Text(summary.customer.username)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(summary.customer.email)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                    .accessibilityElement(children: .combine)
                    .accessibilityIdentifier("welcomeMessage")
                    .accessibilityLabel("Welcome, \(summary.customer.name), username \(summary.customer.username), email \(summary.customer.email)")
                }

                Section("Accounts") {
                    ForEach(summary.accounts) { account in
                        NavigationLink {
                            AccountDetailView(
                                account: account,
                                customerName: summary.customer.name
                            )
                        } label: {
                            AccountRowView(account: account)
                        }
                    }
                }
            }
            .refreshable {
                await viewModel.refresh()
            }
        }
    }
}
