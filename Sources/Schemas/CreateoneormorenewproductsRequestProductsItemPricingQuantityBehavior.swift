import Foundation

/// Defines the behavior for the quantity of the product, such as whether it's allowed to be purchased in different quantities.
public enum CreateoneormorenewproductsRequestProductsItemPricingQuantityBehavior: String, Codable, Hashable, CaseIterable, Sendable {
    case allow
    case lock
    case hide
}