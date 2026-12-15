import Foundation
import Testing
import DFS

@Suite("ReturnsClient Wire Tests") struct ReturnsClientWireTests {
    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "returns": [
                    {
                      "return": "aBCDE12fGH3iJkL4mNOpqr",
                      "quote": "quote",
                      "reference": "ABC1234567-8910-11121D",
                      "completed": true,
                      "changed": 1731381500223,
                      "changedValue": 1731381500223,
                      "changedInSeconds": 1731381500,
                      "changedDisplay": "11/12/24",
                      "changedDisplayISO8601": "2024-11-12",
                      "live": false,
                      "account": "abCdE1FGH2Hij3KLMnOpqR",
                      "currency": "USD",
                      "payoutCurrency": "USD",
                      "totalReturn": 5,
                      "totalReturnDisplay": "$5.00",
                      "totalReturnInPayoutCurrency": 5,
                      "totalReturnInPayoutCurrencyDisplay": "$5.00",
                      "tax": 0,
                      "taxDisplay": "$0.00",
                      "taxInPayoutCurrency": 0,
                      "taxInPayoutCurrencyDisplay": "$0.00",
                      "subtotal": 5,
                      "subtotalDisplay": "$5.00",
                      "subtotalInPayoutCurrency": 5,
                      "subtotalInPayoutCurrencyDisplay": "$5.00",
                      "totalRefundInPayoutCurrency": 5,
                      "payment": {
                        "type": "test",
                        "cardEnding": "4242"
                      },
                      "reason": "Duplicate Order",
                      "note": "As requested by customer",
                      "type": "RETURN",
                      "refundPerformerType": "api",
                      "refundSourceComponent": "refund",
                      "original": {
                        "id": "AbC1D2eFGH34ijklmnopQrs",
                        "order": "AbC1D2eFGH34ijklmnopQrs",
                        "reference": "ABC123456-7891-01112",
                        "account": "abCdE1FGH2Hij3KLMnOpqR",
                        "currency": "USD",
                        "payoutCurrency": "USD",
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
                        "notes": [
                          "notes"
                        ],
                        "tags": {
                          "TagKey1": "test123",
                          "TagKey2": "TagValue2"
                        }
                      },
                      "customer": {
                        "first": "Jane",
                        "last": "Doe",
                        "email": "jane.doe@example.com",
                        "company": "Example Company",
                        "phone": "5555551234",
                        "subscribed": true
                      },
                      "items": [
                        {
                          "product": "furious-falcon",
                          "quantity": 0,
                          "display": "Furious Falcon",
                          "sku": "sku-12345",
                          "refundType": "Partial Refund",
                          "subtotal": 5,
                          "subtotalDisplay": "$5.00",
                          "subtotalInPayoutCurrency": 5,
                          "subtotalInPayoutCurrencyDisplay": "$5.00",
                          "attributes": {
                            "AttributeKey1": "AttributeValue1",
                            "AttributeKey2": "AttributeValue2"
                          },
                          "withholdings": {
                            "taxWithholdings": false
                          }
                        }
                      ],
                      "refundPerformer": "jane.doe@example.com",
                      "action": "return.create",
                      "result": "success"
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
        let expectedResponse = PostReturnsResponse(
            returns: Optional([
                PostReturnsResponseReturnsItem(
                    return: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    quote: Optional(Nullable<String>.value("quote")),
                    reference: Optional("ABC1234567-8910-11121D"),
                    completed: Optional(true),
                    changed: Optional(1731381500223),
                    changedValue: Optional(1731381500223),
                    changedInSeconds: Optional(1731381500),
                    changedDisplay: Optional("11/12/24"),
                    changedDisplayIso8601: Optional(CalendarDate("2024-11-12")!),
                    live: Optional(false),
                    account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                    currency: Optional("USD"),
                    payoutCurrency: Optional("USD"),
                    totalReturn: Optional(5),
                    totalReturnDisplay: Optional("$5.00"),
                    totalReturnInPayoutCurrency: Optional(5),
                    totalReturnInPayoutCurrencyDisplay: Optional("$5.00"),
                    tax: Optional(0),
                    taxDisplay: Optional("$0.00"),
                    taxInPayoutCurrency: Optional(0),
                    taxInPayoutCurrencyDisplay: Optional("$0.00"),
                    subtotal: Optional(5),
                    subtotalDisplay: Optional("$5.00"),
                    subtotalInPayoutCurrency: Optional(5),
                    subtotalInPayoutCurrencyDisplay: Optional("$5.00"),
                    totalRefundInPayoutCurrency: Optional(5),
                    payment: Optional(PostReturnsResponseReturnsItemPayment(
                        type: Optional("test"),
                        cardEnding: Optional("4242")
                    )),
                    reason: Optional("Duplicate Order"),
                    note: Optional("As requested by customer"),
                    type: Optional("RETURN"),
                    refundPerformerType: Optional("api"),
                    refundSourceComponent: Optional("refund"),
                    original: Optional(PostReturnsResponseReturnsItemOriginal(
                        id: Optional("AbC1D2eFGH34ijklmnopQrs"),
                        order: Optional("AbC1D2eFGH34ijklmnopQrs"),
                        reference: Optional("ABC123456-7891-01112"),
                        account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                        currency: Optional("USD"),
                        payoutCurrency: Optional("USD"),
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
                        notes: Optional([
                            "notes"
                        ]),
                        tags: Optional([
                            "TagKey1": "test123", 
                            "TagKey2": "TagValue2"
                        ])
                    )),
                    customer: Optional(PostReturnsResponseReturnsItemCustomer(
                        first: Optional("Jane"),
                        last: Optional("Doe"),
                        email: Optional("jane.doe@example.com"),
                        company: Optional(Nullable<String>.value("Example Company")),
                        phone: Optional("5555551234"),
                        subscribed: Optional(true)
                    )),
                    items: Optional([
                        PostReturnsResponseReturnsItemItemsItem(
                            product: Optional("furious-falcon"),
                            quantity: Optional(0),
                            display: Optional("Furious Falcon"),
                            sku: Optional(Nullable<String>.value("sku-12345")),
                            refundType: Optional("Partial Refund"),
                            subtotal: Optional(5),
                            subtotalDisplay: Optional("$5.00"),
                            subtotalInPayoutCurrency: Optional(5),
                            subtotalInPayoutCurrencyDisplay: Optional("$5.00"),
                            attributes: Optional([
                                "AttributeKey1": "AttributeValue1", 
                                "AttributeKey2": "AttributeValue2"
                            ]),
                            withholdings: Optional(PostReturnsResponseReturnsItemItemsItemWithholdings(
                                taxWithholdings: Optional(false)
                            ))
                        )
                    ]),
                    refundPerformer: Optional("jane.doe@example.com"),
                    action: Optional("return.create"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.returns.create(
            request: .init(returns: [
                PostReturnsRequestReturnsItem(
                    order: "abCdE1FGH2Hij3KLMnOpqR",
                    reason: .duplicateOrder,
                    note: "As requested by customer",
                    notification: .original,
                    refundType: .full
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "returns": [
                    {
                      "return": "aBCDE12fGH3iJkL4mNOpqr",
                      "quote": "quote",
                      "reference": "ABC1234567-8910-11121D",
                      "completed": true,
                      "changed": 1731381500223,
                      "changedValue": 1731381500223,
                      "changedInSeconds": 1731381500,
                      "changedDisplay": "11/12/24",
                      "changedDisplayISO8601": "2024-11-12",
                      "live": false,
                      "account": "abCdE1FGH2Hij3KLMnOpqR",
                      "currency": "USD",
                      "payoutCurrency": "USD",
                      "totalReturn": 5,
                      "totalReturnDisplay": "$5.00",
                      "totalReturnInPayoutCurrency": 5,
                      "totalReturnInPayoutCurrencyDisplay": "$5.00",
                      "tax": 0,
                      "taxDisplay": "$0.00",
                      "taxInPayoutCurrency": 0,
                      "taxInPayoutCurrencyDisplay": "$0.00",
                      "subtotal": 5,
                      "subtotalDisplay": "$5.00",
                      "subtotalInPayoutCurrency": 5,
                      "subtotalInPayoutCurrencyDisplay": "$5.00",
                      "totalRefundInPayoutCurrency": 5,
                      "payment": {
                        "type": "test",
                        "cardEnding": "4242"
                      },
                      "reason": "Duplicate Order",
                      "note": "As requested by customer",
                      "type": "RETURN",
                      "refundPerformerType": "api",
                      "refundSourceComponent": "refund",
                      "original": {
                        "id": "AbC1D2eFGH34ijklmnopQrs",
                        "order": "AbC1D2eFGH34ijklmnopQrs",
                        "reference": "ABC123456-7891-01112",
                        "account": "abCdE1FGH2Hij3KLMnOpqR",
                        "currency": "USD",
                        "payoutCurrency": "USD",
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
                        "notes": [
                          "notes"
                        ],
                        "tags": {
                          "TagKey1": "test123",
                          "TagKey2": "TagValue2"
                        }
                      },
                      "customer": {
                        "first": "Jane",
                        "last": "Doe",
                        "email": "jane.doe@example.com",
                        "company": "Example Company",
                        "phone": "5555551234",
                        "subscribed": true
                      },
                      "items": [
                        {
                          "product": "furious-falcon",
                          "quantity": 0,
                          "display": "Furious Falcon",
                          "sku": "sku-12345",
                          "refundType": "Partial Refund",
                          "subtotal": 5,
                          "subtotalDisplay": "$5.00",
                          "subtotalInPayoutCurrency": 5,
                          "subtotalInPayoutCurrencyDisplay": "$5.00",
                          "attributes": {
                            "AttributeKey1": "AttributeValue1",
                            "AttributeKey2": "AttributeValue2"
                          },
                          "withholdings": {
                            "taxWithholdings": false
                          }
                        }
                      ],
                      "refundPerformer": "jane.doe@example.com",
                      "action": "return.create",
                      "result": "success"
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
        let expectedResponse = PostReturnsResponse(
            returns: Optional([
                PostReturnsResponseReturnsItem(
                    return: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    quote: Optional(Nullable<String>.value("quote")),
                    reference: Optional("ABC1234567-8910-11121D"),
                    completed: Optional(true),
                    changed: Optional(1731381500223),
                    changedValue: Optional(1731381500223),
                    changedInSeconds: Optional(1731381500),
                    changedDisplay: Optional("11/12/24"),
                    changedDisplayIso8601: Optional(CalendarDate("2024-11-12")!),
                    live: Optional(false),
                    account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                    currency: Optional("USD"),
                    payoutCurrency: Optional("USD"),
                    totalReturn: Optional(5),
                    totalReturnDisplay: Optional("$5.00"),
                    totalReturnInPayoutCurrency: Optional(5),
                    totalReturnInPayoutCurrencyDisplay: Optional("$5.00"),
                    tax: Optional(0),
                    taxDisplay: Optional("$0.00"),
                    taxInPayoutCurrency: Optional(0),
                    taxInPayoutCurrencyDisplay: Optional("$0.00"),
                    subtotal: Optional(5),
                    subtotalDisplay: Optional("$5.00"),
                    subtotalInPayoutCurrency: Optional(5),
                    subtotalInPayoutCurrencyDisplay: Optional("$5.00"),
                    totalRefundInPayoutCurrency: Optional(5),
                    payment: Optional(PostReturnsResponseReturnsItemPayment(
                        type: Optional("test"),
                        cardEnding: Optional("4242")
                    )),
                    reason: Optional("Duplicate Order"),
                    note: Optional("As requested by customer"),
                    type: Optional("RETURN"),
                    refundPerformerType: Optional("api"),
                    refundSourceComponent: Optional("refund"),
                    original: Optional(PostReturnsResponseReturnsItemOriginal(
                        id: Optional("AbC1D2eFGH34ijklmnopQrs"),
                        order: Optional("AbC1D2eFGH34ijklmnopQrs"),
                        reference: Optional("ABC123456-7891-01112"),
                        account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                        currency: Optional("USD"),
                        payoutCurrency: Optional("USD"),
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
                        notes: Optional([
                            "notes"
                        ]),
                        tags: Optional([
                            "TagKey1": "test123", 
                            "TagKey2": "TagValue2"
                        ])
                    )),
                    customer: Optional(PostReturnsResponseReturnsItemCustomer(
                        first: Optional("Jane"),
                        last: Optional("Doe"),
                        email: Optional("jane.doe@example.com"),
                        company: Optional(Nullable<String>.value("Example Company")),
                        phone: Optional("5555551234"),
                        subscribed: Optional(true)
                    )),
                    items: Optional([
                        PostReturnsResponseReturnsItemItemsItem(
                            product: Optional("furious-falcon"),
                            quantity: Optional(0),
                            display: Optional("Furious Falcon"),
                            sku: Optional(Nullable<String>.value("sku-12345")),
                            refundType: Optional("Partial Refund"),
                            subtotal: Optional(5),
                            subtotalDisplay: Optional("$5.00"),
                            subtotalInPayoutCurrency: Optional(5),
                            subtotalInPayoutCurrencyDisplay: Optional("$5.00"),
                            attributes: Optional([
                                "AttributeKey1": "AttributeValue1", 
                                "AttributeKey2": "AttributeValue2"
                            ]),
                            withholdings: Optional(PostReturnsResponseReturnsItemItemsItemWithholdings(
                                taxWithholdings: Optional(false)
                            ))
                        )
                    ]),
                    refundPerformer: Optional("jane.doe@example.com"),
                    action: Optional("return.create"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.returns.create(
            request: .init(returns: [
                PostReturnsRequestReturnsItem(
                    order: "abCdE1FGH2Hij3KLMnOpqR",
                    reason: .duplicateOrder,
                    note: "As requested by customer",
                    notification: .original,
                    refundType: .partial,
                    items: [
                        PostReturnsRequestReturnsItemItemsItem(
                            product: "your-product-path-ID-1",
                            amount: 15.75
                        )
                    ]
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "returns": [
                    {
                      "return": "aBCDE12fGH3iJkL4mNOpqr",
                      "quote": "quote",
                      "reference": "ABC1234567-8910-11121D",
                      "completed": true,
                      "changed": 1731381500223,
                      "changedValue": 1731381500223,
                      "changedInSeconds": 1731381500,
                      "changedDisplay": "11/12/24",
                      "changedDisplayISO8601": "2024-11-12",
                      "live": false,
                      "account": "abCdE1FGH2Hij3KLMnOpqR",
                      "currency": "USD",
                      "payoutCurrency": "USD",
                      "totalReturn": 5,
                      "totalReturnDisplay": "$5.00",
                      "totalReturnInPayoutCurrency": 5,
                      "totalReturnInPayoutCurrencyDisplay": "$5.00",
                      "tax": 0,
                      "taxDisplay": "$0.00",
                      "taxInPayoutCurrency": 0,
                      "taxInPayoutCurrencyDisplay": "$0.00",
                      "subtotal": 5,
                      "subtotalDisplay": "$5.00",
                      "subtotalInPayoutCurrency": 5,
                      "subtotalInPayoutCurrencyDisplay": "$5.00",
                      "totalRefundInPayoutCurrency": 5,
                      "payment": {
                        "type": "test",
                        "cardEnding": "4242"
                      },
                      "reason": "Duplicate Order",
                      "note": "As requested by customer",
                      "type": "RETURN",
                      "refundPerformerType": "api",
                      "refundSourceComponent": "refund",
                      "original": {
                        "id": "AbC1D2eFGH34ijklmnopQrs",
                        "order": "AbC1D2eFGH34ijklmnopQrs",
                        "reference": "ABC123456-7891-01112",
                        "account": "abCdE1FGH2Hij3KLMnOpqR",
                        "currency": "USD",
                        "payoutCurrency": "USD",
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
                        "notes": [
                          "notes"
                        ],
                        "tags": {
                          "TagKey1": "test123",
                          "TagKey2": "TagValue2"
                        }
                      },
                      "customer": {
                        "first": "Jane",
                        "last": "Doe",
                        "email": "jane.doe@example.com",
                        "company": "Example Company",
                        "phone": "5555551234",
                        "subscribed": true
                      },
                      "items": [
                        {
                          "product": "furious-falcon",
                          "quantity": 0,
                          "display": "Furious Falcon",
                          "sku": "sku-12345",
                          "refundType": "Partial Refund",
                          "subtotal": 5,
                          "subtotalDisplay": "$5.00",
                          "subtotalInPayoutCurrency": 5,
                          "subtotalInPayoutCurrencyDisplay": "$5.00",
                          "attributes": {
                            "AttributeKey1": "AttributeValue1",
                            "AttributeKey2": "AttributeValue2"
                          },
                          "withholdings": {
                            "taxWithholdings": false
                          }
                        }
                      ],
                      "refundPerformer": "jane.doe@example.com",
                      "action": "return.create",
                      "result": "success"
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
        let expectedResponse = PostReturnsResponse(
            returns: Optional([
                PostReturnsResponseReturnsItem(
                    return: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    quote: Optional(Nullable<String>.value("quote")),
                    reference: Optional("ABC1234567-8910-11121D"),
                    completed: Optional(true),
                    changed: Optional(1731381500223),
                    changedValue: Optional(1731381500223),
                    changedInSeconds: Optional(1731381500),
                    changedDisplay: Optional("11/12/24"),
                    changedDisplayIso8601: Optional(CalendarDate("2024-11-12")!),
                    live: Optional(false),
                    account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                    currency: Optional("USD"),
                    payoutCurrency: Optional("USD"),
                    totalReturn: Optional(5),
                    totalReturnDisplay: Optional("$5.00"),
                    totalReturnInPayoutCurrency: Optional(5),
                    totalReturnInPayoutCurrencyDisplay: Optional("$5.00"),
                    tax: Optional(0),
                    taxDisplay: Optional("$0.00"),
                    taxInPayoutCurrency: Optional(0),
                    taxInPayoutCurrencyDisplay: Optional("$0.00"),
                    subtotal: Optional(5),
                    subtotalDisplay: Optional("$5.00"),
                    subtotalInPayoutCurrency: Optional(5),
                    subtotalInPayoutCurrencyDisplay: Optional("$5.00"),
                    totalRefundInPayoutCurrency: Optional(5),
                    payment: Optional(PostReturnsResponseReturnsItemPayment(
                        type: Optional("test"),
                        cardEnding: Optional("4242")
                    )),
                    reason: Optional("Duplicate Order"),
                    note: Optional("As requested by customer"),
                    type: Optional("RETURN"),
                    refundPerformerType: Optional("api"),
                    refundSourceComponent: Optional("refund"),
                    original: Optional(PostReturnsResponseReturnsItemOriginal(
                        id: Optional("AbC1D2eFGH34ijklmnopQrs"),
                        order: Optional("AbC1D2eFGH34ijklmnopQrs"),
                        reference: Optional("ABC123456-7891-01112"),
                        account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                        currency: Optional("USD"),
                        payoutCurrency: Optional("USD"),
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
                        notes: Optional([
                            "notes"
                        ]),
                        tags: Optional([
                            "TagKey1": "test123", 
                            "TagKey2": "TagValue2"
                        ])
                    )),
                    customer: Optional(PostReturnsResponseReturnsItemCustomer(
                        first: Optional("Jane"),
                        last: Optional("Doe"),
                        email: Optional("jane.doe@example.com"),
                        company: Optional(Nullable<String>.value("Example Company")),
                        phone: Optional("5555551234"),
                        subscribed: Optional(true)
                    )),
                    items: Optional([
                        PostReturnsResponseReturnsItemItemsItem(
                            product: Optional("furious-falcon"),
                            quantity: Optional(0),
                            display: Optional("Furious Falcon"),
                            sku: Optional(Nullable<String>.value("sku-12345")),
                            refundType: Optional("Partial Refund"),
                            subtotal: Optional(5),
                            subtotalDisplay: Optional("$5.00"),
                            subtotalInPayoutCurrency: Optional(5),
                            subtotalInPayoutCurrencyDisplay: Optional("$5.00"),
                            attributes: Optional([
                                "AttributeKey1": "AttributeValue1", 
                                "AttributeKey2": "AttributeValue2"
                            ]),
                            withholdings: Optional(PostReturnsResponseReturnsItemItemsItemWithholdings(
                                taxWithholdings: Optional(false)
                            ))
                        )
                    ]),
                    refundPerformer: Optional("jane.doe@example.com"),
                    action: Optional("return.create"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.returns.create(
            request: .init(returns: [
                PostReturnsRequestReturnsItem(
                    order: "1-abCdE1FGH2Hij3KLMnOp",
                    reason: .duplicateOrder,
                    note: "As requested by customer",
                    notification: .original,
                    refundType: .full
                ),
                PostReturnsRequestReturnsItem(
                    order: "2-abCdE1FGH2Hij3KLMnOp",
                    reason: .duplicateOrder,
                    note: "As requested by customer",
                    notification: .original,
                    refundType: .partial,
                    items: [
                        PostReturnsRequestReturnsItemItemsItem(
                            product: "your-product-path-ID-1",
                            amount: 15.75
                        )
                    ]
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
                  "returns": [
                    {
                      "return": "aBCDE12fGH3iJkL4mNOpqr",
                      "quote": "quote",
                      "reference": "ABC1234567-8910-11121D",
                      "completed": true,
                      "changed": 1731381500223,
                      "changedValue": 1731381500223,
                      "changedInSeconds": 1731381500,
                      "changedDisplay": "11/12/24",
                      "changedDisplayISO8601": "2024-11-12",
                      "live": false,
                      "account": "abCdE1FGH2Hij3KLMnOpqR",
                      "currency": "USD",
                      "payoutCurrency": "USD",
                      "totalReturn": 5,
                      "totalReturnDisplay": "$5.00",
                      "totalReturnInPayoutCurrency": 5,
                      "totalReturnInPayoutCurrencyDisplay": "$5.00",
                      "tax": 0,
                      "taxDisplay": "$0.00",
                      "taxInPayoutCurrency": 0,
                      "taxInPayoutCurrencyDisplay": "$0.00",
                      "subtotal": 5,
                      "subtotalDisplay": "$5.00",
                      "subtotalInPayoutCurrency": 5,
                      "subtotalInPayoutCurrencyDisplay": "$5.00",
                      "totalRefundInPayoutCurrency": 5,
                      "payment": {
                        "type": "test",
                        "cardEnding": "4242"
                      },
                      "reason": "Duplicate Order",
                      "note": "As requested by customer",
                      "type": "RETURN",
                      "refundPerformerType": "api",
                      "refundSourceComponent": "refund",
                      "original": {
                        "id": "AbC1D2eFGH34ijklmnopQrs",
                        "order": "AbC1D2eFGH34ijklmnopQrs",
                        "reference": "ABC123456-7891-01112",
                        "account": "abCdE1FGH2Hij3KLMnOpqR",
                        "currency": "USD",
                        "payoutCurrency": "USD",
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
                        "notes": [
                          "notes"
                        ],
                        "tags": {
                          "TagKey1": "test123",
                          "TagKey2": "TagValue2"
                        }
                      },
                      "customer": {
                        "first": "Jane",
                        "last": "Doe",
                        "email": "jane.doe@example.com",
                        "company": "Example Company",
                        "phone": "5555551234",
                        "subscribed": true
                      },
                      "items": [
                        {
                          "product": "furious-falcon",
                          "quantity": 0,
                          "display": "Furious Falcon",
                          "sku": "sku-12345",
                          "refundType": "Partial Refund",
                          "subtotal": 5,
                          "subtotalDisplay": "$5.00",
                          "subtotalInPayoutCurrency": 5,
                          "subtotalInPayoutCurrencyDisplay": "$5.00",
                          "attributes": {
                            "AttributeKey1": "AttributeValue1",
                            "AttributeKey2": "AttributeValue2"
                          },
                          "withholdings": {
                            "taxWithholdings": false
                          }
                        }
                      ],
                      "refundPerformer": "jane.doe@example.com",
                      "action": "return.get",
                      "result": "success"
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
        let expectedResponse = GetReturnsResponse(
            returns: Optional([
                GetReturnsResponseReturnsItem(
                    return: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    quote: Optional(Nullable<String>.value("quote")),
                    reference: Optional("ABC1234567-8910-11121D"),
                    completed: Optional(true),
                    changed: Optional(1731381500223),
                    changedValue: Optional(1731381500223),
                    changedInSeconds: Optional(1731381500),
                    changedDisplay: Optional("11/12/24"),
                    changedDisplayIso8601: Optional(CalendarDate("2024-11-12")!),
                    live: Optional(false),
                    account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                    currency: Optional("USD"),
                    payoutCurrency: Optional("USD"),
                    totalReturn: Optional(5),
                    totalReturnDisplay: Optional("$5.00"),
                    totalReturnInPayoutCurrency: Optional(5),
                    totalReturnInPayoutCurrencyDisplay: Optional("$5.00"),
                    tax: Optional(0),
                    taxDisplay: Optional("$0.00"),
                    taxInPayoutCurrency: Optional(0),
                    taxInPayoutCurrencyDisplay: Optional("$0.00"),
                    subtotal: Optional(5),
                    subtotalDisplay: Optional("$5.00"),
                    subtotalInPayoutCurrency: Optional(5),
                    subtotalInPayoutCurrencyDisplay: Optional("$5.00"),
                    totalRefundInPayoutCurrency: Optional(5),
                    payment: Optional(GetReturnsResponseReturnsItemPayment(
                        type: Optional("test"),
                        cardEnding: Optional("4242")
                    )),
                    reason: Optional("Duplicate Order"),
                    note: Optional("As requested by customer"),
                    type: Optional("RETURN"),
                    refundPerformerType: Optional("api"),
                    refundSourceComponent: Optional("refund"),
                    original: Optional(GetReturnsResponseReturnsItemOriginal(
                        id: Optional("AbC1D2eFGH34ijklmnopQrs"),
                        order: Optional("AbC1D2eFGH34ijklmnopQrs"),
                        reference: Optional("ABC123456-7891-01112"),
                        account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                        currency: Optional("USD"),
                        payoutCurrency: Optional("USD"),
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
                        notes: Optional([
                            "notes"
                        ]),
                        tags: Optional([
                            "TagKey1": "test123", 
                            "TagKey2": "TagValue2"
                        ])
                    )),
                    customer: Optional(GetReturnsResponseReturnsItemCustomer(
                        first: Optional("Jane"),
                        last: Optional("Doe"),
                        email: Optional("jane.doe@example.com"),
                        company: Optional(Nullable<String>.value("Example Company")),
                        phone: Optional("5555551234"),
                        subscribed: Optional(true)
                    )),
                    items: Optional([
                        GetReturnsResponseReturnsItemItemsItem(
                            product: Optional("furious-falcon"),
                            quantity: Optional(0),
                            display: Optional("Furious Falcon"),
                            sku: Optional(Nullable<String>.value("sku-12345")),
                            refundType: Optional("Partial Refund"),
                            subtotal: Optional(5),
                            subtotalDisplay: Optional("$5.00"),
                            subtotalInPayoutCurrency: Optional(5),
                            subtotalInPayoutCurrencyDisplay: Optional("$5.00"),
                            attributes: Optional([
                                "AttributeKey1": "AttributeValue1", 
                                "AttributeKey2": "AttributeValue2"
                            ]),
                            withholdings: Optional(GetReturnsResponseReturnsItemItemsItemWithholdings(
                                taxWithholdings: Optional(false)
                            ))
                        )
                    ]),
                    refundPerformer: Optional("jane.doe@example.com"),
                    action: Optional("return.get"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.returns.retrieve(
            returnId: "aBCDE12fGH3iJkL4mNOpqr",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}