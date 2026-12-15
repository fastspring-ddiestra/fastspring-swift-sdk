import Foundation

public enum RetrieveSubscriptionsRequestScope: String, Codable, Hashable, CaseIterable, Sendable {
    case all
    case live
    case test
}