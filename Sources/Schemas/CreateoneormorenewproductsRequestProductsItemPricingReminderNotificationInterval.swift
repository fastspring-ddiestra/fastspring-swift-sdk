import Foundation

/// Interval for reminder notifications.
public enum CreateoneormorenewproductsRequestProductsItemPricingReminderNotificationInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case day
    case week
    case month
    case year
}