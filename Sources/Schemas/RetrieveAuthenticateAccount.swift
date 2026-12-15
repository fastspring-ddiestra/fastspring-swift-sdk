import Foundation

public struct RetrieveAuthenticateAccount: Codable, Hashable, Sendable {
    /// The action performed by the API call.
    public let action: String?
    /// Indicates that the request has succeeded or failed.
    public let result: String?
    /// The unique account identifier.
    public let account: String?
    /// The timestamp of when the authenticated URL expires (<a href="https://www.iso.org/iso-8601-date-and-time-format.html">ISO 8601</a>). The API returns it without a time zone offset (for example `2026-11-26T11:23:08.31`), so it isn't typed as `date-time`.
    public let expires: String?
    /// The URL of a customer's Account Management Portal.
    public let url: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        result: String? = nil,
        account: String? = nil,
        expires: String? = nil,
        url: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.result = result
        self.account = account
        self.expires = expires
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.expires = try container.decodeIfPresent(String.self, forKey: .expires)
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.expires, forKey: .expires)
        try container.encodeIfPresent(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case result
        case account
        case expires
        case url
    }
}