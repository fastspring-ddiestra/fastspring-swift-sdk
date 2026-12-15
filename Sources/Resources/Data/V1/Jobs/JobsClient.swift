import Foundation

public final class JobsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns a list of all jobs and their status.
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
    ///     _ = try await client.data.v1.jobs.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(requestOptions: RequestOptions? = nil) async throws -> GetJobsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/data/v1/jobs",
            requestOptions: requestOptions,
            responseType: GetJobsResponse.self
        )
    }

    /// Returns the details of an existing job with the given `job_id`.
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
    ///     _ = try await client.data.v1.jobs.retrieve(jobId: "JOBABCDEFGHIJKLMNOPQRS1TUVWX")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter jobId: A unique identifier for the job.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(jobId: String, requestOptions: RequestOptions? = nil) async throws -> GetJobIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/data/v1/jobs/\(jobId)",
            requestOptions: requestOptions,
            responseType: GetJobIdResponse.self
        )
    }
}