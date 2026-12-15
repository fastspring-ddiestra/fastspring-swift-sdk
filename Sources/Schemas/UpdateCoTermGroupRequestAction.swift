import Foundation

/// The operation to perform on the group.
public enum UpdateCoTermGroupRequestAction: String, Codable, Hashable, CaseIterable, Sendable {
    case add = "ADD"
    case remove = "REMOVE"
}