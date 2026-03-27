import Foundation

struct Document: Identifiable, Codable {
    let id: UUID
    let userId: String
    let clientId: UUID?
    let type: String
    let number: String
    let date: String
    let dueDate: String?
    let status: String
    let totalHt: Double
    let totalTtc: Double
    let notes: String?
    let createdAt: String
    let updatedAt: String

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case clientId = "client_id"
        case type, number, date
        case dueDate = "due_date"
        case status
        case totalHt = "total_ht"
        case totalTtc = "total_ttc"
        case notes
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
