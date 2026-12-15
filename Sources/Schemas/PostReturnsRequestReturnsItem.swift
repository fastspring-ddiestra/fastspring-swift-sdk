import Foundation

public struct PostReturnsRequestReturnsItem: Codable, Hashable, Sendable {
    /// Unique identifier for the order being returned or the order reference.
    public let order: String
    /// Reason code for the return. The `reason` key in the request body accepts the following 10 unique values:
    ///
    /// | **Key**                      | **Reason**                                 |
    /// |------------------------------|--------------------------------------------|
    /// | `TAX_REFUND`                 | Tax return                                 |
    /// | `PRODUCT_NOT_RECEIVED`       | Product not received                       |
    /// | `PRODUCT_DIFFERENCE`         | Product not as expected                    |
    /// | `FRAUD`                      | Fraudulent transaction                     |
    /// | `ORDER_ERROR`                | Incorrect order or order error             |
    /// | `DISCOUNT`                   | Discount or coupon                         |
    /// | `DUPLICATE_ORDER`            | Duplicate order                            |
    /// | `COMPATIBILITY_ISSUE`        | Compatibility issue                        |
    /// | `OTHER`                      | Other reason                               |
    /// | `NONE`                       | None                                       |
    ///
    /// If your payload contains a value that doesn't match those in this table, FastSpring will still create the return but insert `None` as the reason for the return.
    public let reason: PostReturnsRequestReturnsItemReason?
    /// Optional, customer-visible note explaining the return reason.
    public let note: String?
    /// Notify the customer of the return via email.
    ///
    /// - `ORIGINAL` = Yes, notify the customer.
    /// - `NONE` = No notification.
    public let notification: PostReturnsRequestReturnsItemNotification?
    /// Type of refund. Defaults to `FULL` if omitted.
    public let refundType: PostReturnsRequestReturnsItemRefundType?
    /// List of return items. Ignored when refundType = FULL.
    public let items: [PostReturnsRequestReturnsItemItemsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        order: String,
        reason: PostReturnsRequestReturnsItemReason? = nil,
        note: String? = nil,
        notification: PostReturnsRequestReturnsItemNotification? = nil,
        refundType: PostReturnsRequestReturnsItemRefundType? = nil,
        items: [PostReturnsRequestReturnsItemItemsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.order = order
        self.reason = reason
        self.note = note
        self.notification = notification
        self.refundType = refundType
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.order = try container.decode(String.self, forKey: .order)
        self.reason = try container.decodeIfPresent(PostReturnsRequestReturnsItemReason.self, forKey: .reason)
        self.note = try container.decodeIfPresent(String.self, forKey: .note)
        self.notification = try container.decodeIfPresent(PostReturnsRequestReturnsItemNotification.self, forKey: .notification)
        self.refundType = try container.decodeIfPresent(PostReturnsRequestReturnsItemRefundType.self, forKey: .refundType)
        self.items = try container.decodeIfPresent([PostReturnsRequestReturnsItemItemsItem].self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.order, forKey: .order)
        try container.encodeIfPresent(self.reason, forKey: .reason)
        try container.encodeIfPresent(self.note, forKey: .note)
        try container.encodeIfPresent(self.notification, forKey: .notification)
        try container.encodeIfPresent(self.refundType, forKey: .refundType)
        try container.encodeIfPresent(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case order
        case reason
        case note
        case notification
        case refundType
        case items
    }
}