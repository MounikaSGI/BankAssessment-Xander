import Foundation

nonisolated enum CustomerMapper {
    static func map(_ dto: UserDTO) -> Customer {
        Customer(
            id: dto.id,
            name: dto.name,
            username: dto.username,
            email: dto.email
        )
    }
}
