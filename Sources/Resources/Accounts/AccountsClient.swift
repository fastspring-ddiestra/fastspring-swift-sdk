import Foundation

public final class AccountsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns a list of your accounts.
    ///
    /// If no parameters are sent, the operation will return an array of account IDs.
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
    ///     _ = try await client.accounts.list(
    ///         email: "first.last@domain.com",
    ///         custom: "customKey",
    ///         global: "ab-Cd9e8F6ghiJ-Okl3M3n",
    ///         orderId: "aAB0cdefGHiJkL0m8n8OpQ",
    ///         orderReference: "ABC230906-7581-30108",
    ///         subscriptionId: "84a1bCDEf86g_-HijK_LMN",
    ///         products: "product-testing",
    ///         refunds: "true",
    ///         limit: 50,
    ///         page: 1
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter email: Only return accounts with the given email address.
    /// - Parameter custom: Only return accounts with the given custom lookup key.
    /// - Parameter global: Only return accounts with the given global lookup key.
    /// - Parameter orderId: Only return accounts with the given order ID.
    /// - Parameter orderReference: Only return accounts with the given order reference.
    /// - Parameter subscriptionId: Only return accounts with the given subscription ID.
    /// - Parameter products: Only return accounts with the given product ID.
    /// - Parameter subscriptions: Only return accounts with subscriptions in the corresponding state.
    /// - Parameter refunds: Only return accounts that include refunds. You can only pass the value 'true' for this parameter.
    /// - Parameter limit: A limit on the number of objects to be returned per page (default limit is 50).
    /// - Parameter page: Specify which page of results should be returned.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(email: String? = nil, custom: String? = nil, global: String? = nil, orderId: String? = nil, orderReference: String? = nil, subscriptionId: String? = nil, products: String? = nil, subscriptions: ListAccountsRequestSubscriptions? = nil, refunds: String? = nil, limit: Double? = nil, page: Double? = nil, requestOptions: RequestOptions? = nil) async throws -> GetAllAccounts {
        return try await httpClient.performRequest(
            method: .get,
            path: "/accounts",
            queryParams: [
                "email": email.map { .string($0) }, 
                "custom": custom.map { .string($0) }, 
                "global": global.map { .string($0) }, 
                "orderId": orderId.map { .string($0) }, 
                "orderReference": orderReference.map { .string($0) }, 
                "subscriptionId": subscriptionId.map { .string($0) }, 
                "products": products.map { .string($0) }, 
                "subscriptions": subscriptions.map { .string($0.rawValue) }, 
                "refunds": refunds.map { .string($0) }, 
                "limit": limit.map { .double($0) }, 
                "page": page.map { .double($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetAllAccounts.self
        )
    }

    /// Creates a new account object.
    ///
    /// When you create an account, we recommend to include the customer's country. Some transactions may fail if you do not include it, as this field is required for specific payment methods.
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
    ///     _ = try await client.accounts.create(request: .init(contact: CreateOneAccountRequestContact(
    ///         first: "First",
    ///         last: "Last",
    ///         email: "first.last@domain.com"
    ///     )))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateOneAccountRequest, requestOptions: RequestOptions? = nil) async throws -> CreateOneAccountResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/accounts",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateOneAccountResponse.self
        )
    }

    /// Returns the details of an account with the given `account_id`.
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
    ///     _ = try await client.accounts.retrieve(accountId: "abcDEFgHiJklM1N-3OP9q")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Unique identifier for the account.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(accountId: String, requestOptions: RequestOptions? = nil) async throws -> GetOneAccount {
        return try await httpClient.performRequest(
            method: .get,
            path: "/accounts/\(accountId)",
            requestOptions: requestOptions,
            responseType: GetOneAccount.self
        )
    }

    /// Updates an account by setting the values of the parameters passed. Any parameters not provided are left unchanged.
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
    ///     _ = try await client.accounts.update(
    ///         accountId: "account_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Unique identifier for the account.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(accountId: String, request: Requests.UpdateOneAccountRequest, requestOptions: RequestOptions? = nil) async throws -> UpdateOneAccountResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/accounts/\(accountId)",
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateOneAccountResponse.self
        )
    }

    /// Returns the URL of a customer's Account Management Portal.
    ///
    /// To direct customers to land on the **Subscriptions** tab instead of the **Orders** tab, append <code>#/subscriptions</code> to the URL returned in the API response.       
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
    ///     _ = try await client.accounts.retrieveAuthenticate(accountId: "abcDEFgHiJklM1N-3OP9q")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Unique identifier for the account.
    /// - Parameter sessionExpireMinutes: Duration in minutes for the authenticated session. Minimum 1, maximum 44640 (31 days), default 1440 (24 hours).
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieveAuthenticate(accountId: String, sessionExpireMinutes: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> AuthenticateAccount {
        return try await httpClient.performRequest(
            method: .get,
            path: "/accounts/\(accountId)/authenticate",
            queryParams: [
                "sessionExpireMinutes": sessionExpireMinutes.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: AuthenticateAccount.self
        )
    }
}