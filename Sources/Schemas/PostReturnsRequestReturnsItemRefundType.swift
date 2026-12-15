import Foundation

/// Type of refund. Defaults to `FULL` if omitted.
public enum PostReturnsRequestReturnsItemRefundType: String, Codable, Hashable, CaseIterable, Sendable {
    case full = "FULL"
    case partial = "PARTIAL"
}