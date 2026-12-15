import Foundation

/// Reason code for the return. The `reason` key in the request body accepts the following 10 unique values:
///
/// | **Key**                      | **Reason**                                 |
/// |------------------------------|--------------------------------------------|
/// | `TAX_REFUND`                 | Tax return                                 |
/// | `PRODUCT_NOT_RECEIVED`       | Product not received                       |
/// | `PRODUCT_DIFFERENCE`         | Product not as expected                    |
/// | `FRAUD`                      | Fraudulent transaction                     |
/// | `ORDER_ERROR`                | Incorrect order or order error             |
/// | `DISCOUNT`                   | Discount or coupon                         |
/// | `DUPLICATE_ORDER`            | Duplicate order                            |
/// | `COMPATIBILITY_ISSUE`        | Compatibility issue                        |
/// | `OTHER`                      | Other reason                               |
/// | `NONE`                       | None                                       |
///
/// If your payload contains a value that doesn't match those in this table, FastSpring will still create the return but insert `None` as the reason for the return.
public enum PostReturnsRequestReturnsItemReason: String, Codable, Hashable, CaseIterable, Sendable {
    case compatibilityIssue = "COMPATIBILITY_ISSUE"
    case discount = "DISCOUNT"
    case duplicateOrder = "DUPLICATE_ORDER"
    case fraud = "FRAUD"
    case orderError = "ORDER_ERROR"
    case productDifference = "PRODUCT_DIFFERENCE"
    case productNotReceived = "PRODUCT_NOT_RECEIVED"
    case taxRefund = "TAX_REFUND"
    case other = "OTHER"
    case none = "NONE"
}