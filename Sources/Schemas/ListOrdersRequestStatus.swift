import Foundation

public enum ListOrdersRequestStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case completed
    case canceled
    case failed
}