import Foundation

public struct ChargeSubscriptionRequestSubscriptionsItem: Codable, Hashable, Sendable {
    /// Unique identifier of the subscription to charge. We recommended a max of 50 subscription IDs in a request body batch.
    public let subscription: String
    /// Optional. Simulates the charge outcome instead of performing a real transaction, for testing purposes.
    public let simulate: ChargeSubscriptionRequestSubscriptionsItemSimulate?
    /// Only used when `simulate` is `failure`. The FastSpringReasonCode to trigger on this simulated renewal, allowing callers to test handling of a specific decline reason.
    public let reasonCode: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String,
        simulate: ChargeSubscriptionRequestSubscriptionsItemSimulate? = nil,
        reasonCode: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.simulate = simulate
        self.reasonCode = reasonCode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decode(String.self, forKey: .subscription)
        self.simulate = try container.decodeIfPresent(ChargeSubscriptionRequestSubscriptionsItemSimulate.self, forKey: .simulate)
        self.reasonCode = try container.decodeIfPresent(String.self, forKey: .reasonCode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.simulate, forKey: .simulate)
        try container.encodeIfPresent(self.reasonCode, forKey: .reasonCode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case simulate
        case reasonCode
    }
}