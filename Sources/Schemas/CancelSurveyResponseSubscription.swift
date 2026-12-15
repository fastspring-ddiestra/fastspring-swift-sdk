import Foundation

/// Subscription and product metadata.
public struct CancelSurveyResponseSubscription: Codable, Hashable, Sendable {
    /// Unique identifier of the subscription.
    public let subscriptionId: String?
    public let product: CancelSurveyResponseSubscriptionProduct?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptionId: String? = nil,
        product: CancelSurveyResponseSubscriptionProduct? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptionId = subscriptionId
        self.product = product
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptionId = try container.decodeIfPresent(String.self, forKey: .subscriptionId)
        self.product = try container.decodeIfPresent(CancelSurveyResponseSubscriptionProduct.self, forKey: .product)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscriptionId, forKey: .subscriptionId)
        try container.encodeIfPresent(self.product, forKey: .product)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscriptionId
        case product
    }
}