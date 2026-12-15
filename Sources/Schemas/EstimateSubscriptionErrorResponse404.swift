import Foundation

public struct EstimateSubscriptionErrorResponse404: Codable, Hashable, Sendable {
    /// The action performed by the API call.
    public let status: String?
    /// The subscription ID relevant to the request.
    public let subscription: String?
    /// The outcome of the API request.
    public let result: String?
    public let error: EstimateSubscriptionErrorResponse404Error?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: String? = nil,
        subscription: String? = nil,
        result: String? = nil,
        error: EstimateSubscriptionErrorResponse404Error? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.subscription = subscription
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(EstimateSubscriptionErrorResponse404Error.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case subscription
        case result
        case error
    }
}