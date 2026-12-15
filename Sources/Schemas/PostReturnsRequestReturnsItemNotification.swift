import Foundation

/// Notify the customer of the return via email.
///
/// - `ORIGINAL` = Yes, notify the customer.
/// - `NONE` = No notification.
public enum PostReturnsRequestReturnsItemNotification: String, Codable, Hashable, CaseIterable, Sendable {
    case original = "ORIGINAL"
    case none = "NONE"
}