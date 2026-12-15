import Foundation

/// Co-term data if applicable.
public struct ProformaCreateInvoiceResponseCoTerm: Codable, Hashable, Sendable {
    /// Account associated with the co-term.
    public let account: String?
    /// ID of the co-term group.
    public let coTermGroupId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        account: String? = nil,
        coTermGroupId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.account = account
        self.coTermGroupId = coTermGroupId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.coTermGroupId = try container.decodeIfPresent(String.self, forKey: .coTermGroupId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.coTermGroupId, forKey: .coTermGroupId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case account
        case coTermGroupId
    }
}