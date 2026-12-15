import Foundation

/// The format of the product.
public enum CreateoneormorenewproductsRequestProductsItemFormat: String, Codable, Hashable, CaseIterable, Sendable {
    case digital
    case physical
    case digitalAndPhysical = "digital-and-physical"
}