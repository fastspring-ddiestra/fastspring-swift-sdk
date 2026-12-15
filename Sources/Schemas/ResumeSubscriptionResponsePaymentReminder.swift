import Foundation

/// Details about the payment reminder interval.
public struct ResumeSubscriptionResponsePaymentReminder: Codable, Hashable, Sendable {
    /// Unit of the payment reminder interval (e.g., week, month).
    public let intervalUnit: String?
    /// Length of the payment reminder interval.
    public let intervalLength: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        intervalUnit: String? = nil,
        intervalLength: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.intervalUnit = intervalUnit
        self.intervalLength = intervalLength
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.intervalUnit = try container.decodeIfPresent(String.self, forKey: .intervalUnit)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.intervalUnit, forKey: .intervalUnit)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case intervalUnit
        case intervalLength
    }
}