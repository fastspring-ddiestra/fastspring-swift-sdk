import Foundation

public struct GetOneAccountError400: Codable, Hashable, Sendable {
    /// The unique account identifier.
    public let id: String?
    /// The unique account identifier.
    public let account: String?
    /// The action performed by the API call.
    public let action: String?
    /// The outcome of the API request, indicating an error.
    public let result: String?
    public let error: GetOneAccountError400Error?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        account: String? = nil,
        action: String? = nil,
        result: String? = nil,
        error: GetOneAccountError400Error? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.account = account
        self.action = action
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(GetOneAccountError400Error.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case account
        case action
        case result
        case error
    }
}