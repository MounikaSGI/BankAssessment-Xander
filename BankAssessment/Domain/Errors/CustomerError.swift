import Foundation

enum CustomerError: LocalizedError, Equatable {
    case unavailable
    case emptyResponse

    var errorDescription: String? {
        switch self {
        case .unavailable:
            return "Unable to load customer information. Please try again."
        case .emptyResponse:
            return "No customer information was returned."
        }
    }
}
