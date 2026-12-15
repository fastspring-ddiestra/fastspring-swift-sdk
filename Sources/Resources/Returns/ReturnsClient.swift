import Foundation

public final class ReturnsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates an order return request for full, partial, or combined refunds and returns processing details for each requested return.
    ///
    /// Use the **Examples** dropdown in the **Try It!** panel to select a request body:
    ///
    ///
    ///   | Example           | Description                                                                                         |
    ///   |-------------------|-----------------------------------------------------------------------------------------------------|
    ///   | **Full return**   | Submits a full refund for the specified order, returning 100% of its value without item‑level details. |
    ///   | **Partial return**| Issues a partial refund for the specified order, refunding only the listed items and amounts.       |
    ///   | **Combined return**| Mixes modes: one order is fully refunded, while another gets a partial refund on specified items.  |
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
    ///     _ = try await client.returns.create(request: .init(returns: [
    ///         PostReturnsRequestReturnsItem(
    ///             order: "abCdE1FGH2Hij3KLMnOpqR",
    ///             reason: .duplicateOrder,
    ///             note: "As requested by customer",
    ///             notification: .original,
    ///             refundType: .full
    ///         )
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.PostReturnsRequest, requestOptions: RequestOptions? = nil) async throws -> PostReturnsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/returns",
            body: request,
            requestOptions: requestOptions,
            responseType: PostReturnsResponse.self
        )
    }

    /// Retrieves the details of one or more returns.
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
    ///     _ = try await client.returns.retrieve(returnId: "aBCDE12fGH3iJkL4mNOpqr")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter returnId: Unique identifier to reference a specific return.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(returnId: String, requestOptions: RequestOptions? = nil) async throws -> GetReturnsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/returns/\(returnId)",
            requestOptions: requestOptions,
            responseType: GetReturnsResponse.self
        )
    }
}