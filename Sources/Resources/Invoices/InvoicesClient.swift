import Foundation

public final class InvoicesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates and finalizes a new invoice with custom contacts, items, pricing, and optional payment configuration.
    ///
    /// This endpoint returns a detailed invoice object, including totals, payment URLs, and contact metadata, based on the request body provided.      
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
    ///     _ = try await client.invoices.create(request: .init(
    ///         currencyCode: "USD",
    ///         languageCode: "en",
    ///         autoConvertPaymentCurrency: true,
    ///         contacts: [
    ///             InvoiceRequestContactsItem(
    ///                 contactType: .deliverTo,
    ///                 contact: InvoiceRequestContact(
    ///                     email: "recipient@example.com",
    ///                     firstName: "John",
    ///                     lastName: "Smith",
    ///                     phoneNumber: "+1 555 000-0001",
    ///                     companyName: "Example Company",
    ///                     website: "https://example.com"
    ///                 ),
    ///                 address: InvoiceRequestContactsItemAddress(
    ///                     addressLine1: "123 Main Street",
    ///                     addressLine2: "Suite 100",
    ///                     city: "Metropolis",
    ///                     postalCode: "12345",
    ///                     country: "US"
    ///                 ),
    ///                 organization: InvoiceRequestContactsItemOrganization(
    ///                     organizationName: "Example Company",
    ///                     organizationType: "S Corporation"
    ///                 )
    ///             ),
    ///             InvoiceRequestContactsItem(
    ///                 contactType: .billTo,
    ///                 contact: InvoiceRequestContact(
    ///                     email: "billing@example.com",
    ///                     firstName: "Jane",
    ///                     lastName: "Doe",
    ///                     phoneNumber: "+1 555 000-0002",
    ///                     companyName: "Sample Corp",
    ///                     website: "https://samplecorp.example",
    ///                     fullName: "Jane Doe"
    ///                 ),
    ///                 address: InvoiceRequestContactsItemAddress(
    ///                     addressLine1: "456 Elm Street",
    ///                     addressLine2: "Building B",
    ///                     city: "Gotham",
    ///                     region: "CA",
    ///                     postalCode: "90210",
    ///                     country: "US"
    ///                 ),
    ///                 organization: InvoiceRequestContactsItemOrganization(
    ///                     organizationName: "Sample Corp",
    ///                     organizationType: "Corporation",
    ///                     organizationReference: "REF-001"
    ///                 )
    ///             )
    ///         ],
    ///         dueDate: try! Date("2026-12-01T00:00:00Z", strategy: .iso8601),
    ///         invoiceNote: "Sample invoice note for reference.",
    ///         invoiceItems: [
    ///             InvoiceRequestInvoiceItemsItem(
    ///                 productPath: "sample-product",
    ///                 quantity: 4,
    ///                 sku: "SKU-123",
    ///                 useCatalogPricing: true,
    ///                 display: "Sample Product Display Name",
    ///                 summary: "Short product summary here.",
    ///                 extendedItemDescription: "Extended product description with additional details."
    ///             )
    ///         ],
    ///         paymentMethod: "CARD",
    ///         mode: .test,
    ///         tagsJson: "{\"costCenter\": \"CC-1042\", \"purchaseOrder\": \"PO-2026-Q2-0042\"}"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.InvoiceRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicePostResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/invoices/paymentInvoice",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicePostResponse.self
        )
    }

    /// Retrieves the full details of an invoice using its unique `invoiceId`.
    ///
    /// This endpoint returns all invoice metadata, contacts, items, organization info, and calculated financial totals including tax, discount, and shipping.    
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
    ///     _ = try await client.invoices.retrieve(invoiceId: "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter invoiceId: The unique identifier of the invoice to retrieve.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(invoiceId: String, requestOptions: RequestOptions? = nil) async throws -> InvoiceGetResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/invoices/\(invoiceId)",
            requestOptions: requestOptions,
            responseType: InvoiceGetResponse.self
        )
    }
}