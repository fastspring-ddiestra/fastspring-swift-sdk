import Foundation

public final class QuotesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns a list of your quotes.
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
    ///     _ = try await client.quotes.list(
    ///         createdEmail: "jane.doe@example.com",
    ///         onlyQuoteId: true
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter createdEmail: Email address of the user who created the quote.
    /// - Parameter onlyQuoteId: If set to `true`, only the quote ID is returned in the response.
    /// - Parameter statuses: Filter results by specific status values.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(createdEmail: String? = nil, onlyQuoteId: Bool? = nil, statuses: [ListQuotesRequestStatusesItem]? = nil, requestOptions: RequestOptions? = nil) async throws -> ListAllQuotesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/quotes",
            queryParams: [
                "createdEmail": createdEmail.map { .string($0) }, 
                "onlyQuoteId": onlyQuoteId.map { .bool($0) }, 
                "statuses": statuses.map { .unknown($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListAllQuotesResponse.self
        )
    }

    /// Creates a new quote with an open status.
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
    ///     _ = try await client.quotes.create(request: .init(
    ///         items: [
    ///             CreateQuoteRequestItemsItem(
    ///                 product: "add-on-subscription"
    ///             )
    ///         ],
    ///         name: "Name of the quote",
    ///         recipient: CreateQuoteRequestRecipient(
    ///             email: "jane.doe@example.com",
    ///             first: "Jane",
    ///             last: "Doe"
    ///         ),
    ///         recipientAddress: CreateQuoteRequestRecipientAddress(
    ///             country: "US",
    ///             postalCode: "12345"
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateQuoteRequest, requestOptions: RequestOptions? = nil) async throws -> Quote {
        return try await httpClient.performRequest(
            method: .post,
            path: "/quotes",
            body: request,
            requestOptions: requestOptions,
            responseType: Quote.self
        )
    }

    /// Retrieves the details of an existing quote with the given `quote_id`.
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
    ///     _ = try await client.quotes.retrieve(quoteId: "AB1CD23EFG45H6IJKLMNOPQ78R9S")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter quoteId: A unique identifier for the quote.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(quoteId: String, requestOptions: RequestOptions? = nil) async throws -> Quote {
        return try await httpClient.performRequest(
            method: .get,
            path: "/quotes/\(quoteId)",
            requestOptions: requestOptions,
            responseType: Quote.self
        )
    }

    /// Updates an existing quote with the given `quote_id` by setting the values of the request body passed. Any properties not provided will be left unchanged.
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
    ///     _ = try await client.quotes.update(
    ///         quoteId: "AB1CD23EFG45H6IJKLMNOPQ78R9S",
    ///         request: .init(
    ///             currency: "USD",
    ///             expirationDateDays: 30,
    ///             fulfillmentTerm: .onPayment,
    ///             items: [
    ///                 UpdateQuoteRequestItemsItem(
    ///                     product: "add-on-subscription"
    ///                 )
    ///             ],
    ///             name: "Name of the quote",
    ///             recipient: UpdateQuoteRequestRecipient(
    ///                 email: "jane.doe@example.com",
    ///                 first: "Jane",
    ///                 last: "Doe"
    ///             ),
    ///             recipientAddress: UpdateQuoteRequestRecipientAddress(
    ///                 country: "US",
    ///                 postalCode: "12345"
    ///             )
    ///         )
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter quoteId: A unique identifier for the quote.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(quoteId: String, request: Requests.UpdateQuoteRequest, requestOptions: RequestOptions? = nil) async throws -> Quote {
        return try await httpClient.performRequest(
            method: .put,
            path: "/quotes/\(quoteId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Quote.self
        )
    }

    /// Cancels a quote with the given `quote_id` and sets the status to `CANCELED`. Once canceled, the quote link is no longer available.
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
    ///     _ = try await client.quotes.cancel(quoteId: "AB1CD23EFG45H6IJKLMNOPQ78R9S")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter quoteId: A unique identifier for the quote.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func cancel(quoteId: String, requestOptions: RequestOptions? = nil) async throws -> Quote {
        return try await httpClient.performRequest(
            method: .post,
            path: "/quotes/\(quoteId)/cancel",
            requestOptions: requestOptions,
            responseType: Quote.self
        )
    }
}