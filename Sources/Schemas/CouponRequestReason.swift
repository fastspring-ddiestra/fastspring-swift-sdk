import Foundation

/// Localized description of the discount, visible to customers at
/// checkout. Provide each translation as a key-value pair using the
/// ISO 639-1 language code as the key (e.g. `en`, `de`, `fr`).
public struct CouponRequestReason: Codable, Hashable, Sendable {
    /// English localization.
    public let en: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        en: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.en = en
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.en = try container.decodeIfPresent(String.self, forKey: .en)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.en, forKey: .en)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case en
    }
}