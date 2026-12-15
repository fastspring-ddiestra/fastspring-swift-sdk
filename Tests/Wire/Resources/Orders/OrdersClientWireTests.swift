import Foundation
import Testing
import DFS

@Suite("OrdersClient Wire Tests") struct OrdersClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "order.getall",
                  "result": "success",
                  "page": 1,
                  "limit": 50,
                  "nextPage": 2,
                  "total": 2,
                  "orders": [
                    "abcDEFgHiJklM1N-3OP9q",
                    "rST2uv1wXy279zABCd_E2f"
                  ]
                }
                """#.utf8
            )
        )
        let client = DFSClient(
            baseURL: "https://api.fern.com",
            username: "<username>",
            password: "<password>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetAllOrders(
            action: Optional("order.getall"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(50),
            nextPage: Optional(2),
            total: Optional(2),
            orders: Optional([
                GetAllOrdersOrdersItem.string(
                    "abcDEFgHiJklM1N-3OP9q"
                ),
                GetAllOrdersOrdersItem.string(
                    "rST2uv1wXy279zABCd_E2f"
                )
            ])
        )
        let response = try await client.orders.list(
            begin: CalendarDate("2025-01-01")!,
            end: CalendarDate("2025-01-31")!,
            products: "furious-falcon",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "orders": [
                    {
                      "action": "order.update",
                      "result": "success",
                      "order": "abcDEFgHiJklM1N-3OP9q"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = DFSClient(
            baseURL: "https://api.fern.com",
            username: "<username>",
            password: "<password>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UpdateOrderTagsResponse(
            orders: Optional([
                UpdateOrderTagsResponseOrdersItem(
                    action: Optional("order.update"),
                    result: Optional("success"),
                    order: Optional("abcDEFgHiJklM1N-3OP9q")
                )
            ])
        )
        let response = try await client.orders.update(
            request: .init(orders: [
                UpdateOrderTagsRequestOrdersItem(
                    order: "abcDEFgHiJklM1N-3OP9q"
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "order": "abcDEFgHiJklM1N-3OP9q",
                  "id": "abcDEFgHiJklM1N-3OP9q",
                  "reference": "ABC1234567-8910-11121D",
                  "buyerReference": "buyerReference",
                  "ipAddress": "12.100.123.124",
                  "completed": true,
                  "changed": 1723838225894,
                  "changedValue": 1723838225894,
                  "changedInSeconds": 1723838225,
                  "changedDisplay": "8/16/24",
                  "changedDisplayISO8601": "2024-08-16",
                  "changedDisplayEmailEnhancements": "Aug 16, 2024",
                  "changedDisplayEmailEnhancementsWithTime": "Aug 16, 2024 07:57:05 PM",
                  "language": "en",
                  "live": false,
                  "currency": "USD",
                  "payoutCurrency": "USD",
                  "quote": "quote",
                  "invoiceUrl": "https://yourexamplestore.onfastspring.com/account/order/YES191015-1265-35113/invoice",
                  "paymentMethodType": "paymentMethodType",
                  "changedDate": "2024-01-15T09:30:00Z",
                  "changedDateDisplay": "changedDateDisplay",
                  "changedDateValue": 1000000,
                  "lastFourDigits": "lastFourDigits",
                  "paymentMethodEmail": "paymentMethodEmail",
                  "discountTotalDisplay": "discountTotalDisplay",
                  "siteId": "LDN5SX4KBZCI2",
                  "account": "abcDEFgHiJklM1N-3OP9q",
                  "total": 10,
                  "totalDisplay": "$10.00",
                  "totalInPayoutCurrency": 10,
                  "totalInPayoutCurrencyDisplay": "$10.00",
                  "tax": 0,
                  "taxDisplay": "$0.00",
                  "taxInPayoutCurrency": 0,
                  "taxInPayoutCurrencyDisplay": "$0.00",
                  "subtotal": 10,
                  "subtotalDisplay": "$10.00",
                  "subtotalInPayoutCurrency": 10,
                  "subtotalInPayoutCurrencyDisplay": "$10.00",
                  "discount": 0,
                  "discountDisplay": "$0.00",
                  "discountInPayoutCurrency": 0,
                  "discountInPayoutCurrencyDisplay": "$0.00",
                  "discountWithTax": 0,
                  "discountWithTaxDisplay": "$0.00",
                  "discountWithTaxInPayoutCurrency": 0,
                  "discountWithTaxInPayoutCurrencyDisplay": "$0.00",
                  "billDescriptor": "FS* fsprg.com",
                  "payment": {
                    "type": "test",
                    "creditcard": "visa",
                    "cardEnding": "wire",
                    "bank": "4242"
                  },
                  "customer": {
                    "first": "Jane",
                    "last": "Doe",
                    "email": "first.last@domain.com",
                    "phone": "555-555-5555",
                    "subscribed": true
                  },
                  "address": {
                    "city": "Santa Barbara",
                    "regionCode": "CA",
                    "regionDisplay": "California",
                    "region": "California",
                    "postalCode": "93101",
                    "country": "US",
                    "display": "Santa Barbara, California, 93101, US"
                  },
                  "recipients": [
                    {
                      "recipient": {
                        "first": "First",
                        "last": "Last",
                        "email": "first.last@domain.com",
                        "company": "Company Name",
                        "phone": "555-555-5555",
                        "subscribed": true,
                        "account": "abcDEFgHiJklM1N-3OP9q",
                        "address": {
                          "city": "Santa Barbara",
                          "regionCode": "CA",
                          "regionDisplay": "California",
                          "region": "California",
                          "postalCode": "93101",
                          "country": "US",
                          "display": "Santa Barbara, California, 93101, US"
                        }
                      }
                    }
                  ],
                  "notes": [
                    {
                      "note": "This is my note.",
                      "creator": "jane.doe@example.com"
                    }
                  ],
                  "items": [
                    {
                      "product": "furious-falcon",
                      "quantity": 1,
                      "display": "Furious Falcon",
                      "sku": "sku",
                      "imageUrl": "https://image.com/furious-falcon-logo.png",
                      "shortDisplay": "Furious Falcon",
                      "subtotal": 10,
                      "subtotalDisplay": "$10.00",
                      "subtotalInPayoutCurrency": 10,
                      "subtotalInPayoutCurrencyDisplay": "$10.00",
                      "discount": 0,
                      "discountDisplay": "$0.00",
                      "discountInPayoutCurrency": 0,
                      "discountInPayoutCurrencyDisplay": "$0.00",
                      "isAddon": true,
                      "fulfillments": {
                        "key": "value"
                      },
                      "driver": {
                        "type": "cross-sell",
                        "path": "example-monthly-subscription"
                      },
                      "withholdings": {
                        "taxWithholdings": false
                      },
                      "proratedItemChangeAmount": 0,
                      "proratedItemChangeAmountDisplay": "$0.00",
                      "proratedItemChangeAmountInPayoutCurrency": 0,
                      "proratedItemChangeAmountInPayoutCurrencyDisplay": "$0.00",
                      "proratedItemProratedCharge": 0,
                      "proratedItemProratedChargeDisplay": "$0.00",
                      "proratedItemProratedChargeInPayoutCurrency": 0,
                      "proratedItemProratedChargeInPayoutCurrencyDisplay": "$0.00",
                      "proratedItemCreditAmount": 0,
                      "proratedItemCreditAmountDisplay": "$0.00",
                      "proratedItemCreditAmountInPayoutCurrency": 0,
                      "proratedItemCreditAmountInPayoutCurrencyDisplay": "$0.00",
                      "proratedItemTaxAmount": 0,
                      "proratedItemTaxAmountDisplay": "$0.00",
                      "proratedItemTaxAmountInPayoutCurrency": 0,
                      "proratedItemTaxAmountInPayoutCurrencyDisplay": "$0.00",
                      "proratedItemTotal": 0,
                      "proratedItemTotalDisplay": "$0.00",
                      "proratedItemTotalInPayoutCurrency": 0,
                      "proratedItemTotalInPayoutCurrencyDisplay": "$0.00"
                    }
                  ],
                  "action": "order.get",
                  "result": "success"
                }
                """#.utf8
            )
        )
        let client = DFSClient(
            baseURL: "https://api.fern.com",
            username: "<username>",
            password: "<password>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetOrdersById(
            order: Optional("abcDEFgHiJklM1N-3OP9q"),
            id: Optional("abcDEFgHiJklM1N-3OP9q"),
            reference: Optional("ABC1234567-8910-11121D"),
            buyerReference: Optional(Nullable<String>.value("buyerReference")),
            ipAddress: Optional("12.100.123.124"),
            completed: Optional(true),
            changed: Optional(1723838225894),
            changedValue: Optional(1723838225894),
            changedInSeconds: Optional(1723838225),
            changedDisplay: Optional("8/16/24"),
            changedDisplayIso8601: Optional(CalendarDate("2024-08-16")!),
            changedDisplayEmailEnhancements: Optional("Aug 16, 2024"),
            changedDisplayEmailEnhancementsWithTime: Optional("Aug 16, 2024 07:57:05 PM"),
            language: Optional("en"),
            live: Optional(false),
            currency: Optional("USD"),
            payoutCurrency: Optional("USD"),
            quote: Optional("quote"),
            invoiceUrl: Optional("https://yourexamplestore.onfastspring.com/account/order/YES191015-1265-35113/invoice"),
            paymentMethodType: Optional("paymentMethodType"),
            changedDate: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            changedDateDisplay: Optional("changedDateDisplay"),
            changedDateValue: Optional(1000000),
            lastFourDigits: Optional("lastFourDigits"),
            paymentMethodEmail: Optional("paymentMethodEmail"),
            discountTotalDisplay: Optional("discountTotalDisplay"),
            siteId: Optional("LDN5SX4KBZCI2"),
            account: Optional("abcDEFgHiJklM1N-3OP9q"),
            total: Optional(10),
            totalDisplay: Optional("$10.00"),
            totalInPayoutCurrency: Optional(10),
            totalInPayoutCurrencyDisplay: Optional("$10.00"),
            tax: Optional(0),
            taxDisplay: Optional("$0.00"),
            taxInPayoutCurrency: Optional(0),
            taxInPayoutCurrencyDisplay: Optional("$0.00"),
            subtotal: Optional(10),
            subtotalDisplay: Optional("$10.00"),
            subtotalInPayoutCurrency: Optional(10),
            subtotalInPayoutCurrencyDisplay: Optional("$10.00"),
            discount: Optional(0),
            discountDisplay: Optional("$0.00"),
            discountInPayoutCurrency: Optional(0),
            discountInPayoutCurrencyDisplay: Optional("$0.00"),
            discountWithTax: Optional(0),
            discountWithTaxDisplay: Optional("$0.00"),
            discountWithTaxInPayoutCurrency: Optional(0),
            discountWithTaxInPayoutCurrencyDisplay: Optional("$0.00"),
            billDescriptor: Optional("FS* fsprg.com"),
            payment: Optional(GetOrdersByIdPayment(
                type: Optional("test"),
                creditcard: Optional("visa"),
                cardEnding: Optional("wire"),
                bank: Optional("4242")
            )),
            customer: Optional(GetOrdersByIdCustomer(
                first: Optional("Jane"),
                last: Optional("Doe"),
                email: Optional("first.last@domain.com"),
                phone: Optional("555-555-5555"),
                subscribed: Optional(true)
            )),
            address: Optional(GetOrdersByIdAddress(
                city: Optional("Santa Barbara"),
                regionCode: Optional("CA"),
                regionDisplay: Optional("California"),
                region: Optional("California"),
                postalCode: Optional("93101"),
                country: Optional("US"),
                display: Optional("Santa Barbara, California, 93101, US")
            )),
            recipients: Optional([
                GetOrdersByIdRecipientsItem(
                    recipient: Optional(GetOrdersByIdRecipient(
                        first: Optional("First"),
                        last: Optional("Last"),
                        email: Optional("first.last@domain.com"),
                        company: Optional("Company Name"),
                        phone: Optional("555-555-5555"),
                        subscribed: Optional(true),
                        account: Optional("abcDEFgHiJklM1N-3OP9q"),
                        address: Optional(GetOrdersByIdRecipientAddress(
                            city: Optional("Santa Barbara"),
                            regionCode: Optional("CA"),
                            regionDisplay: Optional("California"),
                            region: Optional("California"),
                            postalCode: Optional("93101"),
                            country: Optional("US"),
                            display: Optional("Santa Barbara, California, 93101, US")
                        ))
                    ))
                )
            ]),
            notes: Optional([
                GetOrdersByIdNotesItem(
                    note: Optional("This is my note."),
                    creator: Optional("jane.doe@example.com")
                )
            ]),
            items: Optional([
                GetOrdersByIdItemsItem(
                    product: Optional("furious-falcon"),
                    quantity: Optional(1),
                    display: Optional("Furious Falcon"),
                    sku: Optional("sku"),
                    imageUrl: Optional("https://image.com/furious-falcon-logo.png"),
                    shortDisplay: Optional("Furious Falcon"),
                    subtotal: Optional(10),
                    subtotalDisplay: Optional("$10.00"),
                    subtotalInPayoutCurrency: Optional(10),
                    subtotalInPayoutCurrencyDisplay: Optional("$10.00"),
                    discount: Optional(0),
                    discountDisplay: Optional("$0.00"),
                    discountInPayoutCurrency: Optional(0),
                    discountInPayoutCurrencyDisplay: Optional("$0.00"),
                    isAddon: Optional(true),
                    fulfillments: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    driver: Optional(GetOrdersByIdItemsItemDriver(
                        type: Optional("cross-sell"),
                        path: Optional("example-monthly-subscription")
                    )),
                    withholdings: Optional(GetOrdersByIdItemsItemWithholdings(
                        taxWithholdings: Optional(false)
                    )),
                    proratedItemChangeAmount: Optional(0),
                    proratedItemChangeAmountDisplay: Optional("$0.00"),
                    proratedItemChangeAmountInPayoutCurrency: Optional(0),
                    proratedItemChangeAmountInPayoutCurrencyDisplay: Optional("$0.00"),
                    proratedItemProratedCharge: Optional(0),
                    proratedItemProratedChargeDisplay: Optional("$0.00"),
                    proratedItemProratedChargeInPayoutCurrency: Optional(0),
                    proratedItemProratedChargeInPayoutCurrencyDisplay: Optional("$0.00"),
                    proratedItemCreditAmount: Optional(0),
                    proratedItemCreditAmountDisplay: Optional("$0.00"),
                    proratedItemCreditAmountInPayoutCurrency: Optional(0),
                    proratedItemCreditAmountInPayoutCurrencyDisplay: Optional("$0.00"),
                    proratedItemTaxAmount: Optional(0),
                    proratedItemTaxAmountDisplay: Optional("$0.00"),
                    proratedItemTaxAmountInPayoutCurrency: Optional(0),
                    proratedItemTaxAmountInPayoutCurrencyDisplay: Optional("$0.00"),
                    proratedItemTotal: Optional(0),
                    proratedItemTotalDisplay: Optional("$0.00"),
                    proratedItemTotalInPayoutCurrency: Optional(0),
                    proratedItemTotalInPayoutCurrencyDisplay: Optional("$0.00")
                )
            ]),
            action: Optional("order.get"),
            result: Optional("success")
        )
        let response = try await client.orders.retrieve(
            orderId: "abcDEFgHiJklM1N-3OP9q",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}