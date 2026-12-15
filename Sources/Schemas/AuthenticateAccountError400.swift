import Foundation

public struct AuthenticateAccountError400: Codable, Hashable, Sendable {
    /// The action performed by the API call.
    public let action: String?
    /// The unique account identifier.
    public let account: String?
    /// The outcome of the API request, indicating an error.
    public let result: String?
    public let error: AuthenticateAccountError400Error?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        account: String? = nil,
        result: String? = nil,
        error: AuthenticateAccountError400Error? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.account = account
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(AuthenticateAccountError400Error.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case account
        case result
        case error
    }
}