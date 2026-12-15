import Foundation

public struct GetOrdersByIdRecipientsItem: Codable, Hashable, Sendable {
    public let recipient: GetOrdersByIdRecipient?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        recipient: GetOrdersByIdRecipient? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.recipient = recipient
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.recipient = try container.decodeIfPresent(GetOrdersByIdRecipient.self, forKey: .recipient)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.recipient, forKey: .recipient)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case recipient
    }
}