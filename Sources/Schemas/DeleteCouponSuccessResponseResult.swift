import Foundation

/// `success`, or `error` when the operation failed. These errors return `200 OK` with the
/// reason in `error`: always check `result`.
public enum DeleteCouponSuccessResponseResult: String, Codable, Hashable, CaseIterable, Sendable {
    case success
    case error
}