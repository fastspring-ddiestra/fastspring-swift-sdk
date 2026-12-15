import Foundation

public enum ListSubscriptionsRequestStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case active
    case canceled
    case deactivated
    case overdue
    case trial
}