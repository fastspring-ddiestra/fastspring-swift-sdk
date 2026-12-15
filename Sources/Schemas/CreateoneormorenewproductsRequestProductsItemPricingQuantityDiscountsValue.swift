import Foundation

public enum CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue: Codable, Hashable, Sendable {
    /// Percentage off.
    case double(Double)
    /// Fixed amount off, by currency.
    case stringToDoubleDictionary([String: Double])

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Double.self) {
            self = .double(value)
        } else if let value = try? container.decode([String: Double].self) {
            self = .stringToDoubleDictionary(value)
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
        case .double(let value):
            try container.encode(value)
        case .stringToDoubleDictionary(let value):
            try container.encode(value)
        }
    }
}