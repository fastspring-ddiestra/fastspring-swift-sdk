import Foundation

/// Predefined name for the cancel reason.
public enum CancelReasonName: String, Codable, Hashable, CaseIterable, Sendable {
    case cost
    case need
    case usability
    case support
    case integration
    case alternative
    case other
}