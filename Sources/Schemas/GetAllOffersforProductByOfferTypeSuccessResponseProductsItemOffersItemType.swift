import Foundation

/// The type of offer.
public enum GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType: String, Codable, Hashable, CaseIterable, Sendable {
    case addon
    case alternatives
    case crossSell = "cross-sell"
    case crossgrade
    case downgrade
    case downsell
    case upsell
    case upgrade
}