import Foundation

/// Interval for overdue notifications.
public enum CreateoneormorenewproductsRequestProductsItemPricingOverdueNotificationInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case day
    case week
    case month
    case year
}