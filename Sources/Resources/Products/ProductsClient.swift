import Foundation

public final class ProductsClient: Sendable {
    public let offers: OffersClient
    public let price: PriceClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.offers = OffersClient(config: config)
        self.price = PriceClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns a list of all product path IDs.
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
    ///     _ = try await client.products.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(requestOptions: RequestOptions? = nil) async throws -> GetAllProducts {
        return try await httpClient.performRequest(
            method: .get,
            path: "/products",
            requestOptions: requestOptions,
            responseType: GetAllProducts.self
        )
    }

    /// Creates products or updates existing products.
    ///
    /// If you are creating products in bulk, you can add up to 300 at a time.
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
    ///     _ = try await client.products.createOrUpdate(request: .init(products: [
    ///         CreateoneormorenewproductsRequestProductsItem(
    ///             product: "new-laptop",
    ///             display: CreateoneormorenewproductsRequestProductsItemDisplay(
    ///                 en: "New Laptop"
    ///             ),
    ///             pricing: CreateoneormorenewproductsRequestProductsItemPricing(
    ///                 price: CreateoneormorenewproductsRequestProductsItemPricingPrice(
    ///                     usd: 444.99,
    ///                     eur: 899.99
    ///                 ),
    ///                 trial: 14,
    ///                 interval: .month,
    ///                 intervalLength: 1,
    ///                 quantityBehavior: .allow,
    ///                 paymentCollected: true,
    ///                 paidTrial: false,
    ///                 quantityDiscounts: [
    ///                     "10": CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue.double(
    ///                         25
    ///                     )
    ///                 ],
    ///                 discountReason: CreateoneormorenewproductsRequestProductsItemPricingDiscountReason(
    ///                     en: "Seasonal Promotion"
    ///                 ),
    ///                 discountDuration: 1,
    ///                 reminderNotification: CreateoneormorenewproductsRequestProductsItemPricingReminderNotification(
    ///                     enabled: true,
    ///                     interval: .day,
    ///                     intervalLength: 3
    ///                 ),
    ///                 overdueNotification: CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification(
    ///                     enabled: true,
    ///                     interval: .day,
    ///                     intervalLength: 3,
    ///                     amount: 10
    ///                 ),
    ///                 cancellation: CreateoneormorenewproductsRequestProductsItemPricingCancellation(
    ///                     interval: .month,
    ///                     intervalLength: 2
    ///                 )
    ///             ),
    ///             badge: CreateoneormorenewproductsRequestProductsItemBadge(
    ///                 en: "Best Value"
    ///             ),
    ///             rank: 1,
    ///             description: CreateoneormorenewproductsRequestProductsItemDescription(
    ///                 summary: CreateoneormorenewproductsRequestProductsItemDescriptionSummary(
    ///                     en: "A lightweight, high-performance laptop."
    ///                 ),
    ///                 action: CreateoneormorenewproductsRequestProductsItemDescriptionAction(
    ///                     en: "Buy now to experience unparalleled portability."
    ///                 ),
    ///                 full: CreateoneormorenewproductsRequestProductsItemDescriptionFull(
    ///                     en: "The New Laptop is designed for students and professionals on the go."
    ///                 )
    ///             ),
    ///             fulfillment: CreateoneormorenewproductsRequestProductsItemFulfillment(
    ///                 instructions: CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions(
    ///                     en: "Ships within 2-3 business days.",
    ///                     es: "Se envía en 2-3 días hábiles."
    ///                 )
    ///             ),
    ///             image: "https://example.com/images/new-laptop.jpg",
    ///             format: .digital,
    ///             sku: "sku-98765",
    ///             attributes: CreateoneormorenewproductsRequestProductsItemAttributes(
    ///                 color: "Silver",
    ///                 storage: "512GB SSD"
    ///             )
    ///         )
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdate(request: Requests.CreateoneormorenewproductsRequest, requestOptions: RequestOptions? = nil) async throws -> CreateOrUpdateProductsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/products",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateOrUpdateProductsResponse.self
        )
    }

    /// Retrieves the details of an existing product with the given `product_path`.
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
    ///     _ = try await client.products.retrieve(productPath: "premium-laptop")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter productPath: Unique identifier to reference a specific product, also known as the product path ID.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(productPath: String, requestOptions: RequestOptions? = nil) async throws -> GetProductsByPth {
        return try await httpClient.performRequest(
            method: .get,
            path: "/products/\(productPath)",
            requestOptions: requestOptions,
            responseType: GetProductsByPth.self
        )
    }

    /// Deletes a product with the given `product_path`.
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
    ///     _ = try await client.products.delete(productPath: "premium-laptop")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter productPath: Unique identifier to reference a specific product, also known as the product path ID.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(productPath: String, requestOptions: RequestOptions? = nil) async throws -> DeleteProductSuccessResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/products/\(productPath)",
            requestOptions: requestOptions,
            responseType: DeleteProductSuccessResponse.self
        )
    }

    /// Preview estimated indirect taxes (VAT, GST, sales tax) for products before checkout.
    ///
    /// Returns per-item details:
    /// - `jurisdiction`, `taxType`, `taxRate`, `taxPercent`, `taxPrice`, and localized display amounts.
    ///
    /// Send requests as one or more country/currency groups:
    /// - U.S. groups: include `zip` at the **group level** to compute sales tax. If omitted, the response may return `taxRate: 0` and `taxPrice: 0`. ZIP is only supported at the group level.
    /// - Pricing:
    ///
    ///   - Virtual/non-catalog items: `pricing.price` is required.
    ///   - Catalog items: if `pricing.price` (or `price`) is provided, it overrides the catalog price for the preview.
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
    ///     _ = try await client.products.previewTax(request: .init(groups: [
    ///         TaxGroup(
    ///             country: "US",
    ///             currency: "USD",
    ///             zip: "35006",
    ///             items: [
    ///                 TaxGroupItem(
    ///                     product: "virtual-coaching",
    ///                     pricing: TaxGroupItemPricing(
    ///                         price: 299
    ///                     )
    ///                 )
    ///             ]
    ///         )
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func previewTax(request: Requests.TaxRequest, requestOptions: RequestOptions? = nil) async throws -> TaxResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/products/tax",
            body: request,
            requestOptions: requestOptions,
            responseType: TaxResponse.self
        )
    }
}