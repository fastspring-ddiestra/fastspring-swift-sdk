import Foundation

public final class DownloadsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Downloads a report with the given `job_id`.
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
    ///     _ = try await client.data.v1.downloads.retrieve(jobId: "job_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter jobId: A unique identifier for the job.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(jobId: String, requestOptions: RequestOptions? = nil) async throws -> String {
        return try await httpClient.performRequest(
            method: .get,
            path: "/data/v1/downloads/\(jobId)",
            requestOptions: requestOptions,
            responseType: String.self
        )
    }
}