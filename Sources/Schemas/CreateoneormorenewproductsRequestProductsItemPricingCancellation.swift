import Foundation

/// Cancellation details for the product pricing.
public struct CreateoneormorenewproductsRequestProductsItemPricingCancellation: Codable, Hashable, Sendable {
    /// The cancellation interval.
    public let interval: CreateoneormorenewproductsRequestProductsItemPricingCancellationInterval?
    /// Length of the cancellation interval.
    public let intervalLength: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        interval: CreateoneormorenewproductsRequestProductsItemPricingCancellationInterval? = nil,
        intervalLength: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.interval = interval
        self.intervalLength = intervalLength
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.interval = try container.decodeIfPresent(CreateoneormorenewproductsRequestProductsItemPricingCancellationInterval.self, forKey: .interval)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case interval
        case intervalLength
    }
}