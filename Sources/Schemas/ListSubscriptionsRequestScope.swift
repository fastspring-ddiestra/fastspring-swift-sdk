import Foundation

public enum ListSubscriptionsRequestScope: String, Codable, Hashable, CaseIterable, Sendable {
    case all
    case live
    case test
}