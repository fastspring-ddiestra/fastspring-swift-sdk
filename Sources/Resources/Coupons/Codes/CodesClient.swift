import Foundation

public final class CodesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns all codes associated with a coupon.
    ///
    /// **Note:** Use this endpoint to retrieve the full list of codes for
    /// coupons with more than 1,000 codes. The `GET /coupons/{coupon_id}`
    /// endpoint returns a maximum of 1,000 codes.
    ///
    /// ```swift
    /// import Foundation
    /// import DFS
    ///
    /// private func main() async throws {
    ///     let client = DFSClient(
    ///         username: "<username>",
    ///         password: "<password>"
    ///     )
    ///
    ///     _ = try await client.coupons.codes.list(couponId: "summer-sale-2026")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter couponId: The unique path identifier for the coupon.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(couponId: String, requestOptions: RequestOptions? = nil) async throws -> CouponCodesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/coupons/\(couponId)/codes",
            requestOptions: requestOptions,
            responseType: CouponCodesResponse.self
        )
    }

    /// Permanently deletes all codes for a coupon.
    ///
    /// **Warning:** After this operation, the coupon will have no active
    /// codes and cannot be applied at checkout until new codes are added
    /// via `POST /coupons/{coupon_id}`.
    ///
    /// ```swift
    /// import Foundation
    /// import DFS
    ///
    /// private func main() async throws {
    ///     let client = DFSClient(
    ///         username: "<username>",
    ///         password: "<password>"
    ///     )
    ///
    ///     _ = try await client.coupons.codes.delete(couponId: "summer-sale-2026")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter couponId: The unique path identifier for the coupon.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(couponId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteCodesSuccessResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/coupons/\(couponId)/codes",
            requestOptions: requestOptions,
            responseType: DeleteCodesSuccessResponse.self
        )
    }
}