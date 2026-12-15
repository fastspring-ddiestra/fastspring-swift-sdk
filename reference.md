# Reference
## Accounts
<details><summary><code>client.accounts.<a href="/Sources/Resources/Accounts/AccountsClient.swift">list</a>(email: String?, custom: String?, global: String?, orderId: String?, orderReference: String?, subscriptionId: String?, products: String?, subscriptions: ListAccountsRequestSubscriptions?, refunds: String?, limit: Double?, page: Double?, requestOptions: RequestOptions?) -> GetAllAccounts</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of your accounts.

If no parameters are sent, the operation will return an array of account IDs.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.accounts.list(
        email: "first.last@domain.com",
        custom: "customKey",
        global: "ab-Cd9e8F6ghiJ-Okl3M3n",
        orderId: "aAB0cdefGHiJkL0m8n8OpQ",
        orderReference: "ABC230906-7581-30108",
        subscriptionId: "84a1bCDEf86g_-HijK_LMN",
        products: "product-testing",
        refunds: "true",
        limit: 50,
        page: 1
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**email:** `String?` — Only return accounts with the given email address.
    
</dd>
</dl>

<dl>
<dd>

**custom:** `String?` — Only return accounts with the given custom lookup key.
    
</dd>
</dl>

<dl>
<dd>

**global:** `String?` — Only return accounts with the given global lookup key.
    
</dd>
</dl>

<dl>
<dd>

**orderId:** `String?` — Only return accounts with the given order ID.
    
</dd>
</dl>

<dl>
<dd>

**orderReference:** `String?` — Only return accounts with the given order reference.
    
</dd>
</dl>

<dl>
<dd>

**subscriptionId:** `String?` — Only return accounts with the given subscription ID.
    
</dd>
</dl>

<dl>
<dd>

**products:** `String?` — Only return accounts with the given product ID.
    
</dd>
</dl>

<dl>
<dd>

**subscriptions:** `ListAccountsRequestSubscriptions?` — Only return accounts with subscriptions in the corresponding state.
    
</dd>
</dl>

<dl>
<dd>

**refunds:** `String?` — Only return accounts that include refunds. You can only pass the value 'true' for this parameter.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Double?` — A limit on the number of objects to be returned per page (default limit is 50).
    
</dd>
</dl>

<dl>
<dd>

**page:** `Double?` — Specify which page of results should be returned.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.accounts.<a href="/Sources/Resources/Accounts/AccountsClient.swift">create</a>(request: Requests.CreateOneAccountRequest, requestOptions: RequestOptions?) -> CreateOneAccountResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new account object.

When you create an account, we recommend to include the customer's country. Some transactions may fail if you do not include it, as this field is required for specific payment methods.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.accounts.create(request: .init(contact: CreateOneAccountRequestContact(
        first: "First",
        last: "Last",
        email: "first.last@domain.com"
    )))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateOneAccountRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.accounts.<a href="/Sources/Resources/Accounts/AccountsClient.swift">retrieve</a>(accountId: String, requestOptions: RequestOptions?) -> GetOneAccount</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the details of an account with the given `account_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.accounts.retrieve(accountId: "abcDEFgHiJklM1N-3OP9q")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**accountId:** `String` — Unique identifier for the account.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.accounts.<a href="/Sources/Resources/Accounts/AccountsClient.swift">update</a>(accountId: String, request: Requests.UpdateOneAccountRequest, requestOptions: RequestOptions?) -> UpdateOneAccountResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates an account by setting the values of the parameters passed. Any parameters not provided are left unchanged.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.accounts.update(
        accountId: "account_id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**accountId:** `String` — Unique identifier for the account.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.UpdateOneAccountRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.accounts.<a href="/Sources/Resources/Accounts/AccountsClient.swift">retrieveAuthenticate</a>(accountId: String, sessionExpireMinutes: Int?, requestOptions: RequestOptions?) -> AuthenticateAccount</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the URL of a customer's Account Management Portal.

To direct customers to land on the **Subscriptions** tab instead of the **Orders** tab, append <code>#/subscriptions</code> to the URL returned in the API response.       
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.accounts.retrieveAuthenticate(accountId: "abcDEFgHiJklM1N-3OP9q")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**accountId:** `String` — Unique identifier for the account.
    
</dd>
</dl>

<dl>
<dd>

**sessionExpireMinutes:** `Int?` — Duration in minutes for the authenticated session. Minimum 1, maximum 44640 (31 days), default 1440 (24 hours).
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Coupons
<details><summary><code>client.coupons.<a href="/Sources/Resources/Coupons/CouponsClient.swift">list</a>(requestOptions: RequestOptions?) -> ListCouponsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns an array of all coupon path identifiers.

**Note:** Returns path identifiers only — not full coupon objects.
Use `GET /coupons/{coupon_id}` to retrieve full details for a specific
coupon. Expansion is not supported on this endpoint.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.coupons.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.coupons.<a href="/Sources/Resources/Coupons/CouponsClient.swift">create</a>(request: Requests.CouponRequest, requestOptions: RequestOptions?) -> CreateCouponsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new coupon or updates an existing one. The operation is
determined automatically based on whether the `coupon` path identifier
already exists — no separate update endpoint is required.

The `action` field in the response confirms which operation was
performed: `coupon.create` or `coupon.update`.

**Warning:** Including the `codes` array in an update request
permanently replaces all existing codes. Omit the `codes` field to
preserve existing codes.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.coupons.create(request: .init(
        coupon: "summer-sale-2026",
        orderLevelDiscount: true,
        discount: DiscountConfig(
            type: .flat,
            amount: DiscountConfigAmount(
                usd: 10,
                eur: 9,
                gbp: 8
            )
        ),
        reason: CouponRequestReason(
            en: "Summer Sale — $10 off your order"
        ),
        limit: 500,
        available: Availability(
            start: "2026-06-01",
            end: "2026-08-31"
        ),
        codes: [
            "SUMMER10"
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CouponRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.coupons.<a href="/Sources/Resources/Coupons/CouponsClient.swift">retrieve</a>(couponId: String, expand: Bool?, requestOptions: RequestOptions?) -> CouponResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns full details for a specific coupon by its path identifier.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.coupons.retrieve(couponId: "summer-sale-2026")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**couponId:** `String` — The unique path identifier for the coupon.
    
</dd>
</dl>

<dl>
<dd>

**expand:** `Bool?` — When `true`, expands product path identifiers to full product objects in the `products` array of the response.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.coupons.<a href="/Sources/Resources/Coupons/CouponsClient.swift">createCodes</a>(couponId: String, request: Requests.AddCodesRequest, requestOptions: RequestOptions?) -> AddCodesSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds new codes to an existing coupon. This operation is additive —
existing codes are preserved and the new codes are appended.

**Code handling**

- **Case:** Codes are normalized to uppercase on storage. `summer10`
  and `SUMMER10` are treated as the same code.
- **Duplicates:** Duplicate codes within a single request are
  accepted without error and echoed verbatim in the response, but
  storage silently dedupes to a single entry per unique
  (case-insensitive) code. Call
  `GET /coupons/{coupon_id}/codes` after a write to confirm the
  stored state.
- **Format:** Codes must contain only alphanumeric characters,
  hyphens, and underscores. Spaces and other special characters
  are rejected.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.coupons.createCodes(
        couponId: "summer-sale-2026",
        request: .init(codes: [
            "SUMMER10",
            "SUMMER20",
            "SUMMER30"
        ])
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**couponId:** `String` — The unique path identifier for the coupon.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.AddCodesRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.coupons.<a href="/Sources/Resources/Coupons/CouponsClient.swift">delete</a>(couponId: String, requestOptions: RequestOptions?) -> DeleteCouponSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Permanently deletes a coupon by its path identifier.

**Warning:** A coupon cannot be deleted while it has active codes.
Remove all codes first using `DELETE /coupons/{coupon_id}/codes`,
then delete the coupon.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.coupons.delete(couponId: "summer-sale-2026")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**couponId:** `String` — The unique path identifier for the coupon.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Events
<details><summary><code>client.events.<a href="/Sources/Resources/Events/EventsClient.swift">listProcessed</a>(days: Int?, begin: CalendarDate?, end: CalendarDate?, webhook: String?, requestOptions: RequestOptions?) -> GetEventsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of processed events within a specific time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.events.listProcessed(
        begin: CalendarDate("2025-01-01")!,
        end: CalendarDate("2025-01-31")!
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**days:** `Int?` — The number of days for which the data is requested, with a maximum of 30 days. The /events endpoint does not return events that are more than 30 days old. Send either `days` or `begin`; when `days` is present it takes precedence and `begin`/`end` are ignored. Without either, the API returns 200 with `result` `error` ("Begin required.").
    
</dd>
</dl>

<dl>
<dd>

**begin:** `CalendarDate?` 

Filter boundary date. Accepts two formats:
- Date string: YYYY-MM-DD (e.g., 2025-01-15)
- Epoch milliseconds: Unix timestamp in milliseconds (e.g., 1705276800000)
    
</dd>
</dl>

<dl>
<dd>

**end:** `CalendarDate?` 

Filter boundary date. Accepts two formats:
- Date string: YYYY-MM-DD (e.g., 2025-01-15)
- Epoch milliseconds: Unix timestamp in milliseconds (e.g., 1705276800000)
    
</dd>
</dl>

<dl>
<dd>

**webhook:** `String?` — Filter events by webhook endpoint ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.events.<a href="/Sources/Resources/Events/EventsClient.swift">listUnprocessed</a>(days: Int?, begin: CalendarDate?, end: CalendarDate?, webhook: String?, requestOptions: RequestOptions?) -> GetEventsResponseUnprocessed</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of unprocessed events within a specific time range.

After you retrieve a missed event, you can mark it as processed by posting to the `/events` endpoint.  
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.events.listUnprocessed(
        begin: CalendarDate("2025-01-01")!,
        end: CalendarDate("2025-01-31")!
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**days:** `Int?` — The number of days for which the data is requested, with a maximum of 30 days. The /events endpoint does not return events that are more than 30 days old. Send either `days` or `begin`; when `days` is present it takes precedence and `begin`/`end` are ignored. Without either, the API returns 200 with `result` `error` ("Begin required.").
    
</dd>
</dl>

<dl>
<dd>

**begin:** `CalendarDate?` 

Filter boundary date. Accepts two formats:
- Date string: YYYY-MM-DD (e.g., 2025-01-15)
- Epoch milliseconds: Unix timestamp in milliseconds (e.g., 1705276800000)
    
</dd>
</dl>

<dl>
<dd>

**end:** `CalendarDate?` 

Filter boundary date. Accepts two formats:
- Date string: YYYY-MM-DD (e.g., 2025-01-15)
- Epoch milliseconds: Unix timestamp in milliseconds (e.g., 1705276800000)
    
</dd>
</dl>

<dl>
<dd>

**webhook:** `String?` — Filter events by webhook endpoint ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.events.<a href="/Sources/Resources/Events/EventsClient.swift">update</a>(eventId: String, request: Requests.UpdateasingleeventRequest, requestOptions: RequestOptions?) -> EventsUpdateResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Marks an event with the given `event_id` as either **processed** or **unprocessed**.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.events.update(
        eventId: "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
        request: .init(processed: true)
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**eventId:** `String` — The unique identifier for the event.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.UpdateasingleeventRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Invoices
<details><summary><code>client.invoices.<a href="/Sources/Resources/Invoices/InvoicesClient.swift">create</a>(request: Requests.InvoiceRequest, requestOptions: RequestOptions?) -> InvoicePostResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates and finalizes a new invoice with custom contacts, items, pricing, and optional payment configuration.

This endpoint returns a detailed invoice object, including totals, payment URLs, and contact metadata, based on the request body provided.      
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.invoices.create(request: .init(
        currencyCode: "USD",
        languageCode: "en",
        autoConvertPaymentCurrency: true,
        contacts: [
            InvoiceRequestContactsItem(
                contactType: .deliverTo,
                contact: InvoiceRequestContact(
                    email: "recipient@example.com",
                    firstName: "John",
                    lastName: "Smith",
                    phoneNumber: "+1 555 000-0001",
                    companyName: "Example Company",
                    website: "https://example.com"
                ),
                address: InvoiceRequestContactsItemAddress(
                    addressLine1: "123 Main Street",
                    addressLine2: "Suite 100",
                    city: "Metropolis",
                    postalCode: "12345",
                    country: "US"
                ),
                organization: InvoiceRequestContactsItemOrganization(
                    organizationName: "Example Company",
                    organizationType: "S Corporation"
                )
            ),
            InvoiceRequestContactsItem(
                contactType: .billTo,
                contact: InvoiceRequestContact(
                    email: "billing@example.com",
                    firstName: "Jane",
                    lastName: "Doe",
                    phoneNumber: "+1 555 000-0002",
                    companyName: "Sample Corp",
                    website: "https://samplecorp.example",
                    fullName: "Jane Doe"
                ),
                address: InvoiceRequestContactsItemAddress(
                    addressLine1: "456 Elm Street",
                    addressLine2: "Building B",
                    city: "Gotham",
                    region: "CA",
                    postalCode: "90210",
                    country: "US"
                ),
                organization: InvoiceRequestContactsItemOrganization(
                    organizationName: "Sample Corp",
                    organizationType: "Corporation",
                    organizationReference: "REF-001"
                )
            )
        ],
        dueDate: try! Date("2026-12-01T00:00:00Z", strategy: .iso8601),
        invoiceNote: "Sample invoice note for reference.",
        invoiceItems: [
            InvoiceRequestInvoiceItemsItem(
                productPath: "sample-product",
                quantity: 4,
                sku: "SKU-123",
                useCatalogPricing: true,
                display: "Sample Product Display Name",
                summary: "Short product summary here.",
                extendedItemDescription: "Extended product description with additional details."
            )
        ],
        paymentMethod: "CARD",
        mode: .test,
        tagsJson: "{\"costCenter\": \"CC-1042\", \"purchaseOrder\": \"PO-2026-Q2-0042\"}"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.InvoiceRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.invoices.<a href="/Sources/Resources/Invoices/InvoicesClient.swift">retrieve</a>(invoiceId: String, requestOptions: RequestOptions?) -> InvoiceGetResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves the full details of an invoice using its unique `invoiceId`.

This endpoint returns all invoice metadata, contacts, items, organization info, and calculated financial totals including tax, discount, and shipping.    
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.invoices.retrieve(invoiceId: "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**invoiceId:** `String` — The unique identifier of the invoice to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Orders
<details><summary><code>client.orders.<a href="/Sources/Resources/Orders/OrdersClient.swift">list</a>(begin: CalendarDate?, days: Int?, end: CalendarDate?, limit: Int?, page: Int?, products: String?, rebill: Bool?, returns: Bool?, scope: ListOrdersRequestScope?, status: ListOrdersRequestStatus?, requestOptions: RequestOptions?) -> GetAllOrders</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of your orders by order ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.orders.list(
        begin: CalendarDate("2025-01-01")!,
        end: CalendarDate("2025-01-31")!,
        products: "furious-falcon"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**begin:** `CalendarDate?` — Filters results to include transactions after the specified begin date (in YYYY-MM-DD format). Must be at least one day before the specified end date.
    
</dd>
</dl>

<dl>
<dd>

**days:** `Int?` — Filters results to include transactions within a certain time frame.
    
</dd>
</dl>

<dl>
<dd>

**end:** `CalendarDate?` — Filters results to include transactions before the specified end date (in YYYY-MM-DD format).
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Limits the number of order records returned per page (default is 50 records).
    
</dd>
</dl>

<dl>
<dd>

**page:** `Int?` — Specifies the page number of results to be returned; used together with limit to control pagination.
    
</dd>
</dl>

<dl>
<dd>

**products:** `String?` — Filters results to include only transactions involving the specified product path(s).
    
</dd>
</dl>

<dl>
<dd>

**rebill:** `Bool?` 

Filters results to include or exclude subscription rebill transactions.

If `true`, the results will include subscription rebill transactions.

If `false`, the results will exclude subscription rebill transactions.
    
</dd>
</dl>

<dl>
<dd>

**returns:** `Bool?` — Filters results to include orders with or without returns; response includes returns array with return IDs where applicable.
    
</dd>
</dl>

<dl>
<dd>

**scope:** `ListOrdersRequestScope?` — Filters results to include live transactions, test transactions, or both.
    
</dd>
</dl>

<dl>
<dd>

**status:** `ListOrdersRequestStatus?` 

Filters results by transaction status.

`completed` = successful orders

`canceled` = declined orders

`failed` = transaction failed to complete
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.orders.<a href="/Sources/Resources/Orders/OrdersClient.swift">update</a>(request: Requests.UpdateOrderTagsRequest, requestOptions: RequestOptions?) -> UpdateOrderTagsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates order tags and attributes.

Active subscriptions with these attributes will automatically update to reflect the new tags and attributes.      
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.orders.update(request: .init(orders: [
        UpdateOrderTagsRequestOrdersItem(
            order: "abcDEFgHiJklM1N-3OP9q"
        )
    ]))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.UpdateOrderTagsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.orders.<a href="/Sources/Resources/Orders/OrdersClient.swift">retrieve</a>(orderId: String, requestOptions: RequestOptions?) -> GetOrdersById</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves the details of an order with the given `order_id`.

If you specify multiple order IDs in the request, the response will return an array with each order object.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.orders.retrieve(orderId: "abcDEFgHiJklM1N-3OP9q")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**orderId:** `String` — Unique identifier for the order.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Products
<details><summary><code>client.products.<a href="/Sources/Resources/Products/ProductsClient.swift">list</a>(requestOptions: RequestOptions?) -> GetAllProducts</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of all product path IDs.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.products.<a href="/Sources/Resources/Products/ProductsClient.swift">createOrUpdate</a>(request: Requests.CreateoneormorenewproductsRequest, requestOptions: RequestOptions?) -> CreateOrUpdateProductsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates products or updates existing products.

If you are creating products in bulk, you can add up to 300 at a time.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.createOrUpdate(request: .init(products: [
        CreateoneormorenewproductsRequestProductsItem(
            product: "new-laptop",
            display: CreateoneormorenewproductsRequestProductsItemDisplay(
                en: "New Laptop"
            ),
            pricing: CreateoneormorenewproductsRequestProductsItemPricing(
                price: CreateoneormorenewproductsRequestProductsItemPricingPrice(
                    usd: 444.99,
                    eur: 899.99
                ),
                trial: 14,
                interval: .month,
                intervalLength: 1,
                quantityBehavior: .allow,
                paymentCollected: true,
                paidTrial: false,
                quantityDiscounts: [
                    "10": CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue.double(
                        25
                    )
                ],
                discountReason: CreateoneormorenewproductsRequestProductsItemPricingDiscountReason(
                    en: "Seasonal Promotion"
                ),
                discountDuration: 1,
                reminderNotification: CreateoneormorenewproductsRequestProductsItemPricingReminderNotification(
                    enabled: true,
                    interval: .day,
                    intervalLength: 3
                ),
                overdueNotification: CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification(
                    enabled: true,
                    interval: .day,
                    intervalLength: 3,
                    amount: 10
                ),
                cancellation: CreateoneormorenewproductsRequestProductsItemPricingCancellation(
                    interval: .month,
                    intervalLength: 2
                )
            ),
            badge: CreateoneormorenewproductsRequestProductsItemBadge(
                en: "Best Value"
            ),
            rank: 1,
            description: CreateoneormorenewproductsRequestProductsItemDescription(
                summary: CreateoneormorenewproductsRequestProductsItemDescriptionSummary(
                    en: "A lightweight, high-performance laptop."
                ),
                action: CreateoneormorenewproductsRequestProductsItemDescriptionAction(
                    en: "Buy now to experience unparalleled portability."
                ),
                full: CreateoneormorenewproductsRequestProductsItemDescriptionFull(
                    en: "The New Laptop is designed for students and professionals on the go."
                )
            ),
            fulfillment: CreateoneormorenewproductsRequestProductsItemFulfillment(
                instructions: CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions(
                    en: "Ships within 2-3 business days.",
                    es: "Se envía en 2-3 días hábiles."
                )
            ),
            image: "https://example.com/images/new-laptop.jpg",
            format: .digital,
            sku: "sku-98765",
            attributes: CreateoneormorenewproductsRequestProductsItemAttributes(
                color: "Silver",
                storage: "512GB SSD"
            )
        )
    ]))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateoneormorenewproductsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.products.<a href="/Sources/Resources/Products/ProductsClient.swift">retrieve</a>(productPath: String, requestOptions: RequestOptions?) -> GetProductsByPth</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves the details of an existing product with the given `product_path`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.retrieve(productPath: "premium-laptop")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**productPath:** `String` — Unique identifier to reference a specific product, also known as the product path ID.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.products.<a href="/Sources/Resources/Products/ProductsClient.swift">delete</a>(productPath: String, requestOptions: RequestOptions?) -> DeleteProductSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a product with the given `product_path`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.delete(productPath: "premium-laptop")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**productPath:** `String` — Unique identifier to reference a specific product, also known as the product path ID.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.products.<a href="/Sources/Resources/Products/ProductsClient.swift">previewTax</a>(request: Requests.TaxRequest, requestOptions: RequestOptions?) -> TaxResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Preview estimated indirect taxes (VAT, GST, sales tax) for products before checkout.

Returns per-item details:
- `jurisdiction`, `taxType`, `taxRate`, `taxPercent`, `taxPrice`, and localized display amounts.

Send requests as one or more country/currency groups:
- U.S. groups: include `zip` at the **group level** to compute sales tax. If omitted, the response may return `taxRate: 0` and `taxPrice: 0`. ZIP is only supported at the group level.
- Pricing:

  - Virtual/non-catalog items: `pricing.price` is required.
  - Catalog items: if `pricing.price` (or `price`) is provided, it overrides the catalog price for the preview.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.previewTax(request: .init(groups: [
        TaxGroup(
            country: "US",
            currency: "USD",
            zip: "35006",
            items: [
                TaxGroupItem(
                    product: "virtual-coaching",
                    pricing: TaxGroupItemPricing(
                        price: 299
                    )
                )
            ]
        )
    ]))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.TaxRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Quotes
<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">list</a>(createdEmail: String?, onlyQuoteId: Bool?, statuses: [ListQuotesRequestStatusesItem]?, requestOptions: RequestOptions?) -> ListAllQuotesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of your quotes.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.quotes.list(
        createdEmail: "jane.doe@example.com",
        onlyQuoteId: true
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**createdEmail:** `String?` — Email address of the user who created the quote.
    
</dd>
</dl>

<dl>
<dd>

**onlyQuoteId:** `Bool?` — If set to `true`, only the quote ID is returned in the response.
    
</dd>
</dl>

<dl>
<dd>

**statuses:** `[ListQuotesRequestStatusesItem]?` — Filter results by specific status values.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">create</a>(request: Requests.CreateQuoteRequest, requestOptions: RequestOptions?) -> Quote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new quote with an open status.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.quotes.create(request: .init(
        items: [
            CreateQuoteRequestItemsItem(
                product: "add-on-subscription"
            )
        ],
        name: "Name of the quote",
        recipient: CreateQuoteRequestRecipient(
            email: "jane.doe@example.com",
            first: "Jane",
            last: "Doe"
        ),
        recipientAddress: CreateQuoteRequestRecipientAddress(
            country: "US",
            postalCode: "12345"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateQuoteRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">retrieve</a>(quoteId: String, requestOptions: RequestOptions?) -> Quote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves the details of an existing quote with the given `quote_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.quotes.retrieve(quoteId: "AB1CD23EFG45H6IJKLMNOPQ78R9S")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**quoteId:** `String` — A unique identifier for the quote.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">update</a>(quoteId: String, request: Requests.UpdateQuoteRequest, requestOptions: RequestOptions?) -> Quote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates an existing quote with the given `quote_id` by setting the values of the request body passed. Any properties not provided will be left unchanged.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.quotes.update(
        quoteId: "AB1CD23EFG45H6IJKLMNOPQ78R9S",
        request: .init(
            currency: "USD",
            expirationDateDays: 30,
            fulfillmentTerm: .onPayment,
            items: [
                UpdateQuoteRequestItemsItem(
                    product: "add-on-subscription"
                )
            ],
            name: "Name of the quote",
            recipient: UpdateQuoteRequestRecipient(
                email: "jane.doe@example.com",
                first: "Jane",
                last: "Doe"
            ),
            recipientAddress: UpdateQuoteRequestRecipientAddress(
                country: "US",
                postalCode: "12345"
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**quoteId:** `String` — A unique identifier for the quote.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.UpdateQuoteRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">cancel</a>(quoteId: String, requestOptions: RequestOptions?) -> Quote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Cancels a quote with the given `quote_id` and sets the status to `CANCELED`. Once canceled, the quote link is no longer available.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.quotes.cancel(quoteId: "AB1CD23EFG45H6IJKLMNOPQ78R9S")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**quoteId:** `String` — A unique identifier for the quote.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Returns
<details><summary><code>client.returns.<a href="/Sources/Resources/Returns/ReturnsClient.swift">create</a>(request: Requests.PostReturnsRequest, requestOptions: RequestOptions?) -> PostReturnsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates an order return request for full, partial, or combined refunds and returns processing details for each requested return.

Use the **Examples** dropdown in the **Try It!** panel to select a request body:


  | Example           | Description                                                                                         |
  |-------------------|-----------------------------------------------------------------------------------------------------|
  | **Full return**   | Submits a full refund for the specified order, returning 100% of its value without item‑level details. |
  | **Partial return**| Issues a partial refund for the specified order, refunding only the listed items and amounts.       |
  | **Combined return**| Mixes modes: one order is fully refunded, while another gets a partial refund on specified items.  |
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.returns.create(request: .init(returns: [
        PostReturnsRequestReturnsItem(
            order: "abCdE1FGH2Hij3KLMnOpqR",
            reason: .duplicateOrder,
            note: "As requested by customer",
            notification: .original,
            refundType: .full
        )
    ]))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostReturnsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.returns.<a href="/Sources/Resources/Returns/ReturnsClient.swift">retrieve</a>(returnId: String, requestOptions: RequestOptions?) -> GetReturnsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves the details of one or more returns.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.returns.retrieve(returnId: "aBCDE12fGH3iJkL4mNOpqr")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**returnId:** `String` — Unique identifier to reference a specific return.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Subscriptions
<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">list</a>(accountId: String?, begin: CalendarDate?, end: CalendarDate?, event: ListSubscriptionsRequestEvent?, products: String?, scope: ListSubscriptionsRequestScope?, status: ListSubscriptionsRequestStatus?, page: Int?, limit: Int?, requestOptions: RequestOptions?) -> GetAllSubscriptionsInstancesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of all subscription IDs.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.list(
        accountId: "abCdE1FGH2Hij3KLMnOpqR",
        begin: CalendarDate("2025-01-01")!,
        end: CalendarDate("2025-12-31")!,
        products: "product-12345",
        page: 1,
        limit: 50
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**accountId:** `String?` — Filter subscriptions by the associated account ID.
    
</dd>
</dl>

<dl>
<dd>

**begin:** `CalendarDate?` — Specify the beginning of a date range in yyyy-mm-dd format.
    
</dd>
</dl>

<dl>
<dd>

**end:** `CalendarDate?` — Specify the end of a date range in yyyy-mm-dd format.
    
</dd>
</dl>

<dl>
<dd>

**event:** `ListSubscriptionsRequestEvent?` 

Specify the event type to filter results. Valid values include `canceled`, `charged`, `created`, `deactivated`, `trialended`, or `trialstarted`.

Must be used with the `begin` and `end` parameters.
    
</dd>
</dl>

<dl>
<dd>

**products:** `String?` — Filter subscriptions by specific product IDs.
    
</dd>
</dl>

<dl>
<dd>

**scope:** `ListSubscriptionsRequestScope?` — Specify the scope to filter by `test` or `live` subscriptions. If not provided, both live and test subscriptions are returned by default.
    
</dd>
</dl>

<dl>
<dd>

**status:** `ListSubscriptionsRequestStatus?` — Specify the subscription status to filter results. Valid values include `active`, `canceled`, `deactivated`, `overdue`, or `trial`.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Int?` — Specify the page number of results to retrieve. Defaults to 1 if not provided.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Specify the maximum number of results per page. Defaults to 50 if not provided.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">update</a>(request: Requests.UpdateSubscriptionsRequest, requestOptions: RequestOptions?) -> UpdateSubscriptionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates active subscriptions, including product changes, discounts, add-ons, renewal settings, and more.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.update(request: .init(subscriptions: [
        UpdateSubscriptionsRequestSubscriptionsItem(
            subscription: "aBCDE12fGH3iJkL4mNOpqr",
            product: "new-monthly-subscription",
            quantity: 1,
            coupons: [
                "coupon_code"
            ],
            prorate: true
        )
    ]))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.UpdateSubscriptionsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">estimate</a>(request: Requests.EstimateSubscriptionsRequest, requestOptions: RequestOptions?) -> EstimateSubscriptionSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Generates a preview of the estimated charges, credits, or refunds for a subscription before making any changes.

This endpoint returns a prorated estimate for only one subscription per request.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.estimate(request: .init(
        subscription: "aBCDE12fGH3iJkL4mNOpqr",
        product: "hulu",
        quantity: 1,
        pricing: EstimateSubscriptionsRequestPricing(
            price: EstimateSubscriptionsRequestPricingPrice(
                usd: 50,
                eur: 45
            )
        ),
        addons: [
            EstimateSubscriptionsRequestAddonsItem(
                product: "extra-storage",
                quantity: 2,
                pricing: EstimateSubscriptionsRequestAddonsItemPricing(
                    price: EstimateSubscriptionsRequestAddonsItemPricingPrice(
                        usd: 5,
                        eur: 4.5
                    )
                )
            )
        ],
        prorate: true,
        coupons: [
            "20AMOFF"
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.EstimateSubscriptionsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">transfer</a>(request: Requests.TransferSubscriptionsRequest, requestOptions: RequestOptions?) -> TransferSubscriptionSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Transfers up to 20 subscriptions from a source account to a target account within the same `siteId`.


  - `sourceAccountId` and `targetAccountId` (if provided) must reference the same `siteId`.
  - A maximum of 20 subscriptions can be transferred per request.


In the “Try It!” panel, open the **EXAMPLES** dropdown to select a request example:


  | **Request example**             | **When to use it**                                                                                          |
  | ---------------------------- | ---------------------------------------------------------------------------------------------------------- |
  | New Account Transfer     | Create a new target account **and** transfer subscriptions in one call.                                     |
  | Existing Account Transfer | Transfer subscriptions to an **existing** target account.                                                  |
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.transfer(request: .init(
        initiatedBy: "first.last@domain.com",
        sourceAccountId: "aAB0cdefGHiJkL0m8n8OpQ",
        targetAccount: TransferSubscriptionsRequestTargetAccount(
            email: "first.last@domain.com",
            account: TransferSubscriptionsRequestTargetAccountAccount(
                firstName: "First",
                lastName: "Last",
                company: "Company Name",
                phone: "555-555-5555",
                language: "en",
                address: TransferSubscriptionsRequestTargetAccountAccountAddress(
                    line1: "123 Main Street",
                    city: "Santa Barbara",
                    region: "US-CA",
                    country: "US",
                    postalCode: "93101"
                )
            )
        ),
        subscriptions: [
            "1abc2DE_FGhIjKLm3NoPQR",
            "12cDfgHIjKLmNOPqRs_tUV"
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.TransferSubscriptionsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">retrieve</a>(subscriptionId: String, accountId: String?, begin: CalendarDate?, end: CalendarDate?, event: RetrieveSubscriptionsRequestEvent?, products: String?, scope: RetrieveSubscriptionsRequestScope?, status: RetrieveSubscriptionsRequestStatus?, requestOptions: RequestOptions?) -> GetASubscriptionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves the details of a subscription with the given `subscription_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.retrieve(
        subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
        accountId: "abCdE1FGH2Hij3KLMnOpqR",
        begin: CalendarDate("2025-01-01")!,
        end: CalendarDate("2025-12-31")!,
        products: "product-12345"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier for the subscription.
    
</dd>
</dl>

<dl>
<dd>

**accountId:** `String?` — Filter subscriptions by the associated account ID.
    
</dd>
</dl>

<dl>
<dd>

**begin:** `CalendarDate?` — Specify the beginning of a date range in yyyy-mm-dd format.
    
</dd>
</dl>

<dl>
<dd>

**end:** `CalendarDate?` — Specify the end of a date range in yyyy-mm-dd format.
    
</dd>
</dl>

<dl>
<dd>

**event:** `RetrieveSubscriptionsRequestEvent?` 

Specify the event type to filter results. Valid values include `canceled`, `charged`, `created`, `deactivated`, `trialended`, or `trialstarted`.
Must be used with the `begin` and `end` parameters.
    
</dd>
</dl>

<dl>
<dd>

**products:** `String?` — Filter subscriptions by specific product IDs. Use commas to separate multiple values.
    
</dd>
</dl>

<dl>
<dd>

**scope:** `RetrieveSubscriptionsRequestScope?` — Specify the scope to filter by `test` or `live` subscriptions. If not provided, both live and test subscriptions are returned by default.
    
</dd>
</dl>

<dl>
<dd>

**status:** `RetrieveSubscriptionsRequestStatus?` — Specify the subscription status to filter results. Valid values include `active`, `canceled`, `deactivated`, `overdue`, or `trial`.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">cancel</a>(subscriptionId: String, billingPeriod: Int?, requestOptions: RequestOptions?) -> CancelSubscriptionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Cancels an active subscription with the given `subscription_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.cancel(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier for the subscription.
    
</dd>
</dl>

<dl>
<dd>

**billingPeriod:** `Int?` 

Defines when the subscription cancellation should occur:

- **Default (End of billing period)**: `1` - Cancels the subscription at the end of the current billing period.
- **Immediate Cancellation**: `0` - Cancels the subscription immediately.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">listEntries</a>(subscriptionId: String, requestOptions: RequestOptions?) -> SubscriptionEntriesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns an array of order objects associated with the given `subscription_id`.

Each order object provides detailed information about transactions related to the subscription, including:
- **Original Order**: The initial purchase associated with the subscription.
- **Rebills**: Recurring transactions for subscription renewals.
- **Prorations and Edits**: Transactions related to prorated adjustments or subscription changes.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.listEntries(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier for the subscription.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">rebill</a>(request: Requests.ChargeSubscriptionRequest, requestOptions: RequestOptions?) -> ChargeSubscriptionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Charges a customer for their [managed subscription](https://developer.fastspring.com/docs/managed-subscriptions-and-usage-based-billing).

This API processes charges immediately and sends notifications to the customer. It is used for managed subscriptions that rely on seller actions for charges, reminders, and deactivation, with no internal subscription date tracking.

For large rebill volumes (e.g., January 1st annual renewals), we recommend to divide workloads into batches and call the endpoint sequentially, waiting for each batch to complete.Partial failures in a batch are detailed in the response for each subscription.

**Note:** Routine payment failures (e.g., insufficient funds, soft decline) are now returned with a `200` status instead of `400`. The per-subscription `result` field indicates whether that subscription succeeded or failed; see the `error` object for failure details. `400` is now reserved for requests that were rejected outright — a hard decline blocking retry until the payment method is updated, or a subscription that has exceeded its max retry limit.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.rebill(request: .init(subscriptions: [
        ChargeSubscriptionRequestSubscriptionsItem(
            subscription: "subscription-id"
        )
    ]))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.ChargeSubscriptionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">pause</a>(subscriptionId: String, request: Requests.PauseSubscriptionRequest, requestOptions: RequestOptions?) -> PauseSubscriptionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Pauses a subscription with the given `subscription_id`.

The subscription pauses on the next billing cycle date and transitions to a "paused" status instead of charging the customer.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.pause(
        subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
        request: .init(pausePeriodCount: 2)
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier for the subscription.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PauseSubscriptionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">resume</a>(subscriptionId: String, requestOptions: RequestOptions?) -> ResumeSubscriptionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Resumes a subscription that has been scheduled for a pause.

If you cancel an upcoming pause, FastSpring will immediately charge the customer and start a new billing cycle.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.resume(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier for the subscription.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">convert</a>(subscriptionId: String, requestOptions: RequestOptions?) -> ConvertExpiredTrialWithoutPaymentMethodResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a session that allows a buyer to reactivate a trial subscription and convert it to a paid subscription.

**Preconditions:**

- The subscription is a trial without any payment method added.
- The subscription was deactivated because the trial period ended without a payment method being added.
- The subscription conversion period is still active.
- Conversion is enabled for the subscription.
- The reactivation request is made within the allowed conversion period: Deactivation date + conversion days <= API call date.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.convert(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier for the subscription.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.<a href="/Sources/Resources/Subscriptions/SubscriptionsClient.swift">listHistory</a>(subscriptionId: String, scope: ListHistorySubscriptionsRequestScope?, order: ListHistorySubscriptionsRequestOrder?, requestOptions: RequestOptions?) -> SubscriptionHistoryResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns an array of subscription plan change history entries, detailing what changed, when the change occurred, and how it was modified.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.listHistory(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier for the subscription.
    
</dd>
</dl>

<dl>
<dd>

**scope:** `ListHistorySubscriptionsRequestScope?` — Specify the item type to filter results. Valid values include `base_plan` and `add_on`.
    
</dd>
</dl>

<dl>
<dd>

**order:** `ListHistorySubscriptionsRequestOrder?` — Specify the sort order of the results. Valid values include `increasing` and `decreasing`. The default value is `decreasing`.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Webhooks
<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">updateKeySecret</a>(request: Requests.UpdateKeySecretWebhooksRequest, requestOptions: RequestOptions?) -> UpdateKeySecretWebhooksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the HMAC secret for a webhook endpoint.


The HMAC secret is a key used to create an encrypted hash of the webhook payload, ensuring the integrity and authenticity of messages sent to your webhook URL.


Ensure your server can decrypt messages with the new HMAC key before
updating. Discard the old HMAC secret after the update is completed.


Visit our [Message Security](https://developer.fastspring.com/reference/message-security) section for more details on how to use this HMAC secret.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.webhooks.updateKeySecret(request: .init(
        url: "https://example.com/webhook-endpoint",
        hmacSecret: "newHmacSecret123456789"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.UpdateKeySecretWebhooksRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Coupons Codes
<details><summary><code>client.coupons.codes.<a href="/Sources/Resources/Coupons/Codes/CodesClient.swift">list</a>(couponId: String, requestOptions: RequestOptions?) -> CouponCodesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all codes associated with a coupon.

**Note:** Use this endpoint to retrieve the full list of codes for
coupons with more than 1,000 codes. The `GET /coupons/{coupon_id}`
endpoint returns a maximum of 1,000 codes.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.coupons.codes.list(couponId: "summer-sale-2026")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**couponId:** `String` — The unique path identifier for the coupon.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.coupons.codes.<a href="/Sources/Resources/Coupons/Codes/CodesClient.swift">delete</a>(couponId: String, requestOptions: RequestOptions?) -> DeleteCodesSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Permanently deletes all codes for a coupon.

**Warning:** After this operation, the coupon will have no active
codes and cannot be applied at checkout until new codes are added
via `POST /coupons/{coupon_id}`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.coupons.codes.delete(couponId: "summer-sale-2026")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**couponId:** `String` — The unique path identifier for the coupon.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Data V1
<details><summary><code>client.data.v1.<a href="/Sources/Resources/Data/V1/V1Client.swift">generateSubscriptionReport</a>(request: Requests.GenerateSubscriptionReportRequest, requestOptions: RequestOptions?) -> GenerateSubscriptionReportV1Response</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Generates a subscription report.

You can apply filters on date range, country name, product name, and product path. For each filtered variable, you can define the columns you want to include in your report and how to group results.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.data.v1.generateSubscriptionReport(request: .init(
        filter: GenerateSubscriptionReportRequestFilter(
            startDate: CalendarDate("2026-10-01")!,
            endDate: CalendarDate("2026-10-31")!
        ),
        reportColumns: [
            "product_path",
            "subscribers",
            "mrr"
        ],
        groupBy: [
            "product_path"
        ],
        pageCount: 10,
        pageNumber: 1
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.GenerateSubscriptionReportRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.data.v1.<a href="/Sources/Resources/Data/V1/V1Client.swift">generateRevenueReport</a>(request: Requests.GenerateRevenueReportRequest, requestOptions: RequestOptions?) -> GenerateRevenueReportV1Response</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Generates a revenue report.

You can apply filters on date range, country name, product name, and product path. For each filtered variable, you can define the columns you want to include in your report and how to group results.  
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.data.v1.generateRevenueReport(request: .init(
        filter: GenerateRevenueReportRequestFilter(
            startDate: CalendarDate("2026-10-01")!,
            endDate: CalendarDate("2026-10-31")!
        ),
        reportColumns: [
            "Product_Path",
            "Income_in_USD"
        ],
        groupBy: [
            "Product_Path"
        ],
        pageCount: 10,
        pageNumber: 1
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.GenerateRevenueReportRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Data V1 Jobs
<details><summary><code>client.data.v1.jobs.<a href="/Sources/Resources/Data/V1/Jobs/JobsClient.swift">list</a>(requestOptions: RequestOptions?) -> GetJobsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of all jobs and their status.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.data.v1.jobs.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.data.v1.jobs.<a href="/Sources/Resources/Data/V1/Jobs/JobsClient.swift">retrieve</a>(jobId: String, requestOptions: RequestOptions?) -> GetJobIdResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the details of an existing job with the given `job_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.data.v1.jobs.retrieve(jobId: "JOBABCDEFGHIJKLMNOPQRS1TUVWX")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**jobId:** `String` — A unique identifier for the job.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Data V1 Util
<details><summary><code>client.data.v1.util.<a href="/Sources/Resources/Data/V1/Util/UtilClient.swift">resetCache</a>(requestOptions: RequestOptions?) -> String</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Resets the cache for data service endpoints.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.data.v1.util.resetCache()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Data V1 Downloads
<details><summary><code>client.data.v1.downloads.<a href="/Sources/Resources/Data/V1/Downloads/DownloadsClient.swift">retrieve</a>(jobId: String, requestOptions: RequestOptions?) -> String</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Downloads a report with the given `job_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.data.v1.downloads.retrieve(jobId: "job_id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**jobId:** `String` — A unique identifier for the job.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Products Offers
<details><summary><code>client.products.offers.<a href="/Sources/Resources/Products/Offers/OffersClient.swift">retrieve</a>(productPath: String, type: RetrieveOffersRequestType?, requestOptions: RequestOptions?) -> GetAllOffersforProductByOfferTypeSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves product offers based on a specific `product_path` and offer type.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.offers.retrieve(productPath: "basic-laptop")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**productPath:** `String` — Unique identifier to reference a specific product, also known as the product path ID.
    
</dd>
</dl>

<dl>
<dd>

**type:** `RetrieveOffersRequestType?` — A specific type of offer available for the product.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.products.offers.<a href="/Sources/Resources/Products/Offers/OffersClient.swift">createOrUpdate</a>(productPath: String, request: Requests.CreateorupdateProductOffersRequest, requestOptions: RequestOptions?) -> ProductOffersResponses</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates product offers or updates existing product offers.

You can configure product offers to enhance the customer shopping experience by suggesting complementary or alternative products.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.offers.createOrUpdate(
        productPath: "premium-laptop",
        request: .init(products: [
            CreateorupdateProductOffersRequestProductsItem(
                product: "premium-keyboard",
                offers: [
                    CreateorupdateProductOffersRequestProductsItemOffersItem(
                        type: .crossSell,
                        display: CreateorupdateProductOffersRequestProductsItemOffersItemDisplay(
                            en: "Discover our complementary products to maximize your results."
                        ),
                        items: [
                            "wireless-mouse",
                            "keyboard-cover"
                        ]
                    ),
                    CreateorupdateProductOffersRequestProductsItemOffersItem(
                        type: .addon,
                        display: CreateorupdateProductOffersRequestProductsItemOffersItemDisplay(
                            en: "Enhance your experience with additional features."
                        ),
                        items: [
                            "extra-storage"
                        ]
                    ),
                    CreateorupdateProductOffersRequestProductsItemOffersItem(
                        type: .upsell,
                        display: CreateorupdateProductOffersRequestProductsItemOffersItemDisplay(
                            en: "Upgrade to the premium version for more features."
                        ),
                        items: [
                            "premium-laptop"
                        ]
                    ),
                    CreateorupdateProductOffersRequestProductsItemOffersItem(
                        type: .downsell,
                        display: CreateorupdateProductOffersRequestProductsItemOffersItemDisplay(
                            en: "Switch to a more affordable version of the product."
                        ),
                        items: [
                            "basic-laptop"
                        ]
                    )
                ]
            )
        ])
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**productPath:** `String` — Unique identifier to reference a specific product, also known as the product path ID.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.CreateorupdateProductOffersRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Products Price
<details><summary><code>client.products.price.<a href="/Sources/Resources/Products/Price/PriceClient.swift">list</a>(country: String?, currency: String?, limit: Int?, page: Int?, requestOptions: RequestOptions?) -> GetAllProductPriceSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all prices for all products, including product discount details.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.price.list(
        country: "US",
        currency: "USD"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**country:** `String?` — The country for which the product price is being requested. This helps filter pricing based on the country's specific pricing rules or regional offers (e.g., "US", "DE").
    
</dd>
</dl>

<dl>
<dd>

**currency:** `String?` — The currency in which the product price should be displayed. This allows the system to return the price in a specific currency (e.g., "USD", "EUR").
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Limits the number of objects returned per page (default limit is 50).
    
</dd>
</dl>

<dl>
<dd>

**page:** `Int?` — Specifies the page number of results to be returned; used together with limit to control pagination.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.products.price.<a href="/Sources/Resources/Products/Price/PriceClient.swift">retrieve</a>(productPath: String, country: String?, currency: String?, requestOptions: RequestOptions?) -> GetProductPriceSuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves prices for a specific product with the given `product_path`, including product discount details.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.products.price.retrieve(
        productPath: "basic-laptop",
        country: "US",
        currency: "USD"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**productPath:** `String` — Unique identifier to reference a specific product, also known as the product path ID.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String?` — The country for which the product price is being requested. This helps filter pricing based on the country's specific pricing rules or regional offers (e.g., "US", "DE").
    
</dd>
</dl>

<dl>
<dd>

**currency:** `String?` — The currency in which the product price should be displayed. This allows the system to return the price in a specific currency (e.g., "USD", "EUR").
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Subscriptions Coterm
<details><summary><code>client.subscriptions.coterm.<a href="/Sources/Resources/Subscriptions/Coterm/CotermClient.swift">create</a>(request: Requests.CreateCoTermGroupRequest, requestOptions: RequestOptions?) -> CoTermCreateResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new co-term group for eligible subscriptions under the same account.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.coterm.create(request: .init(
        accountId: "Mn7Op8Qr9St0Uv1Wx2Yz3A",
        coTermGroup: CreateCoTermGroupRequestCoTermGroup(

        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateCoTermGroupRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.coterm.<a href="/Sources/Resources/Subscriptions/Coterm/CotermClient.swift">retrieve</a>(cotermGroupId: String, requestOptions: RequestOptions?) -> CoTermDetailResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves details for a specific co-term group using its ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.coterm.retrieve(cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cotermGroupId:** `String` — Unique identifier for the co-term group.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.coterm.<a href="/Sources/Resources/Subscriptions/Coterm/CotermClient.swift">update</a>(cotermGroupId: String, request: Requests.UpdateCoTermGroupRequest, requestOptions: RequestOptions?) -> CoTermUpdateResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Add or remove subscriptions from an existing co-term group.

Use the `action` parameter to specify "ADD" or "REMOVE".
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.coterm.update(
        cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL",
        request: .init(
            action: .add,
            subscriptions: [
                "Fg2Hi3Jk4Lm5No6Pq7Rs8T"
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cotermGroupId:** `String` — Unique identifier for the co-term group.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.UpdateCoTermGroupRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.coterm.<a href="/Sources/Resources/Subscriptions/Coterm/CotermClient.swift">delete</a>(cotermGroupId: String, requestOptions: RequestOptions?) -> CoTermDeleteResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Dissolves the co-term group. 

Subscriptions are ungrouped and their status is set to "Opted Out". This does not cancel the subscriptions, only the grouping.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.coterm.delete(cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cotermGroupId:** `String` — Unique identifier for the co-term group.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.coterm.<a href="/Sources/Resources/Subscriptions/Coterm/CotermClient.swift">estimate</a>(cotermGroupId: String, requestOptions: RequestOptions?) -> CoTermEstimateResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Calculates proration, tax, and next charge amounts for a co-term group without executing the changes.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.coterm.estimate(cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cotermGroupId:** `String` — Unique identifier for the co-term group.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.coterm.<a href="/Sources/Resources/Subscriptions/Coterm/CotermClient.swift">execute</a>(cotermGroupId: String, requestOptions: RequestOptions?) -> CoTermExecutionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Finalizes the co-term group and applies billing changes.

This operation generates an Order ID and returns the new aligned billing period dates for the group.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.coterm.execute(cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cotermGroupId:** `String` — Unique identifier for the co-term group.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Subscriptions ProformaInvoice
<details><summary><code>client.subscriptions.proformaInvoice.<a href="/Sources/Resources/Subscriptions/ProformaInvoice/ProformaInvoiceClient.swift">create</a>(request: Requests.CreateProformaInvoiceRequest, requestOptions: RequestOptions?) -> ProformaCreateInvoiceResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new proforma invoice that reflects changes you want to make to a subscription.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.proformaInvoice.create(request: .init(
        subscription: "1abc2DE_FGhIjKLm3NoPQR",
        product: "subscription1monthly",
        prorate: false,
        quantity: 2
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateProformaInvoiceRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.proformaInvoice.<a href="/Sources/Resources/Subscriptions/ProformaInvoice/ProformaInvoiceClient.swift">retrieve</a>(subscriptionId: String, lang: RetrieveProformaInvoiceRequestLang?, requestOptions: RequestOptions?) -> ProformaInvoiceResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a proforma invoice for the given `subscription_id`.

The invoice FastSpring returns provides an estimate of charges for the upcoming billing period, without taking into account any proposed changes to the plan.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.proformaInvoice.retrieve(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier for the subscription.
    
</dd>
</dl>

<dl>
<dd>

**lang:** `RetrieveProformaInvoiceRequestLang?` — Specify the language for the proforma invoice content. If not provided, defaults to the subscription's language or 'en'.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Subscriptions CancelSurvey
<details><summary><code>client.subscriptions.cancelSurvey.<a href="/Sources/Resources/Subscriptions/CancelSurvey/CancelSurveyClient.swift">retrieve</a>(subscriptionId: String, lang: RetrieveCancelSurveyRequestLang?, requestOptions: RequestOptions?) -> CancelSurveyResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves the cancel survey state for a specific `subscriptionId`.
- If the subscription is **active**, returns the full list of cancel reasons for display.

- If the subscription is **already canceled**, returns the selected reason, feedback, and language used during cancellation.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.cancelSurvey.retrieve(subscriptionId: "1abc2DE_FGhIjKLm3NoPQR")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**subscriptionId:** `String` — Unique identifier of the subscription.
    
</dd>
</dl>

<dl>
<dd>

**lang:** `RetrieveCancelSurveyRequestLang?` — Language code for localization.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Subscriptions CancelSurvey Response
<details><summary><code>client.subscriptions.cancelSurvey.response.<a href="/Sources/Resources/Subscriptions/CancelSurvey/Response/ResponseClient.swift">create</a>(request: Requests.CreateResponseRequest, requestOptions: RequestOptions?) -> CreateResponseResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates or updates a cancel survey for a subscription.

Either `reasonId` or `reasonName` can be provided, but `reasonId` takes precedence. 
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.cancelSurvey.response.create(request: .init(
        subscription: "aBCDE12fGH3iJkL4mNOpqr",
        cancelSurvey: CreateResponseRequestCancelSurvey(
            reasonId: .one
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateResponseRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.subscriptions.cancelSurvey.response.<a href="/Sources/Resources/Subscriptions/CancelSurvey/Response/ResponseClient.swift">query</a>(request: Requests.QueryResponseRequest, requestOptions: RequestOptions?) -> QueryResponseResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of cancel survey responses submitted within a specific date range.

Results can be filtered by `startDate`, `endDate`, and optionally by `productPath`.

Supports sorting by `creationTime` or `reasonId`, in ascending or descending order.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import DFS

private func main() async throws {
    let client = DFSClient(
        username: "<username>",
        password: "<password>"
    )

    _ = try await client.subscriptions.cancelSurvey.response.query(request: .init(
        startDate: try! Date("2025-01-01T00:00:00Z", strategy: .iso8601),
        endDate: try! Date("2026-01-31T23:59:59Z", strategy: .iso8601),
        pagination: QueryResponseRequestPagination(
            limit: 30,
            offset: 0
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.QueryResponseRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

