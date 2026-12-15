import Foundation

public enum ListSubscriptionsRequestEvent: String, Codable, Hashable, CaseIterable, Sendable {
    case canceled
    case charged
    case created
    case deactivated
    case trialended
    case trialstarted
}