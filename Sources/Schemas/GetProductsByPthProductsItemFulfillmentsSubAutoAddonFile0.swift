import Foundation

/// Fulfillment data for a specific item.
public struct GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0: Codable, Hashable, Sendable {
    /// Fulfillment item name.
    public let fulfillment: String?
    /// The type of fulfillment.
    public let name: String?
    /// Specifies if and when the fulfillment action will be applicable in a particular order.
    public let applicability: GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Applicability?
    /// Fulfillment file name. The extension must match file specified in URL.
    public let display: String?
    /// External URL for the product file to be retrieved.
    public let url: String?
    /// The size of the product file.
    public let size: String?
    /// Behavior setting for the fulfillment.
    public let behavior: GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Behavior?
    /// Previous fulfillments.
    public let previous: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        fulfillment: String? = nil,
        name: String? = nil,
        applicability: GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Applicability? = nil,
        display: String? = nil,
        url: String? = nil,
        size: String? = nil,
        behavior: GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Behavior? = nil,
        previous: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.fulfillment = fulfillment
        self.name = name
        self.applicability = applicability
        self.display = display
        self.url = url
        self.size = size
        self.behavior = behavior
        self.previous = previous
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fulfillment = try container.decodeIfPresent(String.self, forKey: .fulfillment)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.applicability = try container.decodeIfPresent(GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Applicability.self, forKey: .applicability)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
        self.size = try container.decodeIfPresent(String.self, forKey: .size)
        self.behavior = try container.decodeIfPresent(GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Behavior.self, forKey: .behavior)
        self.previous = try container.decodeIfPresent([String].self, forKey: .previous)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.fulfillment, forKey: .fulfillment)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.applicability, forKey: .applicability)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.url, forKey: .url)
        try container.encodeIfPresent(self.size, forKey: .size)
        try container.encodeIfPresent(self.behavior, forKey: .behavior)
        try container.encodeIfPresent(self.previous, forKey: .previous)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case fulfillment
        case name
        case applicability
        case display
        case url
        case size
        case behavior
        case previous
    }
}