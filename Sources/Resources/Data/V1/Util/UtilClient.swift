import Foundation

public final class UtilClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Resets the cache for data service endpoints.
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
    ///     _ = try await client.data.v1.util.resetCache()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func resetCache(requestOptions: RequestOptions? = nil) async throws -> String {
        return try await httpClient.performRequest(
            method: .get,
            path: "/data/v1/util/cache",
            requestOptions: requestOptions,
            responseType: String.self
        )
    }
}