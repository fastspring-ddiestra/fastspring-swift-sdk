import Foundation

/// Withholdings applied to the item.
public struct PostReturnsResponseReturnsItemItemsItemWithholdings: Codable, Hashable, Sendable {
    /// Indicates if tax is withheld for the item.
    public let taxWithholdings: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        taxWithholdings: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.taxWithholdings = taxWithholdings
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.taxWithholdings = try container.decodeIfPresent(Bool.self, forKey: .taxWithholdings)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.taxWithholdings, forKey: .taxWithholdings)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case taxWithholdings
    }
}