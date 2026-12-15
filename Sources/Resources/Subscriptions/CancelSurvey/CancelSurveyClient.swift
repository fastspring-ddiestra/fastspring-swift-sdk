import Foundation

public final class CancelSurveyClient: Sendable {
    public let response: ResponseClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.response = ResponseClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Retrieves the cancel survey state for a specific `subscriptionId`.
    /// - If the subscription is **active**, returns the full list of cancel reasons for display.
    ///
    /// - If the subscription is **already canceled**, returns the selected reason, feedback, and language used during cancellation.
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
    ///     _ = try await client.subscriptions.cancelSurvey.retrieve(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier of the subscription.
    /// - Parameter lang: Language code for localization.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(subscriptionId: String, lang: RetrieveCancelSurveyRequestLang? = nil, requestOptions: RequestOptions? = nil) async throws -> CancelSurveyResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/subscriptions/cancelSurvey/reasons/\(subscriptionId)",
            queryParams: [
                "lang": lang.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: CancelSurveyResponse.self
        )
    }
}