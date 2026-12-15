import Foundation

/// The billing interval for the product.
public enum CreateoneormorenewproductsRequestProductsItemPricingInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case week
    case month
    case year
}