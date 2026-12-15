import Foundation

/// Reason for the discount, keyed by language code (for example `{"en": "Seasonal Promotion"}`). When the product has no discount, the API returns the literal string `"null"` instead of an object.
public enum GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountReason: Codable, Hashable, Sendable {
    /// Reason for the discount, keyed by language code.
    case stringToStringDictionary([String: String])
    /// The literal string `"null"`, returned when the product has no discount.
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode([String: String].self) {
            self = .stringToStringDictionary(value)
        } else if let value = try? container.decode(String.self) {
            self = .string(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .stringToStringDictionary(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        }
    }
}