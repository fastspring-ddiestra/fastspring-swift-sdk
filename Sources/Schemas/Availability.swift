import Foundation

/// Active date range for the coupon. When omitted, the coupon has no
/// date restrictions. Returns `{}` in GET responses when not configured.
///
/// Accepted date formats for both `start` and `end`:
/// - ISO 8601: `2026-06-01T00:00:00Z`
/// - Date only: `2026-06-01`
/// - Date and time: `2026-06-01 00:00`
///
/// Validation rules:
/// - `start` must not be a past date.
/// - `end` must not be a past date.
/// - `end` must be after `start`.
public struct Availability: Codable, Hashable, Sendable {
    /// Start date and time for coupon validity.
    public let start: String?
    /// End date and time for coupon validity. Must be in the future and after `start`.
    public let end: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        start: String? = nil,
        end: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.start = start
        self.end = end
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.start = try container.decodeIfPresent(String.self, forKey: .start)
        self.end = try container.decodeIfPresent(String.self, forKey: .end)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.start, forKey: .start)
        try container.encodeIfPresent(self.end, forKey: .end)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case start
        case end
    }
}