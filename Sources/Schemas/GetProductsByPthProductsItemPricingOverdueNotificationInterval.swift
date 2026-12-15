import Foundation

/// Interval for overdue notifications.
public enum GetProductsByPthProductsItemPricingOverdueNotificationInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case day
    case week
    case month
    case year
}