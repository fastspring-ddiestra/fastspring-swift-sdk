import Foundation

/// Interval for reminder notifications.
public enum GetProductsByPthProductsItemPricingReminderNotificationInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case day
    case week
    case month
    case year
}