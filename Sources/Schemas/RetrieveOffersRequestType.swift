import Foundation

public enum RetrieveOffersRequestType: String, Codable, Hashable, CaseIterable, Sendable {
    case addon
    case alternatives
    case crossSell = "cross-sell"
    case crossgrade
    case downgrade
    case downsell
    case upsell
    case upgrade
}