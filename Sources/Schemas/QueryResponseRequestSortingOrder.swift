import Foundation

/// Sort direction.
public enum QueryResponseRequestSortingOrder: String, Codable, Hashable, CaseIterable, Sendable {
    case asc
    case desc
}