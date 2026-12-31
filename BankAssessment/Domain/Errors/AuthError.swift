import Foundation

enum AuthError: LocalizedError, Equatable {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername:
            return "Enter your username."
        case .emptyPassword:
            return "Enter your password."
        case .invalidCredentials:
            return "Username or password is incorrect."
        }
    }
}
