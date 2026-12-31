import Foundation

nonisolated struct RemoteCustomerRepository: CustomerRepository {
    static let usersURL = URL(string: "https://jsonplaceholder.typicode.com/users")!

    private let apiClient: APIClient

    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    func fetchSignedInCustomer() async throws -> Customer {
        let users = try await apiClient.get([UserDTO].self, from: Self.usersURL)

        guard let firstUser = users.first else {
            throw CustomerError.emptyResponse
        }

        return CustomerMapper.map(firstUser)
    }
}
