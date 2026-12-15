import Foundation

public final class V1Client: Sendable {
    public let jobs: JobsClient
    public let util: UtilClient
    public let downloads: DownloadsClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.jobs = JobsClient(config: config)
        self.util = UtilClient(config: config)
        self.downloads = DownloadsClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Generates a subscription report.
    ///
    /// You can apply filters on date range, country name, product name, and product path. For each filtered variable, you can define the columns you want to include in your report and how to group results.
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
    ///     _ = try await client.data.v1.generateSubscriptionReport(request: .init(
    ///         filter: GenerateSubscriptionReportRequestFilter(
    ///             startDate: CalendarDate("2026-10-01")!,
    ///             endDate: CalendarDate("2026-10-31")!
    ///         ),
    ///         reportColumns: [
    ///             "product_path",
    ///             "subscribers",
    ///             "mrr"
    ///         ],
    ///         groupBy: [
    ///             "product_path"
    ///         ],
    ///         pageCount: 10,
    ///         pageNumber: 1
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func generateSubscriptionReport(request: Requests.GenerateSubscriptionReportRequest, requestOptions: RequestOptions? = nil) async throws -> GenerateSubscriptionReportV1Response {
        return try await httpClient.performRequest(
            method: .post,
            path: "/data/v1/subscription",
            body: request,
            requestOptions: requestOptions,
            responseType: GenerateSubscriptionReportV1Response.self
        )
    }

    /// Generates a revenue report.
    ///
    /// You can apply filters on date range, country name, product name, and product path. For each filtered variable, you can define the columns you want to include in your report and how to group results.  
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
    ///     _ = try await client.data.v1.generateRevenueReport(request: .init(
    ///         filter: GenerateRevenueReportRequestFilter(
    ///             startDate: CalendarDate("2026-10-01")!,
    ///             endDate: CalendarDate("2026-10-31")!
    ///         ),
    ///         reportColumns: [
    ///             "Product_Path",
    ///             "Income_in_USD"
    ///         ],
    ///         groupBy: [
    ///             "Product_Path"
    ///         ],
    ///         pageCount: 10,
    ///         pageNumber: 1
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func generateRevenueReport(request: Requests.GenerateRevenueReportRequest, requestOptions: RequestOptions? = nil) async throws -> GenerateRevenueReportV1Response {
        return try await httpClient.performRequest(
            method: .post,
            path: "/data/v1/revenue",
            body: request,
            requestOptions: requestOptions,
            responseType: GenerateRevenueReportV1Response.self
        )
    }
}