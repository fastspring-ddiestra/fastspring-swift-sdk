import Foundation

public final class SubscriptionsClient: Sendable {
    public let coterm: CotermClient
    public let proformaInvoice: ProformaInvoiceClient
    public let cancelSurvey: CancelSurveyClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.coterm = CotermClient(config: config)
        self.proformaInvoice = ProformaInvoiceClient(config: config)
        self.cancelSurvey = CancelSurveyClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns a list of all subscription IDs.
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
    ///     _ = try await client.subscriptions.list(
    ///         accountId: "abCdE1FGH2Hij3KLMnOpqR",
    ///         begin: CalendarDate("2025-01-01")!,
    ///         end: CalendarDate("2025-12-31")!,
    ///         products: "product-12345",
    ///         page: 1,
    ///         limit: 50
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter accountId: Filter subscriptions by the associated account ID.
    /// - Parameter begin: Specify the beginning of a date range in yyyy-mm-dd format.
    /// - Parameter end: Specify the end of a date range in yyyy-mm-dd format.
    /// - Parameter event: Specify the event type to filter results. Valid values include `canceled`, `charged`, `created`, `deactivated`, `trialended`, or `trialstarted`.
    /// 
    /// Must be used with the `begin` and `end` parameters.
    /// - Parameter products: Filter subscriptions by specific product IDs.
    /// - Parameter scope: Specify the scope to filter by `test` or `live` subscriptions. If not provided, both live and test subscriptions are returned by default.
    /// - Parameter status: Specify the subscription status to filter results. Valid values include `active`, `canceled`, `deactivated`, `overdue`, or `trial`.
    /// - Parameter page: Specify the page number of results to retrieve. Defaults to 1 if not provided.
    /// - Parameter limit: Specify the maximum number of results per page. Defaults to 50 if not provided.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(accountId: String? = nil, begin: CalendarDate? = nil, end: CalendarDate? = nil, event: ListSubscriptionsRequestEvent? = nil, products: String? = nil, scope: ListSubscriptionsRequestScope? = nil, status: ListSubscriptionsRequestStatus? = nil, page: Int? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetAllSubscriptionsInstancesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/subscriptions",
            queryParams: [
                "accountId": accountId.map { .string($0) }, 
                "begin": begin.map { .calendarDate($0) }, 
                "end": end.map { .calendarDate($0) }, 
                "event": event.map { .string($0.rawValue) }, 
                "products": products.map { .string($0) }, 
                "scope": scope.map { .string($0.rawValue) }, 
                "status": status.map { .string($0.rawValue) }, 
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetAllSubscriptionsInstancesResponse.self
        )
    }

    /// Updates active subscriptions, including product changes, discounts, add-ons, renewal settings, and more.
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
    ///     _ = try await client.subscriptions.update(request: .init(subscriptions: [
    ///         UpdateSubscriptionsRequestSubscriptionsItem(
    ///             subscription: "aBCDE12fGH3iJkL4mNOpqr",
    ///             product: "new-monthly-subscription",
    ///             quantity: 1,
    ///             coupons: [
    ///                 "coupon_code"
    ///             ],
    ///             prorate: true
    ///         )
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(request: Requests.UpdateSubscriptionsRequest, requestOptions: RequestOptions? = nil) async throws -> UpdateSubscriptionResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions",
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateSubscriptionResponse.self
        )
    }

    /// Generates a preview of the estimated charges, credits, or refunds for a subscription before making any changes.
    ///
    /// This endpoint returns a prorated estimate for only one subscription per request.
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
    ///     _ = try await client.subscriptions.estimate(request: .init(
    ///         subscription: "aBCDE12fGH3iJkL4mNOpqr",
    ///         product: "hulu",
    ///         quantity: 1,
    ///         pricing: EstimateSubscriptionsRequestPricing(
    ///             price: EstimateSubscriptionsRequestPricingPrice(
    ///                 usd: 50,
    ///                 eur: 45
    ///             )
    ///         ),
    ///         addons: [
    ///             EstimateSubscriptionsRequestAddonsItem(
    ///                 product: "extra-storage",
    ///                 quantity: 2,
    ///                 pricing: EstimateSubscriptionsRequestAddonsItemPricing(
    ///                     price: EstimateSubscriptionsRequestAddonsItemPricingPrice(
    ///                         usd: 5,
    ///                         eur: 4.5
    ///                     )
    ///                 )
    ///             )
    ///         ],
    ///         prorate: true,
    ///         coupons: [
    ///             "20AMOFF"
    ///         ]
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func estimate(request: Requests.EstimateSubscriptionsRequest, requestOptions: RequestOptions? = nil) async throws -> EstimateSubscriptionSuccessResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/estimate",
            body: request,
            requestOptions: requestOptions,
            responseType: EstimateSubscriptionSuccessResponse.self
        )
    }

    /// Transfers up to 20 subscriptions from a source account to a target account within the same `siteId`.
    ///
    ///
    ///   - `sourceAccountId` and `targetAccountId` (if provided) must reference the same `siteId`.
    ///   - A maximum of 20 subscriptions can be transferred per request.
    ///
    ///
    /// In the “Try It!” panel, open the **EXAMPLES** dropdown to select a request example:
    ///
    ///
    ///   | **Request example**             | **When to use it**                                                                                          |
    ///   | ---------------------------- | ---------------------------------------------------------------------------------------------------------- |
    ///   | New Account Transfer     | Create a new target account **and** transfer subscriptions in one call.                                     |
    ///   | Existing Account Transfer | Transfer subscriptions to an **existing** target account.                                                  |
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
    ///     _ = try await client.subscriptions.transfer(request: .init(
    ///         initiatedBy: "first.last@domain.com",
    ///         sourceAccountId: "aAB0cdefGHiJkL0m8n8OpQ",
    ///         targetAccount: TransferSubscriptionsRequestTargetAccount(
    ///             email: "first.last@domain.com",
    ///             account: TransferSubscriptionsRequestTargetAccountAccount(
    ///                 firstName: "First",
    ///                 lastName: "Last",
    ///                 company: "Company Name",
    ///                 phone: "555-555-5555",
    ///                 language: "en",
    ///                 address: TransferSubscriptionsRequestTargetAccountAccountAddress(
    ///                     line1: "123 Main Street",
    ///                     city: "Santa Barbara",
    ///                     region: "US-CA",
    ///                     country: "US",
    ///                     postalCode: "93101"
    ///                 )
    ///             )
    ///         ),
    ///         subscriptions: [
    ///             "1abc2DE_FGhIjKLm3NoPQR",
    ///             "12cDfgHIjKLmNOPqRs_tUV"
    ///         ]
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func transfer(request: Requests.TransferSubscriptionsRequest, requestOptions: RequestOptions? = nil) async throws -> TransferSubscriptionSuccessResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/transfer",
            body: request,
            requestOptions: requestOptions,
            responseType: TransferSubscriptionSuccessResponse.self
        )
    }

    /// Retrieves the details of a subscription with the given `subscription_id`.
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
    ///     _ = try await client.subscriptions.retrieve(
    ///         subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
    ///         accountId: "abCdE1FGH2Hij3KLMnOpqR",
    ///         begin: CalendarDate("2025-01-01")!,
    ///         end: CalendarDate("2025-12-31")!,
    ///         products: "product-12345"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier for the subscription.
    /// - Parameter accountId: Filter subscriptions by the associated account ID.
    /// - Parameter begin: Specify the beginning of a date range in yyyy-mm-dd format.
    /// - Parameter end: Specify the end of a date range in yyyy-mm-dd format.
    /// - Parameter event: Specify the event type to filter results. Valid values include `canceled`, `charged`, `created`, `deactivated`, `trialended`, or `trialstarted`.
    /// Must be used with the `begin` and `end` parameters.
    /// - Parameter products: Filter subscriptions by specific product IDs. Use commas to separate multiple values.
    /// - Parameter scope: Specify the scope to filter by `test` or `live` subscriptions. If not provided, both live and test subscriptions are returned by default.
    /// - Parameter status: Specify the subscription status to filter results. Valid values include `active`, `canceled`, `deactivated`, `overdue`, or `trial`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func retrieve(subscriptionId: String, accountId: String? = nil, begin: CalendarDate? = nil, end: CalendarDate? = nil, event: RetrieveSubscriptionsRequestEvent? = nil, products: String? = nil, scope: RetrieveSubscriptionsRequestScope? = nil, status: RetrieveSubscriptionsRequestStatus? = nil, requestOptions: RequestOptions? = nil) async throws -> GetASubscriptionResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/subscriptions/\(subscriptionId)",
            queryParams: [
                "accountId": accountId.map { .string($0) }, 
                "begin": begin.map { .calendarDate($0) }, 
                "end": end.map { .calendarDate($0) }, 
                "event": event.map { .string($0.rawValue) }, 
                "products": products.map { .string($0) }, 
                "scope": scope.map { .string($0.rawValue) }, 
                "status": status.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: GetASubscriptionResponse.self
        )
    }

    /// Cancels an active subscription with the given `subscription_id`.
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
    ///     _ = try await client.subscriptions.cancel(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier for the subscription.
    /// - Parameter billingPeriod: Defines when the subscription cancellation should occur:
    /// 
    /// - **Default (End of billing period)**: `1` - Cancels the subscription at the end of the current billing period.
    /// - **Immediate Cancellation**: `0` - Cancels the subscription immediately.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func cancel(subscriptionId: String, billingPeriod: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> CancelSubscriptionResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/subscriptions/\(subscriptionId)",
            queryParams: [
                "billingPeriod": billingPeriod.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: CancelSubscriptionResponse.self
        )
    }

    /// Returns an array of order objects associated with the given `subscription_id`.
    ///
    /// Each order object provides detailed information about transactions related to the subscription, including:
    /// - **Original Order**: The initial purchase associated with the subscription.
    /// - **Rebills**: Recurring transactions for subscription renewals.
    /// - **Prorations and Edits**: Transactions related to prorated adjustments or subscription changes.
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
    ///     _ = try await client.subscriptions.listEntries(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier for the subscription.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listEntries(subscriptionId: String, requestOptions: RequestOptions? = nil) async throws -> SubscriptionEntriesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/subscriptions/\(subscriptionId)/entries",
            requestOptions: requestOptions,
            responseType: SubscriptionEntriesResponse.self
        )
    }

    /// Charges a customer for their [managed subscription](https://developer.fastspring.com/docs/managed-subscriptions-and-usage-based-billing).
    ///
    /// This API processes charges immediately and sends notifications to the customer. It is used for managed subscriptions that rely on seller actions for charges, reminders, and deactivation, with no internal subscription date tracking.
    ///
    /// For large rebill volumes (e.g., January 1st annual renewals), we recommend to divide workloads into batches and call the endpoint sequentially, waiting for each batch to complete.Partial failures in a batch are detailed in the response for each subscription.
    ///
    /// **Note:** Routine payment failures (e.g., insufficient funds, soft decline) are now returned with a `200` status instead of `400`. The per-subscription `result` field indicates whether that subscription succeeded or failed; see the `error` object for failure details. `400` is now reserved for requests that were rejected outright — a hard decline blocking retry until the payment method is updated, or a subscription that has exceeded its max retry limit.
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
    ///     _ = try await client.subscriptions.rebill(request: .init(subscriptions: [
    ///         ChargeSubscriptionRequestSubscriptionsItem(
    ///             subscription: "subscription-id"
    ///         )
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func rebill(request: Requests.ChargeSubscriptionRequest, requestOptions: RequestOptions? = nil) async throws -> ChargeSubscriptionResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/charge",
            body: request,
            requestOptions: requestOptions,
            responseType: ChargeSubscriptionResponse.self
        )
    }

    /// Pauses a subscription with the given `subscription_id`.
    ///
    /// The subscription pauses on the next billing cycle date and transitions to a "paused" status instead of charging the customer.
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
    ///     _ = try await client.subscriptions.pause(
    ///         subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
    ///         request: .init(pausePeriodCount: 2)
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier for the subscription.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func pause(subscriptionId: String, request: Requests.PauseSubscriptionRequest, requestOptions: RequestOptions? = nil) async throws -> PauseSubscriptionResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/\(subscriptionId)/pause",
            body: request,
            requestOptions: requestOptions,
            responseType: PauseSubscriptionResponse.self
        )
    }

    /// Resumes a subscription that has been scheduled for a pause.
    ///
    /// If you cancel an upcoming pause, FastSpring will immediately charge the customer and start a new billing cycle.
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
    ///     _ = try await client.subscriptions.resume(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier for the subscription.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func resume(subscriptionId: String, requestOptions: RequestOptions? = nil) async throws -> ResumeSubscriptionResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/\(subscriptionId)/resume",
            requestOptions: requestOptions,
            responseType: ResumeSubscriptionResponse.self
        )
    }

    /// Creates a session that allows a buyer to reactivate a trial subscription and convert it to a paid subscription.
    ///
    /// **Preconditions:**
    ///
    /// - The subscription is a trial without any payment method added.
    /// - The subscription was deactivated because the trial period ended without a payment method being added.
    /// - The subscription conversion period is still active.
    /// - Conversion is enabled for the subscription.
    /// - The reactivation request is made within the allowed conversion period: Deactivation date + conversion days <= API call date.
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
    ///     _ = try await client.subscriptions.convert(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier for the subscription.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func convert(subscriptionId: String, requestOptions: RequestOptions? = nil) async throws -> ConvertExpiredTrialWithoutPaymentMethodResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/subscriptions/\(subscriptionId)/convert",
            requestOptions: requestOptions,
            responseType: ConvertExpiredTrialWithoutPaymentMethodResponse.self
        )
    }

    /// Returns an array of subscription plan change history entries, detailing what changed, when the change occurred, and how it was modified.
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
    ///     _ = try await client.subscriptions.listHistory(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter subscriptionId: Unique identifier for the subscription.
    /// - Parameter scope: Specify the item type to filter results. Valid values include `base_plan` and `add_on`.
    /// - Parameter order: Specify the sort order of the results. Valid values include `increasing` and `decreasing`. The default value is `decreasing`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listHistory(subscriptionId: String, scope: ListHistorySubscriptionsRequestScope? = nil, order: ListHistorySubscriptionsRequestOrder? = nil, requestOptions: RequestOptions? = nil) async throws -> SubscriptionHistoryResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/subscriptions/\(subscriptionId)/history",
            queryParams: [
                "scope": scope.map { .string($0.rawValue) }, 
                "order": order.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: SubscriptionHistoryResponse.self
        )
    }
}