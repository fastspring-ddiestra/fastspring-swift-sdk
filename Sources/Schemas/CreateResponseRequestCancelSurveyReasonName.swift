import Foundation

/// Optional. Used only if `reasonId` is not provided. Must exactly match a valid reason name.
public enum CreateResponseRequestCancelSurveyReasonName: String, Codable, Hashable, CaseIterable, Sendable {
    case cost
    case need
    case usability
    case support
    case integration
    case alternative
    case other
}