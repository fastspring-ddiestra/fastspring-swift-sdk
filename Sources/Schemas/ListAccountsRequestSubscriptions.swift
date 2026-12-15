import Foundation

public enum ListAccountsRequestSubscriptions: String, Codable, Hashable, CaseIterable, Sendable {
    case active
    case ended
    case canceled
    case started
}