import Foundation

public final class PriceClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns all prices for all products, including product discount details.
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
    ///     _ = try await client.products.price.list(
    ///         country: "US",
    ///         currency: "USD"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter country: The country for which the product price is being requested. This helps filter pricing based on the country's specific pricing rules or regional offers (e.g., "US", "DE").
    /// - Parameter currency: The currency in which the product price should be displayed. This allows the system to return the price in a specific currency (e.g., "USD", "EUR").
    /// - Parameter limit: Limits the number of objects returned per page (default limit is 50).
    /// - Parameter page: Specifies the page number of results to be returned; used together with limit to control pagination.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(country: String? = nil, currency: String? = nil, limit: Int? = nil, page: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetAllProductPriceSuccessResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/products/price",
            queryParams: [
                "country": country.map { .string($0) }, 
                "currency": currency.map { .string($0) }, 
                "limit": limit.map { .int($0) }, 
                "page": page.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetAllProductPriceSuccessResponse.self
        )
    }

    /// Retrieves prices for a specific product with the given `product_path`, including product discount details.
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
    ///     _ = try await client.products.price.retrieve(
    ///         productPath: "basic-laptop",
    ///         country: "US",
    ///         currency: "USD"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter productPath: Unique identifier to reference a specific product, also known as the product path ID.
    /// - Parameter country: The country for which the product price is being requested. This helps filter pricing based on the country's specific pricing rules or regional offers (e.g., "US", "DE").
    /// - Parameter currency: The currency in which the product price should be displayed. This allows the system to return the price in a specific currency (e.g., "USD", "EUR").
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(productPath: String, country: String? = nil, currency: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetProductPriceSuccessResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/products/price/\(productPath)",
            queryParams: [
                "country": country.map { .string($0) }, 
                "currency": currency.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetProductPriceSuccessResponse.self
        )
    }
}