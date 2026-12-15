import Foundation

public final class CotermClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates a new co-term group for eligible subscriptions under the same account.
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
    ///     _ = try await client.subscriptions.coterm.create(request: .init(
    ///         accountId: "Mn7Op8Qr9St0Uv1Wx2Yz3A",
    ///         coTermGroup: CreateCoTermGroupRequestCoTermGroup(
    ///
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateCoTermGroupRequest, requestOptions: RequestOptions? = nil) async throws -> CoTermCreateResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/coterm",
            body: request,
            requestOptions: requestOptions,
            responseType: CoTermCreateResponse.self
        )
    }

    /// Retrieves details for a specific co-term group using its ID.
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
    ///     _ = try await client.subscriptions.coterm.retrieve(cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter cotermGroupId: Unique identifier for the co-term group.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(cotermGroupId: String, requestOptions: RequestOptions? = nil) async throws -> CoTermDetailResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/subscriptions/coterm/\(cotermGroupId)",
            requestOptions: requestOptions,
            responseType: CoTermDetailResponse.self
        )
    }

    /// Add or remove subscriptions from an existing co-term group.
    ///
    /// Use the `action` parameter to specify "ADD" or "REMOVE".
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
    ///     _ = try await client.subscriptions.coterm.update(
    ///         cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL",
    ///         request: .init(
    ///             action: .add,
    ///             subscriptions: [
    ///                 "Fg2Hi3Jk4Lm5No6Pq7Rs8T"
    ///             ]
    ///         )
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter cotermGroupId: Unique identifier for the co-term group.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(cotermGroupId: String, request: Requests.UpdateCoTermGroupRequest, requestOptions: RequestOptions? = nil) async throws -> CoTermUpdateResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/coterm/\(cotermGroupId)",
            body: request,
            requestOptions: requestOptions,
            responseType: CoTermUpdateResponse.self
        )
    }

    /// Dissolves the co-term group. 
    ///
    /// Subscriptions are ungrouped and their status is set to "Opted Out". This does not cancel the subscriptions, only the grouping.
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
    ///     _ = try await client.subscriptions.coterm.delete(cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter cotermGroupId: Unique identifier for the co-term group.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(cotermGroupId: String, requestOptions: RequestOptions? = nil) async throws -> CoTermDeleteResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/subscriptions/coterm/\(cotermGroupId)",
            requestOptions: requestOptions,
            responseType: CoTermDeleteResponse.self
        )
    }

    /// Calculates proration, tax, and next charge amounts for a co-term group without executing the changes.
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
    ///     _ = try await client.subscriptions.coterm.estimate(cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter cotermGroupId: Unique identifier for the co-term group.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func estimate(cotermGroupId: String, requestOptions: RequestOptions? = nil) async throws -> CoTermEstimateResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/coterm/\(cotermGroupId)/estimate",
            requestOptions: requestOptions,
            responseType: CoTermEstimateResponse.self
        )
    }

    /// Finalizes the co-term group and applies billing changes.
    ///
    /// This operation generates an Order ID and returns the new aligned billing period dates for the group.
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
    ///     _ = try await client.subscriptions.coterm.execute(cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter cotermGroupId: Unique identifier for the co-term group.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func execute(cotermGroupId: String, requestOptions: RequestOptions? = nil) async throws -> CoTermExecutionResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/coterm/\(cotermGroupId)/execute",
            requestOptions: requestOptions,
            responseType: CoTermExecutionResponse.self
        )
    }
}