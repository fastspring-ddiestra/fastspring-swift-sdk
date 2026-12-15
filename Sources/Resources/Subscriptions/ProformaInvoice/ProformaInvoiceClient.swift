import Foundation

public final class ProformaInvoiceClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates a new proforma invoice that reflects changes you want to make to a subscription.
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
    ///     _ = try await client.subscriptions.proformaInvoice.create(request: .init(
    ///         subscription: "1abc2DE_FGhIjKLm3NoPQR",
    ///         product: "subscription1monthly",
    ///         prorate: false,
    ///         quantity: 2
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateProformaInvoiceRequest, requestOptions: RequestOptions? = nil) async throws -> ProformaCreateInvoiceResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/proformaInvoice",
            body: request,
            requestOptions: requestOptions,
            responseType: ProformaCreateInvoiceResponse.self
        )
    }

    /// Retrieves a proforma invoice for the given `subscription_id`.
    ///
    /// The invoice FastSpring returns provides an estimate of charges for the upcoming billing period, without taking into account any proposed changes to the plan.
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
    ///     _ = try await client.subscriptions.proformaInvoice.retrieve(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier for the subscription.
    /// - Parameter lang: Specify the language for the proforma invoice content. If not provided, defaults to the subscription's language or 'en'.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(subscriptionId: String, lang: RetrieveProformaInvoiceRequestLang? = nil, requestOptions: RequestOptions? = nil) async throws -> ProformaInvoiceResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/subscriptions/proformaInvoice/\(subscriptionId)",
            queryParams: [
                "lang": lang.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: ProformaInvoiceResponse.self
        )
    }
}