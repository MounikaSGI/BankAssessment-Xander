import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel: LoginViewModel
    let onLoginSuccess: () -> Void

    init(viewModel: LoginViewModel, onLoginSuccess: @escaping () -> Void) {
        _viewModel = StateObject(wrappedValue: viewModel)
        self.onLoginSuccess = onLoginSuccess
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Username", text: $viewModel.username)
                        .textContentType(.username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .accessibilityLabel("Username")
                        .accessibilityIdentifier("usernameField")

                    SecureField("Password", text: $viewModel.password)
                        .textContentType(.password)
                        .accessibilityLabel("Password")
                        .accessibilityIdentifier("passwordField")
                } header: {
                    Text("Sign in")
                } footer: {
                    Text("Demo credentials: testuser / Password123. Passwords are not stored.")
                }

                if let errorMessage = viewModel.errorMessage {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                            .accessibilityLabel("Error: \(errorMessage)")
                    }
                }

                Section {
                    Button {
                        if viewModel.login() {
                            onLoginSuccess()
                        }
                    } label: {
                        HStack {
                            Spacer()
                            Text("Login")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .disabled(viewModel.isSubmitting)
                    .accessibilityLabel("Login")
                    .accessibilityIdentifier("loginButton")
                    .accessibilityHint("Signs in with the entered username and password")
                }
            }
            .navigationTitle("Harbor Bank")
        }
    }
}
