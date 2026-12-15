import Foundation

/// Settings related to subscription cancellation.
public struct ResumeSubscriptionResponseCancellationSetting: Codable, Hashable, Sendable {
    /// Type of cancellation setting (e.g., AFTER_LAST_NOTIFICATION).
    public let cancellation: String?
    /// Unit of the cancellation interval (e.g., week, month).
    public let intervalUnit: String?
    /// Length of the cancellation interval.
    public let intervalLength: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cancellation: String? = nil,
        intervalUnit: String? = nil,
        intervalLength: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cancellation = cancellation
        self.intervalUnit = intervalUnit
        self.intervalLength = intervalLength
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cancellation = try container.decodeIfPresent(String.self, forKey: .cancellation)
        self.intervalUnit = try container.decodeIfPresent(String.self, forKey: .intervalUnit)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.cancellation, forKey: .cancellation)
        try container.encodeIfPresent(self.intervalUnit, forKey: .intervalUnit)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cancellation
        case intervalUnit
        case intervalLength
    }
}