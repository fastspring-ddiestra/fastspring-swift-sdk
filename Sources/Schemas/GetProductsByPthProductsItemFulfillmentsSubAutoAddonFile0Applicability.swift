import Foundation

/// Specifies if and when the fulfillment action will be applicable in a particular order.
public enum GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Applicability: String, Codable, Hashable, CaseIterable, Sendable {
    case always = "ALWAYS"
    case base = "BASE"
    case configuration = "CONFIGURATION"
    case rebillOnly = "REBILL_ONLY"
    case nonRebillOnly = "NON_REBILL_ONLY"
}