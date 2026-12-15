import Foundation

/// The criteria used to group subscriptions (currency, interval, etc).
public struct GroupingCriteria: Codable, Hashable, Sendable {
    /// Allowed billing intervals.
    public let interval: [GroupingCriteriaIntervalItem]?
    /// Allowed currencies.
    public let currency: [String]?
    /// Allowed payment methods.
    public let paymentMethods: [GroupingCriteriaPaymentMethodsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        interval: [GroupingCriteriaIntervalItem]? = nil,
        currency: [String]? = nil,
        paymentMethods: [GroupingCriteriaPaymentMethodsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.interval = interval
        self.currency = currency
        self.paymentMethods = paymentMethods
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.interval = try container.decodeIfPresent([GroupingCriteriaIntervalItem].self, forKey: .interval)
        self.currency = try container.decodeIfPresent([String].self, forKey: .currency)
        self.paymentMethods = try container.decodeIfPresent([GroupingCriteriaPaymentMethodsItem].self, forKey: .paymentMethods)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.paymentMethods, forKey: .paymentMethods)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case interval
        case currency
        case paymentMethods
    }
}