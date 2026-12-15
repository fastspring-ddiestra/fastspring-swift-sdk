import Foundation

/// Details about overdue payment settings.
public struct ResumeSubscriptionResponsePaymentOverdue: Codable, Hashable, Sendable {
    /// Unit of the overdue payment interval (e.g., week, month).
    public let intervalUnit: String?
    /// Length of the overdue payment interval.
    public let intervalLength: Int?
    /// Total number of overdue payment intervals allowed.
    public let total: Int?
    /// Number of overdue payment notifications already sent.
    public let sent: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        intervalUnit: String? = nil,
        intervalLength: Int? = nil,
        total: Int? = nil,
        sent: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.intervalUnit = intervalUnit
        self.intervalLength = intervalLength
        self.total = total
        self.sent = sent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.intervalUnit = try container.decodeIfPresent(String.self, forKey: .intervalUnit)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.total = try container.decodeIfPresent(Int.self, forKey: .total)
        self.sent = try container.decodeIfPresent(Int.self, forKey: .sent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.intervalUnit, forKey: .intervalUnit)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.sent, forKey: .sent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case intervalUnit
        case intervalLength
        case total
        case sent
    }
}