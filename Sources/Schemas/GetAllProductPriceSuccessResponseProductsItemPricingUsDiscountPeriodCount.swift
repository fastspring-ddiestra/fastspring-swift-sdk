import Foundation

/// The number of periods the discount is valid for. When the product has no discount, the API returns the literal string `"null"` instead of a number.
public enum GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount: Codable, Hashable, Sendable {
    /// The number of periods the discount is valid for.
    case int(Int)
    /// The literal string `"null"`, returned when the product has no discount.
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Int.self) {
            self = .int(value)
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
        case .int(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        }
    }
}