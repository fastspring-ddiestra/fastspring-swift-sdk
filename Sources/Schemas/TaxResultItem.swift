import Foundation

/// Per-item preview result. An item that was evaluated has `productPath`, the prices and `tax`;
/// an item that could not be evaluated has only `error`.
public struct TaxResultItem: Codable, Hashable, Sendable {
    /// Product identifier/path provided in the request.
    public let productPath: String?
    /// Item price excluding tax when priceMode is GROSS (or base price used to compute tax).
    public let listPrice: Double?
    /// Localized display string for the list price.
    public let listPriceDisplay: String?
    public let tax: TaxDetail?
    public let productTotal: ProductTotal?
    /// Error payload when previewing the item failed. Present only on items that could not be evaluated.
    public let error: TaxResultItemError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        productPath: String? = nil,
        listPrice: Double? = nil,
        listPriceDisplay: String? = nil,
        tax: TaxDetail? = nil,
        productTotal: ProductTotal? = nil,
        error: TaxResultItemError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.productPath = productPath
        self.listPrice = listPrice
        self.listPriceDisplay = listPriceDisplay
        self.tax = tax
        self.productTotal = productTotal
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.productPath = try container.decodeIfPresent(String.self, forKey: .productPath)
        self.listPrice = try container.decodeIfPresent(Double.self, forKey: .listPrice)
        self.listPriceDisplay = try container.decodeIfPresent(String.self, forKey: .listPriceDisplay)
        self.tax = try container.decodeIfPresent(TaxDetail.self, forKey: .tax)
        self.productTotal = try container.decodeIfPresent(ProductTotal.self, forKey: .productTotal)
        self.error = try container.decodeIfPresent(TaxResultItemError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.productPath, forKey: .productPath)
        try container.encodeIfPresent(self.listPrice, forKey: .listPrice)
        try container.encodeIfPresent(self.listPriceDisplay, forKey: .listPriceDisplay)
        try container.encodeIfPresent(self.tax, forKey: .tax)
        try container.encodeIfPresent(self.productTotal, forKey: .productTotal)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case productPath
        case listPrice
        case listPriceDisplay
        case tax
        case productTotal
        case error
    }
}