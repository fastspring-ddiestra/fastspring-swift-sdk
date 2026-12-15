import Foundation

/// A specific type of offer available for the product.
public enum GetProductsByPthProductsItemOffersItemType: String, Codable, Hashable, CaseIterable, Sendable {
    case upsell
    case downsell
    case crossSell = "cross-sell"
    case upgrade
    case crossgrade
    case downgrade
    case addon
    case alternatives
}