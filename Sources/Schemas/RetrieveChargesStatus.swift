import Foundation

/// The status of the charge.
public enum RetrieveChargesStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case successful
    case failed
}