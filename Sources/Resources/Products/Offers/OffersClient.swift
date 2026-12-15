import Foundation

public final class OffersClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Retrieves product offers based on a specific `product_path` and offer type.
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
    ///     _ = try await client.products.offers.retrieve(productPath: "basic-laptop")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter productPath: Unique identifier to reference a specific product, also known as the product path ID.
    /// - Parameter type: A specific type of offer available for the product.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(productPath: String, type: RetrieveOffersRequestType? = nil, requestOptions: RequestOptions? = nil) async throws -> GetAllOffersforProductByOfferTypeSuccessResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/products/offers/\(productPath)",
            queryParams: [
                "type": type.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: GetAllOffersforProductByOfferTypeSuccessResponse.self
        )
    }

    /// Creates product offers or updates existing product offers.
    ///
    /// You can configure product offers to enhance the customer shopping experience by suggesting complementary or alternative products.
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
    ///     _ = try await client.products.offers.createOrUpdate(
    ///         productPath: "premium-laptop",
    ///         request: .init(products: [
    ///             CreateorupdateProductOffersRequestProductsItem(
    ///                 product: "premium-keyboard",
    ///                 offers: [
    ///                     CreateorupdateProductOffersRequestProductsItemOffersItem(
    ///                         type: .crossSell,
    ///                         display: CreateorupdateProductOffersRequestProductsItemOffersItemDisplay(
    ///                             en: "Discover our complementary products to maximize your results."
    ///                         ),
    ///                         items: [
    ///                             "wireless-mouse",
    ///                             "keyboard-cover"
    ///                         ]
    ///                     ),
    ///                     CreateorupdateProductOffersRequestProductsItemOffersItem(
    ///                         type: .addon,
    ///                         display: CreateorupdateProductOffersRequestProductsItemOffersItemDisplay(
    ///                             en: "Enhance your experience with additional features."
    ///                         ),
    ///                         items: [
    ///                             "extra-storage"
    ///                         ]
    ///                     ),
    ///                     CreateorupdateProductOffersRequestProductsItemOffersItem(
    ///                         type: .upsell,
    ///                         display: CreateorupdateProductOffersRequestProductsItemOffersItemDisplay(
    ///                             en: "Upgrade to the premium version for more features."
    ///                         ),
    ///                         items: [
    ///                             "premium-laptop"
    ///                         ]
    ///                     ),
    ///                     CreateorupdateProductOffersRequestProductsItemOffersItem(
    ///                         type: .downsell,
    ///                         display: CreateorupdateProductOffersRequestProductsItemOffersItemDisplay(
    ///                             en: "Switch to a more affordable version of the product."
    ///                         ),
    ///                         items: [
    ///                             "basic-laptop"
    ///                         ]
    ///                     )
    ///                 ]
    ///             )
    ///         ])
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter productPath: Unique identifier to reference a specific product, also known as the product path ID.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdate(productPath: String, request: Requests.CreateorupdateProductOffersRequest, requestOptions: RequestOptions? = nil) async throws -> ProductOffersResponses {
        return try await httpClient.performRequest(
            method: .post,
            path: "/products/offers/\(productPath)",
            body: request,
            requestOptions: requestOptions,
            responseType: ProductOffersResponses.self
        )
    }
}