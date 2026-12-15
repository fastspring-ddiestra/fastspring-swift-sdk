import Foundation

/// Indicates whether a product is shown in the public catalog (public) or hidden from buyers (private).
public enum GetProductsByPthProductsItemVisibility: String, Codable, Hashable, CaseIterable, Sendable {
    case `private`
    case `public`
}