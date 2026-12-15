import Foundation

/// Indicates whether the coupon was created or updated. Use this field to determine which operation was performed.
public enum UpsertSuccessResponseAction: String, Codable, Hashable, CaseIterable, Sendable {
    case couponCreate = "coupon.create"
    case couponUpdate = "coupon.update"
}