import SwiftUI

struct ProfileView: View {
    let customer: Customer?
    let isLoading: Bool
    let onRetry: () -> Void
    let onLogout: () -> Void

    var body: some View {
        NavigationStack {
            Group {
                if isLoading && customer == nil {
                    ProgressView("Loading customer information…")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let customer {
                    List {
                        Section("Customer") {
                            LabeledContent("Name", value: customer.name)
                            LabeledContent("Username", value: customer.username)
                            LabeledContent("Email", value: customer.email)
                        }
                        .accessibilityIdentifier("profileCustomer")

                        Section {
                            Button("Log out", role: .destructive, action: onLogout)
                                .accessibilityHint("Returns to the login screen and clears the mock session")
                        }
                    }
                } else {
                    ContentUnavailableView {
                        Label("Customer unavailable", systemImage: "person.crop.circle.badge.exclamationmark")
                    } description: {
                        Text("Customer information could not be loaded.")
                    } actions: {
                        Button("Retry", action: onRetry)
                            .buttonStyle(.borderedProminent)
                        Button("Log out", role: .destructive, action: onLogout)
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }
}
