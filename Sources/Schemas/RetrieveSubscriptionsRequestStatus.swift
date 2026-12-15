import Foundation

public enum RetrieveSubscriptionsRequestStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case active
    case canceled
    case deactivated
    case overdue
    case trial
}