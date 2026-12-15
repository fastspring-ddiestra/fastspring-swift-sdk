import Foundation

/// Field to sort by. Options include:
/// - `creationTime`: Time the survey was submitted
/// - `reasonId`: Cancel reason ID
public enum QueryResponseRequestSortingField: String, Codable, Hashable, CaseIterable, Sendable {
    case creationTime
    case reasonId
}