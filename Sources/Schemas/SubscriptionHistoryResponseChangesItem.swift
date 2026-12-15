import Foundation

public struct SubscriptionHistoryResponseChangesItem: Codable, Hashable, Sendable {
    /// The timestamp when the change was inserted.
    public let insertTimestamp: Int64?
    /// Unique identifier for the subscription.
    public let subscriptionId: String?
    /// Unique identifier for the site.
    public let siteId: String?
    /// Unique identifier for the change.
    public let changeId: String?
    /// Indicates if the change is prorated.
    public let prorated: Bool?
    /// Unique identifier for the order associated with the change.
    public let orderId: String?
    /// Reference for the order associated with the change.
    public let orderRef: Nullable<String>?
    /// Type of item associated with the change.
    public let itemType: String?
    /// Unique identifier for the item.
    public let itemId: String?
    /// Path of the product associated with the item.
    public let itemProductPath: String?
    /// Display name of the product associated with the item.
    public let itemProductDisplay: String?
    /// SKU of the product associated with the item.
    public let itemProductSku: String?
    /// Type of change made to the subscription.
    public let changeType: String?
    /// Previous state or quantity of the item.
    public let changedFrom: String?
    /// Display representation of the previous state or quantity.
    public let changedFromDisplay: String?
    /// Updated state or quantity of the item.
    public let changedTo: String?
    /// Display representation of the updated state or quantity.
    public let changedToDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        insertTimestamp: Int64? = nil,
        subscriptionId: String? = nil,
        siteId: String? = nil,
        changeId: String? = nil,
        prorated: Bool? = nil,
        orderId: String? = nil,
        orderRef: Nullable<String>? = nil,
        itemType: String? = nil,
        itemId: String? = nil,
        itemProductPath: String? = nil,
        itemProductDisplay: String? = nil,
        itemProductSku: String? = nil,
        changeType: String? = nil,
        changedFrom: String? = nil,
        changedFromDisplay: String? = nil,
        changedTo: String? = nil,
        changedToDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.insertTimestamp = insertTimestamp
        self.subscriptionId = subscriptionId
        self.siteId = siteId
        self.changeId = changeId
        self.prorated = prorated
        self.orderId = orderId
        self.orderRef = orderRef
        self.itemType = itemType
        self.itemId = itemId
        self.itemProductPath = itemProductPath
        self.itemProductDisplay = itemProductDisplay
        self.itemProductSku = itemProductSku
        self.changeType = changeType
        self.changedFrom = changedFrom
        self.changedFromDisplay = changedFromDisplay
        self.changedTo = changedTo
        self.changedToDisplay = changedToDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.insertTimestamp = try container.decodeIfPresent(Int64.self, forKey: .insertTimestamp)
        self.subscriptionId = try container.decodeIfPresent(String.self, forKey: .subscriptionId)
        self.siteId = try container.decodeIfPresent(String.self, forKey: .siteId)
        self.changeId = try container.decodeIfPresent(String.self, forKey: .changeId)
        self.prorated = try container.decodeIfPresent(Bool.self, forKey: .prorated)
        self.orderId = try container.decodeIfPresent(String.self, forKey: .orderId)
        self.orderRef = try container.decodeNullableIfPresent(String.self, forKey: .orderRef)
        self.itemType = try container.decodeIfPresent(String.self, forKey: .itemType)
        self.itemId = try container.decodeIfPresent(String.self, forKey: .itemId)
        self.itemProductPath = try container.decodeIfPresent(String.self, forKey: .itemProductPath)
        self.itemProductDisplay = try container.decodeIfPresent(String.self, forKey: .itemProductDisplay)
        self.itemProductSku = try container.decodeIfPresent(String.self, forKey: .itemProductSku)
        self.changeType = try container.decodeIfPresent(String.self, forKey: .changeType)
        self.changedFrom = try container.decodeIfPresent(String.self, forKey: .changedFrom)
        self.changedFromDisplay = try container.decodeIfPresent(String.self, forKey: .changedFromDisplay)
        self.changedTo = try container.decodeIfPresent(String.self, forKey: .changedTo)
        self.changedToDisplay = try container.decodeIfPresent(String.self, forKey: .changedToDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.insertTimestamp, forKey: .insertTimestamp)
        try container.encodeIfPresent(self.subscriptionId, forKey: .subscriptionId)
        try container.encodeIfPresent(self.siteId, forKey: .siteId)
        try container.encodeIfPresent(self.changeId, forKey: .changeId)
        try container.encodeIfPresent(self.prorated, forKey: .prorated)
        try container.encodeIfPresent(self.orderId, forKey: .orderId)
        try container.encodeNullableIfPresent(self.orderRef, forKey: .orderRef)
        try container.encodeIfPresent(self.itemType, forKey: .itemType)
        try container.encodeIfPresent(self.itemId, forKey: .itemId)
        try container.encodeIfPresent(self.itemProductPath, forKey: .itemProductPath)
        try container.encodeIfPresent(self.itemProductDisplay, forKey: .itemProductDisplay)
        try container.encodeIfPresent(self.itemProductSku, forKey: .itemProductSku)
        try container.encodeIfPresent(self.changeType, forKey: .changeType)
        try container.encodeIfPresent(self.changedFrom, forKey: .changedFrom)
        try container.encodeIfPresent(self.changedFromDisplay, forKey: .changedFromDisplay)
        try container.encodeIfPresent(self.changedTo, forKey: .changedTo)
        try container.encodeIfPresent(self.changedToDisplay, forKey: .changedToDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case insertTimestamp
        case subscriptionId
        case siteId
        case changeId
        case prorated
        case orderId
        case orderRef
        case itemType
        case itemId
        case itemProductPath
        case itemProductDisplay
        case itemProductSku
        case changeType
        case changedFrom
        case changedFromDisplay
        case changedTo
        case changedToDisplay
    }
}