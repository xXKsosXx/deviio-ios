import Foundation

struct Client: Identifiable, Codable {
    let id: UUID
    let userId: String
    let name: String
    let email: String?
    let phone: String?
    let address: String?
    let city: String?
    let zipCode: String?
    let country: String?
    let siret: String?
    let vatNumber: String?
    let notes: String?
    let createdAt: String
    let updatedAt: String

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case name, email, phone, address, city
        case zipCode = "zip_code"
        case country, siret
        case vatNumber = "vat_number"
        case notes
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
