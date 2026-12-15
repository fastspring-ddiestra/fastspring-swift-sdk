import Foundation

public enum ListOrdersRequestScope: String, Codable, Hashable, CaseIterable, Sendable {
    case all
    case live
    case test
}