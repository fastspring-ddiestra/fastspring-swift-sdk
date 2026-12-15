import Foundation

/// ID of the cancel reason selected during cancellation.
///
///
/// If `reasonId` is provided, it overrides `reasonName`.
///
///
/// Each ID corresponds to a predefined system reason name:
///   - 1 – cost
///   - 2 – need
///   - 3 – usability
///   - 4 – support
///   - 5 – integration
///   - 6 – alternative
///   - 7 – other
public enum CreateResponseRequestCancelSurveyReasonId: String, Codable, Hashable, CaseIterable, Sendable {
    case one = "1"
    case two = "2"
    case three = "3"
    case four = "4"
    case five = "5"
    case six = "6"
    case seven = "7"
}