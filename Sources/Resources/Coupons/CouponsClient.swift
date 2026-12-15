import Foundation

public final class CouponsClient: Sendable {
    public let codes: CodesClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.codes = CodesClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns an array of all coupon path identifiers.
    ///
    /// **Note:** Returns path identifiers only — not full coupon objects.
    /// Use `GET /coupons/{coupon_id}` to retrieve full details for a specific
    /// coupon. Expansion is not supported on this endpoint.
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
    ///     _ = try await client.coupons.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(requestOptions: RequestOptions? = nil) async throws -> ListCouponsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/coupons",
            requestOptions: requestOptions,
            responseType: ListCouponsResponse.self
        )
    }

    /// Creates a new coupon or updates an existing one. The operation is
    /// determined automatically based on whether the `coupon` path identifier
    /// already exists — no separate update endpoint is required.
    ///
    /// The `action` field in the response confirms which operation was
    /// performed: `coupon.create` or `coupon.update`.
    ///
    /// **Warning:** Including the `codes` array in an update request
    /// permanently replaces all existing codes. Omit the `codes` field to
    /// preserve existing codes.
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
    ///     _ = try await client.coupons.create(request: .init(
    ///         coupon: "summer-sale-2026",
    ///         orderLevelDiscount: true,
    ///         discount: DiscountConfig(
    ///             type: .flat,
    ///             amount: DiscountConfigAmount(
    ///                 usd: 10,
    ///                 eur: 9,
    ///                 gbp: 8
    ///             )
    ///         ),
    ///         reason: CouponRequestReason(
    ///             en: "Summer Sale — $10 off your order"
    ///         ),
    ///         limit: 500,
    ///         available: Availability(
    ///             start: "2026-06-01",
    ///             end: "2026-08-31"
    ///         ),
    ///         codes: [
    ///             "SUMMER10"
    ///         ]
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CouponRequest, requestOptions: RequestOptions? = nil) async throws -> CreateCouponsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/coupons",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateCouponsResponse.self
        )
    }

    /// Returns full details for a specific coupon by its path identifier.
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
    ///     _ = try await client.coupons.retrieve(couponId: "summer-sale-2026")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter couponId: The unique path identifier for the coupon.
    /// - Parameter expand: When `true`, expands product path identifiers to full product objects in the `products` array of the response.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(couponId: String, expand: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> CouponResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/coupons/\(couponId)",
            queryParams: [
                "expand": expand.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: CouponResponse.self
        )
    }

    /// Adds new codes to an existing coupon. This operation is additive —
    /// existing codes are preserved and the new codes are appended.
    ///
    /// **Code handling**
    ///
    /// - **Case:** Codes are normalized to uppercase on storage. `summer10`
    ///   and `SUMMER10` are treated as the same code.
    /// - **Duplicates:** Duplicate codes within a single request are
    ///   accepted without error and echoed verbatim in the response, but
    ///   storage silently dedupes to a single entry per unique
    ///   (case-insensitive) code. Call
    ///   `GET /coupons/{coupon_id}/codes` after a write to confirm the
    ///   stored state.
    /// - **Format:** Codes must contain only alphanumeric characters,
    ///   hyphens, and underscores. Spaces and other special characters
    ///   are rejected.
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
    ///     _ = try await client.coupons.createCodes(
    ///         couponId: "summer-sale-2026",
    ///         request: .init(codes: [
    ///             "SUMMER10",
    ///             "SUMMER20",
    ///             "SUMMER30"
    ///         ])
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter couponId: The unique path identifier for the coupon.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createCodes(couponId: String, request: Requests.AddCodesRequest, requestOptions: RequestOptions? = nil) async throws -> AddCodesSuccessResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/coupons/\(couponId)",
            body: request,
            requestOptions: requestOptions,
            responseType: AddCodesSuccessResponse.self
        )
    }

    /// Permanently deletes a coupon by its path identifier.
    ///
    /// **Warning:** A coupon cannot be deleted while it has active codes.
    /// Remove all codes first using `DELETE /coupons/{coupon_id}/codes`,
    /// then delete the coupon.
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
    ///     _ = try await client.coupons.delete(couponId: "summer-sale-2026")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter couponId: The unique path identifier for the coupon.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(couponId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteCouponSuccessResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/coupons/\(couponId)",
            requestOptions: requestOptions,
            responseType: DeleteCouponSuccessResponse.self
        )
    }
}