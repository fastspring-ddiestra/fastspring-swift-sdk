import Foundation

public enum ListHistorySubscriptionsRequestScope: String, Codable, Hashable, CaseIterable, Sendable {
    case basePlan = "base_plan"
    case addOn = "add_on"
}