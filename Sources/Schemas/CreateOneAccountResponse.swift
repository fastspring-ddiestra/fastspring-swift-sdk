import Foundation

public struct CreateOneAccountResponse: Codable, Hashable, Sendable {
    /// The unique account identifier.
    public let account: String?
    /// The unique account identifier.
    public let id: String?
    /// The action performed by the API call.
    public let action: String?
    /// Indicates that the request has succeeded or failed.
    public let result: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        account: String? = nil,
        id: String? = nil,
        action: String? = nil,
        result: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.account = account
        self.id = id
        self.action = action
        self.result = result
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case account
        case id
        case action
        case result
    }
}