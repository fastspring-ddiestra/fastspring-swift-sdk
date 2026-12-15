import Foundation

/// Polymorphic result. Contains 'status' for execution, or full plan details for preview.
public struct SubscriptionChangeResult: Codable, Hashable, Sendable {
    /// The subscription ID.
    public let subscription: String?
    /// Returned during execution or failure.
    public let status: String?
    /// Error details if the operation failed for this subscription.
    public let error: SubscriptionChangeResultError?
    public let currentPlan: PlanSnapshot?
    public let proposedPlan: PlanSnapshot?
    public let amountDue: AmountDue?
    public let discountTotals: DiscountTotals?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscription: String? = nil,
        status: String? = nil,
        error: SubscriptionChangeResultError? = nil,
        currentPlan: PlanSnapshot? = nil,
        proposedPlan: PlanSnapshot? = nil,
        amountDue: AmountDue? = nil,
        discountTotals: DiscountTotals? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscription = subscription
        self.status = status
        self.error = error
        self.currentPlan = currentPlan
        self.proposedPlan = proposedPlan
        self.amountDue = amountDue
        self.discountTotals = discountTotals
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.error = try container.decodeIfPresent(SubscriptionChangeResultError.self, forKey: .error)
        self.currentPlan = try container.decodeIfPresent(PlanSnapshot.self, forKey: .currentPlan)
        self.proposedPlan = try container.decodeIfPresent(PlanSnapshot.self, forKey: .proposedPlan)
        self.amountDue = try container.decodeIfPresent(AmountDue.self, forKey: .amountDue)
        self.discountTotals = try container.decodeIfPresent(DiscountTotals.self, forKey: .discountTotals)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.error, forKey: .error)
        try container.encodeIfPresent(self.currentPlan, forKey: .currentPlan)
        try container.encodeIfPresent(self.proposedPlan, forKey: .proposedPlan)
        try container.encodeIfPresent(self.amountDue, forKey: .amountDue)
        try container.encodeIfPresent(self.discountTotals, forKey: .discountTotals)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscription
        case status
        case error
        case currentPlan
        case proposedPlan
        case amountDue
        case discountTotals
    }
}