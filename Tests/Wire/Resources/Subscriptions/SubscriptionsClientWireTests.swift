import Foundation
import Testing
import DFS

@Suite("SubscriptionsClient Wire Tests") struct SubscriptionsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "subscription.lookup",
                  "result": "success",
                  "page": 1,
                  "limit": 50,
                  "nextPage": 3,
                  "total": 3,
                  "subscriptions": [
                    "1abc2DE_FGhIjKLm3NoPQR",
                    "a12cD2-eFGhIjKLXn4OPq",
                    "12cDfgHIjKLmNOPqRs_tUVa"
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
        let expectedResponse = GetAllSubscriptionsInstancesResponse(
            action: Optional("subscription.lookup"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(50),
            nextPage: Optional(Nullable<Int>.value(3)),
            total: Optional(3),
            subscriptions: Optional([
                GetAllSubscriptionsInstancesResponseSubscriptionsItem.string(
                    "1abc2DE_FGhIjKLm3NoPQR"
                ),
                GetAllSubscriptionsInstancesResponseSubscriptionsItem.string(
                    "a12cD2-eFGhIjKLXn4OPq"
                ),
                GetAllSubscriptionsInstancesResponseSubscriptionsItem.string(
                    "12cDfgHIjKLmNOPqRs_tUVa"
                )
            ])
        )
        let response = try await client.subscriptions.list(
            accountId: "abCdE1FGH2Hij3KLMnOpqR",
            begin: CalendarDate("2025-01-01")!,
            end: CalendarDate("2025-12-31")!,
            products: "product-12345",
            page: 1,
            limit: 50,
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
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    product: "new-monthly-subscription",
                    quantity: 1,
                    coupons: [
                        "coupon_code"
                    ],
                    prorate: true
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    product: "subscription-product-1",
                    quantity: 1,
                    next: try! Date("2024-04-04T00:00:00Z", strategy: .iso8601),
                    end: CalendarDate("2025-12-31")!,
                    coupons: [
                        "valid_coupon_code"
                    ],
                    prorate: false
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    pricing: UpdateSubscriptionsRequestSubscriptionsItemPricing(
                        price: UpdateSubscriptionsRequestSubscriptionsItemPricingPrice(
                            usd: 10
                        )
                    )
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update4() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    pricing: UpdateSubscriptionsRequestSubscriptionsItemPricing(
                        price: UpdateSubscriptionsRequestSubscriptionsItemPricingPrice(
                            usd: 10
                        ),
                        discount: DiscountSubscription(
                            type: .amount,
                            amount: 3.5,
                            duration: "all"
                        )
                    )
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update5() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    pricing: UpdateSubscriptionsRequestSubscriptionsItemPricing(
                        price: UpdateSubscriptionsRequestSubscriptionsItemPricingPrice(
                            usd: 9.95
                        ),
                        discount: DiscountSubscription(
                            type: .percent,
                            percentage: 5,
                            duration: "2"
                        )
                    )
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update6() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "subscription-id",
                    prorate: true,
                    preview: true
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update7() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    addons: [
                        UpdateSubscriptionsRequestSubscriptionsItemAddonsItem(
                            product: "add-on-product-path",
                            quantity: 20,
                            pricing: UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricing(
                                price: UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricingPrice(
                                    usd: 5
                                )
                            )
                        )
                    ],
                    prorate: true
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update8() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    addons: [
                        UpdateSubscriptionsRequestSubscriptionsItemAddonsItem(
                            product: "existing-add-on-product-being-removed",
                            quantity: 0
                        )
                    ],
                    prorate: false
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update9() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr"
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update10() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    manualRenew: true
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update11() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    end: CalendarDate("2025-12-31")!,
                    isEndDateSet: true,
                    remainingPeriods: .value(4)
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update12() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr"
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update13() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    taxExemptId: "tax-exempt-id"
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update14() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    taxExemptId: ""
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update15() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    product: "new-monthly-subscription",
                    quantity: 1,
                    coupons: [
                        "coupon_code"
                    ],
                    prorate: true
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update16() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "add-on-subscription",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-01T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-30T00:00:00Z",
                        "previousRemainingDays": 29,
                        "periodPastDays": 1,
                        "nextRemainingDays": 29,
                        "regularPeriod": {
                          "unit": "MONTH",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 410,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 205,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 6.83,
                        "creditAmount": 198.17,
                        "proratedAmount": 396.34,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("add-on-subscription"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-01T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-30T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(29),
                        periodPastDays: Optional(1),
                        nextRemainingDays: Optional(29),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("MONTH"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(410),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(205),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(6.83),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(396.34),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    product: "new-monthly-subscription",
                    quantity: 1,
                    coupons: [
                        "coupon_code"
                    ],
                    prorate: true
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update17() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "athBG1DPTFuOcw0iwPwi4A",
                      "action": "subscription.update",
                      "result": "success",
                      "prorated": true,
                      "proration": {
                        "productPath": "japan-sub",
                        "currency": "USD",
                        "nextPeriodStartDate": "2025-11-03T00:00:00Z",
                        "nextPeriodEndDate": "2025-11-09T00:00:00Z",
                        "previousRemainingDays": 30,
                        "periodPastDays": 0,
                        "nextRemainingDays": 7,
                        "regularPeriod": {
                          "unit": "WEEK",
                          "unitCount": 1
                        },
                        "nextPricePerPeriod": {
                          "amount": 10,
                          "period": {
                            "count": 1,
                            "unit": "week"
                          }
                        },
                        "previousPricePerPeriod": {
                          "amount": 100,
                          "period": {
                            "count": 1,
                            "unit": "month"
                          }
                        },
                        "utilizedAmount": 0,
                        "creditAmount": 198.17,
                        "proratedAmount": 10,
                        "chargeAmount": 198.17,
                        "prorateAdjustment": 100,
                        "refundAmount": 90
                      }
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
        let expectedResponse = UpdateSubscriptionResponse(
            subscriptions: Optional([
                UpdateSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("athBG1DPTFuOcw0iwPwi4A"),
                    action: Optional("subscription.update"),
                    result: Optional("success"),
                    prorated: Optional(true),
                    proration: Optional(UpdateSubscriptionResponseSubscriptionsItemProration(
                        productPath: Optional("japan-sub"),
                        currency: Optional("USD"),
                        nextPeriodStartDate: Optional(try! Date("2025-11-03T00:00:00Z", strategy: .iso8601)),
                        nextPeriodEndDate: Optional(try! Date("2025-11-09T00:00:00Z", strategy: .iso8601)),
                        previousRemainingDays: Optional(30),
                        periodPastDays: Optional(0),
                        nextRemainingDays: Optional(7),
                        regularPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod(
                            unit: Optional("WEEK"),
                            unitCount: Optional(1)
                        )),
                        nextPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod(
                            amount: Optional(10),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("week")
                            ))
                        )),
                        previousPricePerPeriod: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod(
                            amount: Optional(100),
                            period: Optional(UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod(
                                count: Optional(1),
                                unit: Optional("month")
                            ))
                        )),
                        utilizedAmount: Optional(0),
                        creditAmount: Optional(198.17),
                        proratedAmount: Optional(10),
                        chargeAmount: Optional(198.17),
                        prorateAdjustment: Optional(100),
                        refundAmount: Optional(90)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.update(
            request: .init(subscriptions: [
                UpdateSubscriptionsRequestSubscriptionsItem(
                    subscription: "aBCDE12fGH3iJkL4mNOpqr",
                    product: "new-monthly-subscription",
                    quantity: 1,
                    coupons: [
                        "coupon_code"
                    ],
                    prorate: true
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func estimate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                  "currency": "USD",
                  "timezone": "UTC",
                  "periodStartDate": 1679961600000,
                  "periodStartDateDisplay": "12/31/25",
                  "periodStartDateDisplayISO8601": "2025-01-01",
                  "periodEndDate": 1682553600000,
                  "periodEndDateDisplay": "12/31/25",
                  "periodEndDateDisplayISO8601": "2025-12-31",
                  "isProratable": true,
                  "prorationStatus": "The subscription is either currently on, or has passed the re-bill and can't be prorated.",
                  "endDate": "endDate",
                  "endDateDisplay": "endDateDisplay",
                  "endDateDisplayISO8601": "endDateDisplayISO8601",
                  "remainingPeriods": -1,
                  "nextChargeDate": 1682640000000,
                  "nextChargeDateDisplay": "4/28/23",
                  "nextChargeDateDisplayISO8601": "2025-01-08",
                  "discountTotals": {
                    "productLevelDiscountTotal": 0,
                    "productLevelDiscountTotalDisplay": "$0.00",
                    "couponLevelDiscountTotal": 0,
                    "couponLevelDiscountTotalDisplay": "$0.00"
                  },
                  "currentPlan": {
                    "display": "Basic",
                    "product": "basic",
                    "billingFrequency": "1 month",
                    "price": 200,
                    "priceDisplay": "$200.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 200,
                    "subtotalDisplay": "$200.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 200,
                    "totalDisplay": "$200.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1679961600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-01-01",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 200,
                    "subscriptionSubtotalDisplay": "$200.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 200,
                    "subscriptionTotalDisplay": "$200.00",
                    "subscriptionProratedCredit": 200,
                    "subscriptionProratedCreditDisplay": "$200.00"
                  },
                  "proposedPlan": {
                    "display": "Premium",
                    "product": "premium",
                    "billingFrequency": "1 month",
                    "price": 300,
                    "priceDisplay": "$300.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 300,
                    "subtotalDisplay": "$300.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 300,
                    "totalDisplay": "$300.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1682553600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-12-31",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotal": 100,
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 300,
                    "subscriptionSubtotalDisplay": "$300.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 300,
                    "subscriptionTotalDisplay": "$300.00",
                    "subscriptionProratedCharge": 300,
                    "subscriptionProratedChargeDisplay": "$300.00"
                  },
                  "amountDue": {
                    "prorationSubtotal": 100,
                    "prorationSubtotalDisplay": "$100.00",
                    "prorationTax": 0,
                    "prorationTaxDisplay": "$0.00",
                    "totalAmountDue": 100,
                    "totalAmountDueDisplay": "$100.00",
                    "nextChargeDate": 1682640000000,
                    "nextChargeDateDisplay": "4/28/23",
                    "nextChargeDateDisplayISO8601": "2025-01-08",
                    "nextChargeAmount": 300,
                    "nextChargeAmountDisplay": "$300.00"
                  }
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
        let expectedResponse = EstimateSubscriptionSuccessResponse(
            subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            currency: Optional("USD"),
            timezone: Optional("UTC"),
            periodStartDate: Optional(1679961600000),
            periodStartDateDisplay: Optional("12/31/25"),
            periodStartDateDisplayIso8601: Optional("2025-01-01"),
            periodEndDate: Optional(1682553600000),
            periodEndDateDisplay: Optional("12/31/25"),
            periodEndDateDisplayIso8601: Optional("2025-12-31"),
            isProratable: Optional(true),
            prorationStatus: Optional("The subscription is either currently on, or has passed the re-bill and can't be prorated."),
            endDate: Optional(Nullable<String>.value("endDate")),
            endDateDisplay: Optional(Nullable<String>.value("endDateDisplay")),
            endDateDisplayIso8601: Optional(Nullable<String>.value("endDateDisplayISO8601")),
            remainingPeriods: Optional(Nullable<Int>.value(-1)),
            nextChargeDate: Optional(1682640000000),
            nextChargeDateDisplay: Optional("4/28/23"),
            nextChargeDateDisplayIso8601: Optional("2025-01-08"),
            discountTotals: Optional(EstimateSubscriptionSuccessResponseDiscountTotals(
                productLevelDiscountTotal: Optional(0),
                productLevelDiscountTotalDisplay: Optional("$0.00"),
                couponLevelDiscountTotal: Optional(0),
                couponLevelDiscountTotalDisplay: Optional("$0.00")
            )),
            currentPlan: Optional(EstimateSubscriptionSuccessResponseCurrentPlan(
                display: Optional("Basic"),
                product: Optional("basic"),
                billingFrequency: Optional("1 month"),
                price: Optional(200),
                priceDisplay: Optional("$200.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(200),
                subtotalDisplay: Optional("$200.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(200),
                totalDisplay: Optional("$200.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1679961600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-01-01"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseCurrentPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(200),
                subscriptionSubtotalDisplay: Optional("$200.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(200),
                subscriptionTotalDisplay: Optional("$200.00"),
                subscriptionProratedCredit: Optional(200),
                subscriptionProratedCreditDisplay: Optional("$200.00")
            )),
            proposedPlan: Optional(EstimateSubscriptionSuccessResponseProposedPlan(
                display: Optional("Premium"),
                product: Optional("premium"),
                billingFrequency: Optional("1 month"),
                price: Optional(300),
                priceDisplay: Optional("$300.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(300),
                subtotalDisplay: Optional("$300.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(300),
                totalDisplay: Optional("$300.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1682553600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-12-31"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotal: Optional(100),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseProposedPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(300),
                subscriptionSubtotalDisplay: Optional("$300.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(300),
                subscriptionTotalDisplay: Optional("$300.00"),
                subscriptionProratedCharge: Optional(300),
                subscriptionProratedChargeDisplay: Optional("$300.00")
            )),
            amountDue: Optional(EstimateSubscriptionSuccessResponseAmountDue(
                prorationSubtotal: Optional(100),
                prorationSubtotalDisplay: Optional("$100.00"),
                prorationTax: Optional(0),
                prorationTaxDisplay: Optional("$0.00"),
                totalAmountDue: Optional(100),
                totalAmountDueDisplay: Optional("$100.00"),
                nextChargeDate: Optional(1682640000000),
                nextChargeDateDisplay: Optional("4/28/23"),
                nextChargeDateDisplayIso8601: Optional("2025-01-08"),
                nextChargeAmount: Optional(300),
                nextChargeAmountDisplay: Optional("$300.00")
            ))
        )
        let response = try await client.subscriptions.estimate(
            request: .init(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func estimate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                  "currency": "USD",
                  "timezone": "UTC",
                  "periodStartDate": 1679961600000,
                  "periodStartDateDisplay": "12/31/25",
                  "periodStartDateDisplayISO8601": "2025-01-01",
                  "periodEndDate": 1682553600000,
                  "periodEndDateDisplay": "12/31/25",
                  "periodEndDateDisplayISO8601": "2025-12-31",
                  "isProratable": true,
                  "prorationStatus": "The subscription is either currently on, or has passed the re-bill and can't be prorated.",
                  "endDate": "endDate",
                  "endDateDisplay": "endDateDisplay",
                  "endDateDisplayISO8601": "endDateDisplayISO8601",
                  "remainingPeriods": -1,
                  "nextChargeDate": 1682640000000,
                  "nextChargeDateDisplay": "4/28/23",
                  "nextChargeDateDisplayISO8601": "2025-01-08",
                  "discountTotals": {
                    "productLevelDiscountTotal": 0,
                    "productLevelDiscountTotalDisplay": "$0.00",
                    "couponLevelDiscountTotal": 0,
                    "couponLevelDiscountTotalDisplay": "$0.00"
                  },
                  "currentPlan": {
                    "display": "Basic",
                    "product": "basic",
                    "billingFrequency": "1 month",
                    "price": 200,
                    "priceDisplay": "$200.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 200,
                    "subtotalDisplay": "$200.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 200,
                    "totalDisplay": "$200.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1679961600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-01-01",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 200,
                    "subscriptionSubtotalDisplay": "$200.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 200,
                    "subscriptionTotalDisplay": "$200.00",
                    "subscriptionProratedCredit": 200,
                    "subscriptionProratedCreditDisplay": "$200.00"
                  },
                  "proposedPlan": {
                    "display": "Premium",
                    "product": "premium",
                    "billingFrequency": "1 month",
                    "price": 300,
                    "priceDisplay": "$300.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 300,
                    "subtotalDisplay": "$300.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 300,
                    "totalDisplay": "$300.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1682553600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-12-31",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotal": 100,
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 300,
                    "subscriptionSubtotalDisplay": "$300.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 300,
                    "subscriptionTotalDisplay": "$300.00",
                    "subscriptionProratedCharge": 300,
                    "subscriptionProratedChargeDisplay": "$300.00"
                  },
                  "amountDue": {
                    "prorationSubtotal": 100,
                    "prorationSubtotalDisplay": "$100.00",
                    "prorationTax": 0,
                    "prorationTaxDisplay": "$0.00",
                    "totalAmountDue": 100,
                    "totalAmountDueDisplay": "$100.00",
                    "nextChargeDate": 1682640000000,
                    "nextChargeDateDisplay": "4/28/23",
                    "nextChargeDateDisplayISO8601": "2025-01-08",
                    "nextChargeAmount": 300,
                    "nextChargeAmountDisplay": "$300.00"
                  }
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
        let expectedResponse = EstimateSubscriptionSuccessResponse(
            subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            currency: Optional("USD"),
            timezone: Optional("UTC"),
            periodStartDate: Optional(1679961600000),
            periodStartDateDisplay: Optional("12/31/25"),
            periodStartDateDisplayIso8601: Optional("2025-01-01"),
            periodEndDate: Optional(1682553600000),
            periodEndDateDisplay: Optional("12/31/25"),
            periodEndDateDisplayIso8601: Optional("2025-12-31"),
            isProratable: Optional(true),
            prorationStatus: Optional("The subscription is either currently on, or has passed the re-bill and can't be prorated."),
            endDate: Optional(Nullable<String>.value("endDate")),
            endDateDisplay: Optional(Nullable<String>.value("endDateDisplay")),
            endDateDisplayIso8601: Optional(Nullable<String>.value("endDateDisplayISO8601")),
            remainingPeriods: Optional(Nullable<Int>.value(-1)),
            nextChargeDate: Optional(1682640000000),
            nextChargeDateDisplay: Optional("4/28/23"),
            nextChargeDateDisplayIso8601: Optional("2025-01-08"),
            discountTotals: Optional(EstimateSubscriptionSuccessResponseDiscountTotals(
                productLevelDiscountTotal: Optional(0),
                productLevelDiscountTotalDisplay: Optional("$0.00"),
                couponLevelDiscountTotal: Optional(0),
                couponLevelDiscountTotalDisplay: Optional("$0.00")
            )),
            currentPlan: Optional(EstimateSubscriptionSuccessResponseCurrentPlan(
                display: Optional("Basic"),
                product: Optional("basic"),
                billingFrequency: Optional("1 month"),
                price: Optional(200),
                priceDisplay: Optional("$200.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(200),
                subtotalDisplay: Optional("$200.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(200),
                totalDisplay: Optional("$200.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1679961600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-01-01"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseCurrentPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(200),
                subscriptionSubtotalDisplay: Optional("$200.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(200),
                subscriptionTotalDisplay: Optional("$200.00"),
                subscriptionProratedCredit: Optional(200),
                subscriptionProratedCreditDisplay: Optional("$200.00")
            )),
            proposedPlan: Optional(EstimateSubscriptionSuccessResponseProposedPlan(
                display: Optional("Premium"),
                product: Optional("premium"),
                billingFrequency: Optional("1 month"),
                price: Optional(300),
                priceDisplay: Optional("$300.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(300),
                subtotalDisplay: Optional("$300.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(300),
                totalDisplay: Optional("$300.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1682553600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-12-31"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotal: Optional(100),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseProposedPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(300),
                subscriptionSubtotalDisplay: Optional("$300.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(300),
                subscriptionTotalDisplay: Optional("$300.00"),
                subscriptionProratedCharge: Optional(300),
                subscriptionProratedChargeDisplay: Optional("$300.00")
            )),
            amountDue: Optional(EstimateSubscriptionSuccessResponseAmountDue(
                prorationSubtotal: Optional(100),
                prorationSubtotalDisplay: Optional("$100.00"),
                prorationTax: Optional(0),
                prorationTaxDisplay: Optional("$0.00"),
                totalAmountDue: Optional(100),
                totalAmountDueDisplay: Optional("$100.00"),
                nextChargeDate: Optional(1682640000000),
                nextChargeDateDisplay: Optional("4/28/23"),
                nextChargeDateDisplayIso8601: Optional("2025-01-08"),
                nextChargeAmount: Optional(300),
                nextChargeAmountDisplay: Optional("$300.00")
            ))
        )
        let response = try await client.subscriptions.estimate(
            request: .init(
                subscription: "aBCDE12fGH3iJkL4mNOpqr",
                product: "premium"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func estimate3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                  "currency": "USD",
                  "timezone": "UTC",
                  "periodStartDate": 1679961600000,
                  "periodStartDateDisplay": "12/31/25",
                  "periodStartDateDisplayISO8601": "2025-01-01",
                  "periodEndDate": 1682553600000,
                  "periodEndDateDisplay": "12/31/25",
                  "periodEndDateDisplayISO8601": "2025-12-31",
                  "isProratable": true,
                  "prorationStatus": "The subscription is either currently on, or has passed the re-bill and can't be prorated.",
                  "endDate": "endDate",
                  "endDateDisplay": "endDateDisplay",
                  "endDateDisplayISO8601": "endDateDisplayISO8601",
                  "remainingPeriods": -1,
                  "nextChargeDate": 1682640000000,
                  "nextChargeDateDisplay": "4/28/23",
                  "nextChargeDateDisplayISO8601": "2025-01-08",
                  "discountTotals": {
                    "productLevelDiscountTotal": 0,
                    "productLevelDiscountTotalDisplay": "$0.00",
                    "couponLevelDiscountTotal": 0,
                    "couponLevelDiscountTotalDisplay": "$0.00"
                  },
                  "currentPlan": {
                    "display": "Basic",
                    "product": "basic",
                    "billingFrequency": "1 month",
                    "price": 200,
                    "priceDisplay": "$200.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 200,
                    "subtotalDisplay": "$200.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 200,
                    "totalDisplay": "$200.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1679961600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-01-01",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 200,
                    "subscriptionSubtotalDisplay": "$200.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 200,
                    "subscriptionTotalDisplay": "$200.00",
                    "subscriptionProratedCredit": 200,
                    "subscriptionProratedCreditDisplay": "$200.00"
                  },
                  "proposedPlan": {
                    "display": "Premium",
                    "product": "premium",
                    "billingFrequency": "1 month",
                    "price": 300,
                    "priceDisplay": "$300.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 300,
                    "subtotalDisplay": "$300.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 300,
                    "totalDisplay": "$300.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1682553600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-12-31",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotal": 100,
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 300,
                    "subscriptionSubtotalDisplay": "$300.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 300,
                    "subscriptionTotalDisplay": "$300.00",
                    "subscriptionProratedCharge": 300,
                    "subscriptionProratedChargeDisplay": "$300.00"
                  },
                  "amountDue": {
                    "prorationSubtotal": 100,
                    "prorationSubtotalDisplay": "$100.00",
                    "prorationTax": 0,
                    "prorationTaxDisplay": "$0.00",
                    "totalAmountDue": 100,
                    "totalAmountDueDisplay": "$100.00",
                    "nextChargeDate": 1682640000000,
                    "nextChargeDateDisplay": "4/28/23",
                    "nextChargeDateDisplayISO8601": "2025-01-08",
                    "nextChargeAmount": 300,
                    "nextChargeAmountDisplay": "$300.00"
                  }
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
        let expectedResponse = EstimateSubscriptionSuccessResponse(
            subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            currency: Optional("USD"),
            timezone: Optional("UTC"),
            periodStartDate: Optional(1679961600000),
            periodStartDateDisplay: Optional("12/31/25"),
            periodStartDateDisplayIso8601: Optional("2025-01-01"),
            periodEndDate: Optional(1682553600000),
            periodEndDateDisplay: Optional("12/31/25"),
            periodEndDateDisplayIso8601: Optional("2025-12-31"),
            isProratable: Optional(true),
            prorationStatus: Optional("The subscription is either currently on, or has passed the re-bill and can't be prorated."),
            endDate: Optional(Nullable<String>.value("endDate")),
            endDateDisplay: Optional(Nullable<String>.value("endDateDisplay")),
            endDateDisplayIso8601: Optional(Nullable<String>.value("endDateDisplayISO8601")),
            remainingPeriods: Optional(Nullable<Int>.value(-1)),
            nextChargeDate: Optional(1682640000000),
            nextChargeDateDisplay: Optional("4/28/23"),
            nextChargeDateDisplayIso8601: Optional("2025-01-08"),
            discountTotals: Optional(EstimateSubscriptionSuccessResponseDiscountTotals(
                productLevelDiscountTotal: Optional(0),
                productLevelDiscountTotalDisplay: Optional("$0.00"),
                couponLevelDiscountTotal: Optional(0),
                couponLevelDiscountTotalDisplay: Optional("$0.00")
            )),
            currentPlan: Optional(EstimateSubscriptionSuccessResponseCurrentPlan(
                display: Optional("Basic"),
                product: Optional("basic"),
                billingFrequency: Optional("1 month"),
                price: Optional(200),
                priceDisplay: Optional("$200.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(200),
                subtotalDisplay: Optional("$200.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(200),
                totalDisplay: Optional("$200.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1679961600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-01-01"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseCurrentPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(200),
                subscriptionSubtotalDisplay: Optional("$200.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(200),
                subscriptionTotalDisplay: Optional("$200.00"),
                subscriptionProratedCredit: Optional(200),
                subscriptionProratedCreditDisplay: Optional("$200.00")
            )),
            proposedPlan: Optional(EstimateSubscriptionSuccessResponseProposedPlan(
                display: Optional("Premium"),
                product: Optional("premium"),
                billingFrequency: Optional("1 month"),
                price: Optional(300),
                priceDisplay: Optional("$300.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(300),
                subtotalDisplay: Optional("$300.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(300),
                totalDisplay: Optional("$300.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1682553600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-12-31"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotal: Optional(100),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseProposedPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(300),
                subscriptionSubtotalDisplay: Optional("$300.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(300),
                subscriptionTotalDisplay: Optional("$300.00"),
                subscriptionProratedCharge: Optional(300),
                subscriptionProratedChargeDisplay: Optional("$300.00")
            )),
            amountDue: Optional(EstimateSubscriptionSuccessResponseAmountDue(
                prorationSubtotal: Optional(100),
                prorationSubtotalDisplay: Optional("$100.00"),
                prorationTax: Optional(0),
                prorationTaxDisplay: Optional("$0.00"),
                totalAmountDue: Optional(100),
                totalAmountDueDisplay: Optional("$100.00"),
                nextChargeDate: Optional(1682640000000),
                nextChargeDateDisplay: Optional("4/28/23"),
                nextChargeDateDisplayIso8601: Optional("2025-01-08"),
                nextChargeAmount: Optional(300),
                nextChargeAmountDisplay: Optional("$300.00")
            ))
        )
        let response = try await client.subscriptions.estimate(
            request: .init(
                subscription: "aBCDE12fGH3iJkL4mNOpqr",
                product: "basic"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func estimate4() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                  "currency": "USD",
                  "timezone": "UTC",
                  "periodStartDate": 1679961600000,
                  "periodStartDateDisplay": "12/31/25",
                  "periodStartDateDisplayISO8601": "2025-01-01",
                  "periodEndDate": 1682553600000,
                  "periodEndDateDisplay": "12/31/25",
                  "periodEndDateDisplayISO8601": "2025-12-31",
                  "isProratable": true,
                  "prorationStatus": "The subscription is either currently on, or has passed the re-bill and can't be prorated.",
                  "endDate": "endDate",
                  "endDateDisplay": "endDateDisplay",
                  "endDateDisplayISO8601": "endDateDisplayISO8601",
                  "remainingPeriods": -1,
                  "nextChargeDate": 1682640000000,
                  "nextChargeDateDisplay": "4/28/23",
                  "nextChargeDateDisplayISO8601": "2025-01-08",
                  "discountTotals": {
                    "productLevelDiscountTotal": 0,
                    "productLevelDiscountTotalDisplay": "$0.00",
                    "couponLevelDiscountTotal": 0,
                    "couponLevelDiscountTotalDisplay": "$0.00"
                  },
                  "currentPlan": {
                    "display": "Basic",
                    "product": "basic",
                    "billingFrequency": "1 month",
                    "price": 200,
                    "priceDisplay": "$200.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 200,
                    "subtotalDisplay": "$200.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 200,
                    "totalDisplay": "$200.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1679961600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-01-01",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 200,
                    "subscriptionSubtotalDisplay": "$200.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 200,
                    "subscriptionTotalDisplay": "$200.00",
                    "subscriptionProratedCredit": 200,
                    "subscriptionProratedCreditDisplay": "$200.00"
                  },
                  "proposedPlan": {
                    "display": "Premium",
                    "product": "premium",
                    "billingFrequency": "1 month",
                    "price": 300,
                    "priceDisplay": "$300.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 300,
                    "subtotalDisplay": "$300.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 300,
                    "totalDisplay": "$300.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1682553600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-12-31",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotal": 100,
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 300,
                    "subscriptionSubtotalDisplay": "$300.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 300,
                    "subscriptionTotalDisplay": "$300.00",
                    "subscriptionProratedCharge": 300,
                    "subscriptionProratedChargeDisplay": "$300.00"
                  },
                  "amountDue": {
                    "prorationSubtotal": 100,
                    "prorationSubtotalDisplay": "$100.00",
                    "prorationTax": 0,
                    "prorationTaxDisplay": "$0.00",
                    "totalAmountDue": 100,
                    "totalAmountDueDisplay": "$100.00",
                    "nextChargeDate": 1682640000000,
                    "nextChargeDateDisplay": "4/28/23",
                    "nextChargeDateDisplayISO8601": "2025-01-08",
                    "nextChargeAmount": 300,
                    "nextChargeAmountDisplay": "$300.00"
                  }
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
        let expectedResponse = EstimateSubscriptionSuccessResponse(
            subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            currency: Optional("USD"),
            timezone: Optional("UTC"),
            periodStartDate: Optional(1679961600000),
            periodStartDateDisplay: Optional("12/31/25"),
            periodStartDateDisplayIso8601: Optional("2025-01-01"),
            periodEndDate: Optional(1682553600000),
            periodEndDateDisplay: Optional("12/31/25"),
            periodEndDateDisplayIso8601: Optional("2025-12-31"),
            isProratable: Optional(true),
            prorationStatus: Optional("The subscription is either currently on, or has passed the re-bill and can't be prorated."),
            endDate: Optional(Nullable<String>.value("endDate")),
            endDateDisplay: Optional(Nullable<String>.value("endDateDisplay")),
            endDateDisplayIso8601: Optional(Nullable<String>.value("endDateDisplayISO8601")),
            remainingPeriods: Optional(Nullable<Int>.value(-1)),
            nextChargeDate: Optional(1682640000000),
            nextChargeDateDisplay: Optional("4/28/23"),
            nextChargeDateDisplayIso8601: Optional("2025-01-08"),
            discountTotals: Optional(EstimateSubscriptionSuccessResponseDiscountTotals(
                productLevelDiscountTotal: Optional(0),
                productLevelDiscountTotalDisplay: Optional("$0.00"),
                couponLevelDiscountTotal: Optional(0),
                couponLevelDiscountTotalDisplay: Optional("$0.00")
            )),
            currentPlan: Optional(EstimateSubscriptionSuccessResponseCurrentPlan(
                display: Optional("Basic"),
                product: Optional("basic"),
                billingFrequency: Optional("1 month"),
                price: Optional(200),
                priceDisplay: Optional("$200.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(200),
                subtotalDisplay: Optional("$200.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(200),
                totalDisplay: Optional("$200.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1679961600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-01-01"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseCurrentPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(200),
                subscriptionSubtotalDisplay: Optional("$200.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(200),
                subscriptionTotalDisplay: Optional("$200.00"),
                subscriptionProratedCredit: Optional(200),
                subscriptionProratedCreditDisplay: Optional("$200.00")
            )),
            proposedPlan: Optional(EstimateSubscriptionSuccessResponseProposedPlan(
                display: Optional("Premium"),
                product: Optional("premium"),
                billingFrequency: Optional("1 month"),
                price: Optional(300),
                priceDisplay: Optional("$300.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(300),
                subtotalDisplay: Optional("$300.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(300),
                totalDisplay: Optional("$300.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1682553600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-12-31"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotal: Optional(100),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseProposedPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(300),
                subscriptionSubtotalDisplay: Optional("$300.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(300),
                subscriptionTotalDisplay: Optional("$300.00"),
                subscriptionProratedCharge: Optional(300),
                subscriptionProratedChargeDisplay: Optional("$300.00")
            )),
            amountDue: Optional(EstimateSubscriptionSuccessResponseAmountDue(
                prorationSubtotal: Optional(100),
                prorationSubtotalDisplay: Optional("$100.00"),
                prorationTax: Optional(0),
                prorationTaxDisplay: Optional("$0.00"),
                totalAmountDue: Optional(100),
                totalAmountDueDisplay: Optional("$100.00"),
                nextChargeDate: Optional(1682640000000),
                nextChargeDateDisplay: Optional("4/28/23"),
                nextChargeDateDisplayIso8601: Optional("2025-01-08"),
                nextChargeAmount: Optional(300),
                nextChargeAmountDisplay: Optional("$300.00")
            ))
        )
        let response = try await client.subscriptions.estimate(
            request: .init(
                subscription: "aBCDE12fGH3iJkL4mNOpqr",
                addons: [
                    EstimateSubscriptionsRequestAddonsItem(
                        product: "all-access+radio+podcasts+articles",
                        quantity: 4
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func estimate5() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                  "currency": "USD",
                  "timezone": "UTC",
                  "periodStartDate": 1679961600000,
                  "periodStartDateDisplay": "12/31/25",
                  "periodStartDateDisplayISO8601": "2025-01-01",
                  "periodEndDate": 1682553600000,
                  "periodEndDateDisplay": "12/31/25",
                  "periodEndDateDisplayISO8601": "2025-12-31",
                  "isProratable": true,
                  "prorationStatus": "The subscription is either currently on, or has passed the re-bill and can't be prorated.",
                  "endDate": "endDate",
                  "endDateDisplay": "endDateDisplay",
                  "endDateDisplayISO8601": "endDateDisplayISO8601",
                  "remainingPeriods": -1,
                  "nextChargeDate": 1682640000000,
                  "nextChargeDateDisplay": "4/28/23",
                  "nextChargeDateDisplayISO8601": "2025-01-08",
                  "discountTotals": {
                    "productLevelDiscountTotal": 0,
                    "productLevelDiscountTotalDisplay": "$0.00",
                    "couponLevelDiscountTotal": 0,
                    "couponLevelDiscountTotalDisplay": "$0.00"
                  },
                  "currentPlan": {
                    "display": "Basic",
                    "product": "basic",
                    "billingFrequency": "1 month",
                    "price": 200,
                    "priceDisplay": "$200.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 200,
                    "subtotalDisplay": "$200.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 200,
                    "totalDisplay": "$200.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1679961600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-01-01",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 200,
                    "subscriptionSubtotalDisplay": "$200.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 200,
                    "subscriptionTotalDisplay": "$200.00",
                    "subscriptionProratedCredit": 200,
                    "subscriptionProratedCreditDisplay": "$200.00"
                  },
                  "proposedPlan": {
                    "display": "Premium",
                    "product": "premium",
                    "billingFrequency": "1 month",
                    "price": 300,
                    "priceDisplay": "$300.00",
                    "discount": 0,
                    "discountDisplay": "$0.00",
                    "discounts": [
                      {
                        "discountValue": 20
                      }
                    ],
                    "quantity": 1,
                    "subtotal": 300,
                    "subtotalDisplay": "$300.00",
                    "tax": 0,
                    "taxDisplay": "$0.00",
                    "total": 300,
                    "totalDisplay": "$300.00",
                    "taxPercent": 7.75,
                    "taxPercentDisplay": "7.75%",
                    "periodStartDate": 1679961600000,
                    "periodStartDateDisplay": "12/31/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1682553600000,
                    "periodEndDateDisplay": "12/31/25",
                    "periodEndDateDisplayISO8601": "2025-12-31",
                    "proratedItemCharge": 300,
                    "proratedItemChargeDisplay": "$300.00",
                    "proratedItemCredit": 200,
                    "proratedItemCreditDisplay": "$200.00",
                    "proratedItemSubtotal": 100,
                    "proratedItemSubtotalDisplay": "$100.00",
                    "proratedItemTax": 0,
                    "proratedItemTaxDisplay": "$0.00",
                    "proratedItemTotal": 100,
                    "proratedItemTotalDisplay": "$100.00",
                    "addons": [
                      {
                        "product": "add-on-product-path",
                        "quantity": 20,
                        "pricing": {
                          "price": {
                            "USD": 5
                          }
                        }
                      }
                    ],
                    "subscriptionSubtotal": 300,
                    "subscriptionSubtotalDisplay": "$300.00",
                    "subscriptionTax": 0,
                    "subscriptionTaxDisplay": "$0.00",
                    "subscriptionTotal": 300,
                    "subscriptionTotalDisplay": "$300.00",
                    "subscriptionProratedCharge": 300,
                    "subscriptionProratedChargeDisplay": "$300.00"
                  },
                  "amountDue": {
                    "prorationSubtotal": 100,
                    "prorationSubtotalDisplay": "$100.00",
                    "prorationTax": 0,
                    "prorationTaxDisplay": "$0.00",
                    "totalAmountDue": 100,
                    "totalAmountDueDisplay": "$100.00",
                    "nextChargeDate": 1682640000000,
                    "nextChargeDateDisplay": "4/28/23",
                    "nextChargeDateDisplayISO8601": "2025-01-08",
                    "nextChargeAmount": 300,
                    "nextChargeAmountDisplay": "$300.00"
                  }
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
        let expectedResponse = EstimateSubscriptionSuccessResponse(
            subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            currency: Optional("USD"),
            timezone: Optional("UTC"),
            periodStartDate: Optional(1679961600000),
            periodStartDateDisplay: Optional("12/31/25"),
            periodStartDateDisplayIso8601: Optional("2025-01-01"),
            periodEndDate: Optional(1682553600000),
            periodEndDateDisplay: Optional("12/31/25"),
            periodEndDateDisplayIso8601: Optional("2025-12-31"),
            isProratable: Optional(true),
            prorationStatus: Optional("The subscription is either currently on, or has passed the re-bill and can't be prorated."),
            endDate: Optional(Nullable<String>.value("endDate")),
            endDateDisplay: Optional(Nullable<String>.value("endDateDisplay")),
            endDateDisplayIso8601: Optional(Nullable<String>.value("endDateDisplayISO8601")),
            remainingPeriods: Optional(Nullable<Int>.value(-1)),
            nextChargeDate: Optional(1682640000000),
            nextChargeDateDisplay: Optional("4/28/23"),
            nextChargeDateDisplayIso8601: Optional("2025-01-08"),
            discountTotals: Optional(EstimateSubscriptionSuccessResponseDiscountTotals(
                productLevelDiscountTotal: Optional(0),
                productLevelDiscountTotalDisplay: Optional("$0.00"),
                couponLevelDiscountTotal: Optional(0),
                couponLevelDiscountTotalDisplay: Optional("$0.00")
            )),
            currentPlan: Optional(EstimateSubscriptionSuccessResponseCurrentPlan(
                display: Optional("Basic"),
                product: Optional("basic"),
                billingFrequency: Optional("1 month"),
                price: Optional(200),
                priceDisplay: Optional("$200.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(200),
                subtotalDisplay: Optional("$200.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(200),
                totalDisplay: Optional("$200.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1679961600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-01-01"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseCurrentPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(200),
                subscriptionSubtotalDisplay: Optional("$200.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(200),
                subscriptionTotalDisplay: Optional("$200.00"),
                subscriptionProratedCredit: Optional(200),
                subscriptionProratedCreditDisplay: Optional("$200.00")
            )),
            proposedPlan: Optional(EstimateSubscriptionSuccessResponseProposedPlan(
                display: Optional("Premium"),
                product: Optional("premium"),
                billingFrequency: Optional("1 month"),
                price: Optional(300),
                priceDisplay: Optional("$300.00"),
                discount: Optional(0),
                discountDisplay: Optional("$0.00"),
                discounts: Optional([
                    DiscountAddOn(
                        discountValue: Optional(20)
                    )
                ]),
                quantity: Optional(1),
                subtotal: Optional(300),
                subtotalDisplay: Optional("$300.00"),
                tax: Optional(0),
                taxDisplay: Optional("$0.00"),
                total: Optional(300),
                totalDisplay: Optional("$300.00"),
                taxPercent: Optional(7.75),
                taxPercentDisplay: Optional("7.75%"),
                periodStartDate: Optional(1679961600000),
                periodStartDateDisplay: Optional("12/31/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1682553600000),
                periodEndDateDisplay: Optional("12/31/25"),
                periodEndDateDisplayIso8601: Optional("2025-12-31"),
                proratedItemCharge: Optional(300),
                proratedItemChargeDisplay: Optional("$300.00"),
                proratedItemCredit: Optional(200),
                proratedItemCreditDisplay: Optional("$200.00"),
                proratedItemSubtotal: Optional(100),
                proratedItemSubtotalDisplay: Optional("$100.00"),
                proratedItemTax: Optional(0),
                proratedItemTaxDisplay: Optional("$0.00"),
                proratedItemTotal: Optional(100),
                proratedItemTotalDisplay: Optional("$100.00"),
                addons: Optional([
                    EstimateSubscriptionSuccessResponseProposedPlanAddonsItem(
                        product: Optional("add-on-product-path"),
                        quantity: Optional(20),
                        pricing: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricing(
                            price: Optional(EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricingPrice(
                                usd: Optional(5)
                            ))
                        ))
                    )
                ]),
                subscriptionSubtotal: Optional(300),
                subscriptionSubtotalDisplay: Optional("$300.00"),
                subscriptionTax: Optional(0),
                subscriptionTaxDisplay: Optional("$0.00"),
                subscriptionTotal: Optional(300),
                subscriptionTotalDisplay: Optional("$300.00"),
                subscriptionProratedCharge: Optional(300),
                subscriptionProratedChargeDisplay: Optional("$300.00")
            )),
            amountDue: Optional(EstimateSubscriptionSuccessResponseAmountDue(
                prorationSubtotal: Optional(100),
                prorationSubtotalDisplay: Optional("$100.00"),
                prorationTax: Optional(0),
                prorationTaxDisplay: Optional("$0.00"),
                totalAmountDue: Optional(100),
                totalAmountDueDisplay: Optional("$100.00"),
                nextChargeDate: Optional(1682640000000),
                nextChargeDateDisplay: Optional("4/28/23"),
                nextChargeDateDisplayIso8601: Optional("2025-01-08"),
                nextChargeAmount: Optional(300),
                nextChargeAmountDisplay: Optional("$300.00")
            ))
        )
        let response = try await client.subscriptions.estimate(
            request: .init(
                subscription: "aBCDE12fGH3iJkL4mNOpqr",
                quantity: 3,
                pricing: EstimateSubscriptionsRequestPricing(
                    price: EstimateSubscriptionsRequestPricingPrice(
                        usd: 700,
                        eur: 630
                    )
                ),
                addons: [
                    EstimateSubscriptionsRequestAddonsItem(
                        product: "widget-enterprise-gold-addon",
                        quantity: 5,
                        pricing: EstimateSubscriptionsRequestAddonsItemPricing(
                            price: EstimateSubscriptionsRequestAddonsItemPricingPrice(
                                usd: 275
                            )
                        )
                    ),
                    EstimateSubscriptionsRequestAddonsItem(
                        product: "widget-enterprise-platinum-addon",
                        quantity: 5,
                        pricing: EstimateSubscriptionsRequestAddonsItemPricing(
                            discount: DiscountSubscription(
                                type: .percent,
                                percentage: 10
                            )
                        )
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func transfer1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "status": "200",
                  "siteId": "aBCDE12fGH",
                  "sourceAccountId": "abCdE1FGH2Hij3KLMnOpqR",
                  "targetAccountId": "rST2uv1wXy279zABCd_E2f",
                  "transferredSubscriptions": [
                    "1abc2DE_FGhIjKLm3NoPQR"
                  ],
                  "failedSubscriptions": [
                    {
                      "subscriptionId": "12cDfgHIjKLmNOPqRs_tUV",
                      "errorMessage": "Subscription not found",
                      "errorCode": "SUBSCRIPTION_NOT_FOUND"
                    }
                  ],
                  "remainingSubscriptions": [
                    "a12cD2-eFGhIjKLXn4OPqR"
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
        let expectedResponse = TransferSubscriptionSuccessResponse(
            status: Optional("200"),
            siteId: Optional("aBCDE12fGH"),
            sourceAccountId: Optional("abCdE1FGH2Hij3KLMnOpqR"),
            targetAccountId: Optional("rST2uv1wXy279zABCd_E2f"),
            transferredSubscriptions: Optional([
                "1abc2DE_FGhIjKLm3NoPQR"
            ]),
            failedSubscriptions: Optional([
                TransferSubscriptionSuccessResponseFailedSubscriptionsItem(
                    subscriptionId: Optional("12cDfgHIjKLmNOPqRs_tUV"),
                    errorMessage: Optional("Subscription not found"),
                    errorCode: Optional("SUBSCRIPTION_NOT_FOUND")
                )
            ]),
            remainingSubscriptions: Optional([
                "a12cD2-eFGhIjKLXn4OPqR"
            ])
        )
        let response = try await client.subscriptions.transfer(
            request: .init(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func transfer2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "status": "200",
                  "siteId": "aBCDE12fGH",
                  "sourceAccountId": "abCdE1FGH2Hij3KLMnOpqR",
                  "targetAccountId": "rST2uv1wXy279zABCd_E2f",
                  "transferredSubscriptions": [
                    "1abc2DE_FGhIjKLm3NoPQR"
                  ],
                  "failedSubscriptions": [
                    {
                      "subscriptionId": "12cDfgHIjKLmNOPqRs_tUV",
                      "errorMessage": "Subscription not found",
                      "errorCode": "SUBSCRIPTION_NOT_FOUND"
                    }
                  ],
                  "remainingSubscriptions": [
                    "a12cD2-eFGhIjKLXn4OPqR"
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
        let expectedResponse = TransferSubscriptionSuccessResponse(
            status: Optional("200"),
            siteId: Optional("aBCDE12fGH"),
            sourceAccountId: Optional("abCdE1FGH2Hij3KLMnOpqR"),
            targetAccountId: Optional("rST2uv1wXy279zABCd_E2f"),
            transferredSubscriptions: Optional([
                "1abc2DE_FGhIjKLm3NoPQR"
            ]),
            failedSubscriptions: Optional([
                TransferSubscriptionSuccessResponseFailedSubscriptionsItem(
                    subscriptionId: Optional("12cDfgHIjKLmNOPqRs_tUV"),
                    errorMessage: Optional("Subscription not found"),
                    errorCode: Optional("SUBSCRIPTION_NOT_FOUND")
                )
            ]),
            remainingSubscriptions: Optional([
                "a12cD2-eFGhIjKLXn4OPqR"
            ])
        )
        let response = try await client.subscriptions.transfer(
            request: .init(
                initiatedBy: "first.last@domain.com",
                sourceAccountId: "aAB0cdefGHiJkL0m8n8OpQ",
                targetAccount: TransferSubscriptionsRequestTargetAccount(
                    email: "first.last@domain.com",
                    account: TransferSubscriptionsRequestTargetAccountAccount(
                        address: TransferSubscriptionsRequestTargetAccountAccountAddress(

                        )
                    )
                ),
                subscriptions: [
                    "1abc2DE_FGhIjKLm3NoPQR",
                    "12cDfgHIjKLmNOPqRs_tUV"
                ]
            ),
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
                  "id": "1abc2DE_FGhIjKLm3NoPQR",
                  "subscription": "1abc2DE_FGhIjKLm3NoPQR",
                  "active": true,
                  "state": "trial",
                  "isSubscriptionEligibleForPauseByBuyer": false,
                  "isPauseScheduled": true,
                  "changed": 1573257599032,
                  "changedValue": 1573257599032,
                  "changedInSeconds": 1573257599,
                  "changedDisplay": "11/8/19",
                  "live": false,
                  "declineReason": "Invalid Card number",
                  "paymentMethod": "CREDIT_CARD",
                  "expiry": "12/25",
                  "cardEnding": "1234",
                  "cardType": "VISA",
                  "currency": "USD",
                  "account": "N8FjcSWcQNeYCc-suM1O8g",
                  "product": "example-monthly-subscription",
                  "sku": "skusub1",
                  "display": "Example Monthly Subscription",
                  "quantity": 1,
                  "adhoc": false,
                  "autoRenew": true,
                  "price": 14.95,
                  "priceDisplay": "$14.95",
                  "priceInPayoutCurrency": 14.95,
                  "priceInPayoutCurrencyDisplay": "$14.95",
                  "discount": 3.74,
                  "discountDisplay": "$3.74",
                  "discountInPayoutCurrency": 3.74,
                  "discountInPayoutCurrencyDisplay": "$3.74",
                  "subtotal": 16.21,
                  "subtotalDisplay": "$16.21",
                  "subtotalInPayoutCurrency": 16.21,
                  "subtotalInPayoutCurrencyDisplay": "$16.21",
                  "attributes": {
                    "Furious": "Falcon",
                    "CustomAttribute2": "CustomValue2"
                  },
                  "addons": [
                    {
                      "product": "example-product-3",
                      "sku": "skuex3",
                      "display": "Example Product 3",
                      "quantity": 1,
                      "price": 5,
                      "priceDisplay": "$5.00"
                    }
                  ],
                  "nextChargeDate": 1764547200000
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
        let expectedResponse = GetASubscriptionResponse(
            id: Optional("1abc2DE_FGhIjKLm3NoPQR"),
            subscription: Optional("1abc2DE_FGhIjKLm3NoPQR"),
            active: Optional(true),
            state: Optional("trial"),
            isSubscriptionEligibleForPauseByBuyer: Optional(false),
            isPauseScheduled: Optional(true),
            changed: Optional(1573257599032),
            changedValue: Optional(1573257599032),
            changedInSeconds: Optional(1573257599),
            changedDisplay: Optional("11/8/19"),
            live: Optional(false),
            declineReason: Optional("Invalid Card number"),
            paymentMethod: Optional("CREDIT_CARD"),
            expiry: Optional("12/25"),
            cardEnding: Optional("1234"),
            cardType: Optional("VISA"),
            currency: Optional("USD"),
            account: Optional("N8FjcSWcQNeYCc-suM1O8g"),
            product: Optional("example-monthly-subscription"),
            sku: Optional("skusub1"),
            display: Optional("Example Monthly Subscription"),
            quantity: Optional(1),
            adhoc: Optional(false),
            autoRenew: Optional(true),
            price: Optional(14.95),
            priceDisplay: Optional("$14.95"),
            priceInPayoutCurrency: Optional(14.95),
            priceInPayoutCurrencyDisplay: Optional("$14.95"),
            discount: Optional(3.74),
            discountDisplay: Optional("$3.74"),
            discountInPayoutCurrency: Optional(3.74),
            discountInPayoutCurrencyDisplay: Optional("$3.74"),
            subtotal: Optional(16.21),
            subtotalDisplay: Optional("$16.21"),
            subtotalInPayoutCurrency: Optional(16.21),
            subtotalInPayoutCurrencyDisplay: Optional("$16.21"),
            attributes: Optional([
                "Furious": "Falcon", 
                "CustomAttribute2": "CustomValue2"
            ]),
            addons: Optional([
                GetASubscriptionResponseAddonsItem(
                    product: Optional("example-product-3"),
                    sku: Optional("skuex3"),
                    display: Optional("Example Product 3"),
                    quantity: Optional(1),
                    price: Optional(5),
                    priceDisplay: Optional("$5.00")
                )
            ]),
            nextChargeDate: Optional(Nullable<Int64>.value(1764547200000))
        )
        let response = try await client.subscriptions.retrieve(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            accountId: "abCdE1FGH2Hij3KLMnOpqR",
            begin: CalendarDate("2025-01-01")!,
            end: CalendarDate("2025-12-31")!,
            products: "product-12345",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancel1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "1abc2DE_FGhIjKLm3NoPQR",
                      "action": "subscription.cancel",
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
        let expectedResponse = CancelSubscriptionResponse(
            subscriptions: Optional([
                CancelSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("1abc2DE_FGhIjKLm3NoPQR"),
                    action: Optional("subscription.cancel"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.subscriptions.cancel(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listEntries1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "id": "QT3ktTTKT1-QIAZ8QAjxFQ",
                    "beginEntryDate": "2025-01-15",
                    "beginPeriodDate": "2025-01-01",
                    "endPeriodDate": "2025-11-11",
                    "order": {
                      "order": "3KpFRioVTwepRifGJ-iqSg",
                      "id": "3KpFRioVTwepRifGJ-iqSg",
                      "reference": "NKO250115-3434-73110B",
                      "buyerReference": "buyerReference",
                      "ipAddress": "47.198.84.243",
                      "completed": true,
                      "changed": 1734563331876,
                      "changedValue": 1734563331876,
                      "changedInSeconds": 1734563331,
                      "changedDisplay": "12/18/24",
                      "changedDisplayISO8601": "2025-12-31",
                      "changedDisplayEmailEnhancements": "Dec 31, 2025",
                      "changedDisplayEmailEnhancementsWithTime": "Dec 31, 2025 11:08:51 PM",
                      "language": "en",
                      "live": false,
                      "currency": "USD",
                      "payoutCurrency": "USD",
                      "quote": "quote",
                      "invoiceUrl": "https://example.test.onfastspring.com/popup-new-ui/account/order/ORDER123456/invoice/INVOICE123ABC456XYZ789",
                      "siteId": "aBCDE12fGH",
                      "account": "abCdE1FGH2Hij3KLMnOpqR",
                      "total": 799.99,
                      "totalDisplay": "$799.99",
                      "totalInPayoutCurrency": 799.99,
                      "totalInPayoutCurrencyDisplay": "$799.99",
                      "tax": 0,
                      "taxDisplay": "$0.00",
                      "taxInPayoutCurrency": 0,
                      "taxInPayoutCurrencyDisplay": "$0.00",
                      "subtotal": 799.99,
                      "subtotalDisplay": "$799.99",
                      "subtotalInPayoutCurrency": 799.99,
                      "subtotalInPayoutCurrencyDisplay": "$799.99",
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
                        "cardEnding": "4242"
                      },
                      "customer": {
                        "first": "John",
                        "last": "Doe",
                        "email": "dummy.email@example.com",
                        "phone": "1234567890",
                        "subscribed": false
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
                            "first": "John",
                            "last": "Doe",
                            "email": "recipient.email@example.com",
                            "phone": "1234567",
                            "subscribed": false,
                            "account": "dummy-account-id",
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
                        "notes"
                      ],
                      "items": [
                        {
                          "product": "premium-tablet",
                          "quantity": 1,
                          "display": "Premium Tablet",
                          "sku": "sku-67890",
                          "shortDisplay": "Tablet",
                          "subtotal": 799.99,
                          "subtotalDisplay": "$799.99",
                          "subtotalInPayoutCurrency": 799.99,
                          "subtotalInPayoutCurrencyDisplay": "$799.99",
                          "attributes": {
                            "color": "Black",
                            "storage": "128GB"
                          },
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discountInPayoutCurrency": 0,
                          "discountInPayoutCurrencyDisplay": "$0.00",
                          "isSubscription": true,
                          "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                          "fulfillments": {
                            "instructions": "<p>Expected delivery within 5 business days.</p>"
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
                      "returns": [
                        {
                          "return": "AbC1D2eFGH34ijklmnopQrs",
                          "amount": 799.99,
                          "amountDisplay": "$799.99",
                          "amountInPayoutCurrency": 799.99,
                          "amountInPayoutCurrencyDisplay": "$799.99"
                        }
                      ]
                    }
                  }
                ]
                """#.utf8
            )
        )
        let client = DFSClient(
            baseURL: "https://api.fern.com",
            username: "<username>",
            password: "<password>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            SubscriptionEntriesResponseItem(
                id: Optional("QT3ktTTKT1-QIAZ8QAjxFQ"),
                beginEntryDate: Optional(CalendarDate("2025-01-15")!),
                beginPeriodDate: Optional(CalendarDate("2025-01-01")!),
                endPeriodDate: Optional(CalendarDate("2025-11-11")!),
                order: Optional(SubscriptionEntriesResponseItemOrder(
                    order: Optional("3KpFRioVTwepRifGJ-iqSg"),
                    id: Optional("3KpFRioVTwepRifGJ-iqSg"),
                    reference: Optional("NKO250115-3434-73110B"),
                    buyerReference: Optional(Nullable<String>.value("buyerReference")),
                    ipAddress: Optional("47.198.84.243"),
                    completed: Optional(true),
                    changed: Optional(1734563331876),
                    changedValue: Optional(1734563331876),
                    changedInSeconds: Optional(1734563331),
                    changedDisplay: Optional("12/18/24"),
                    changedDisplayIso8601: Optional(CalendarDate("2025-12-31")!),
                    changedDisplayEmailEnhancements: Optional("Dec 31, 2025"),
                    changedDisplayEmailEnhancementsWithTime: Optional("Dec 31, 2025 11:08:51 PM"),
                    language: Optional("en"),
                    live: Optional(false),
                    currency: Optional("USD"),
                    payoutCurrency: Optional("USD"),
                    quote: Optional(Nullable<String>.value("quote")),
                    invoiceUrl: Optional("https://example.test.onfastspring.com/popup-new-ui/account/order/ORDER123456/invoice/INVOICE123ABC456XYZ789"),
                    siteId: Optional("aBCDE12fGH"),
                    account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
                    total: Optional(799.99),
                    totalDisplay: Optional("$799.99"),
                    totalInPayoutCurrency: Optional(799.99),
                    totalInPayoutCurrencyDisplay: Optional("$799.99"),
                    tax: Optional(0),
                    taxDisplay: Optional("$0.00"),
                    taxInPayoutCurrency: Optional(0),
                    taxInPayoutCurrencyDisplay: Optional("$0.00"),
                    subtotal: Optional(799.99),
                    subtotalDisplay: Optional("$799.99"),
                    subtotalInPayoutCurrency: Optional(799.99),
                    subtotalInPayoutCurrencyDisplay: Optional("$799.99"),
                    discount: Optional(0),
                    discountDisplay: Optional("$0.00"),
                    discountInPayoutCurrency: Optional(0),
                    discountInPayoutCurrencyDisplay: Optional("$0.00"),
                    discountWithTax: Optional(0),
                    discountWithTaxDisplay: Optional("$0.00"),
                    discountWithTaxInPayoutCurrency: Optional(0),
                    discountWithTaxInPayoutCurrencyDisplay: Optional("$0.00"),
                    billDescriptor: Optional("FS* fsprg.com"),
                    payment: Optional(SubscriptionEntriesResponseItemOrderPayment(
                        type: Optional("test"),
                        cardEnding: Optional("4242")
                    )),
                    customer: Optional(SubscriptionEntriesResponseItemOrderCustomer(
                        first: Optional("John"),
                        last: Optional("Doe"),
                        email: Optional("dummy.email@example.com"),
                        phone: Optional("1234567890"),
                        subscribed: Optional(false)
                    )),
                    address: Optional(SubscriptionEntriesResponseItemOrderAddress(
                        city: Optional("Santa Barbara"),
                        regionCode: Optional("CA"),
                        regionDisplay: Optional("California"),
                        region: Optional("California"),
                        postalCode: Optional("93101"),
                        country: Optional("US"),
                        display: Optional("Santa Barbara, California, 93101, US")
                    )),
                    recipients: Optional([
                        SubscriptionEntriesResponseItemOrderRecipientsItem(
                            recipient: Optional(SubscriptionEntriesResponseRecipient(
                                first: Optional("John"),
                                last: Optional("Doe"),
                                email: Optional("recipient.email@example.com"),
                                phone: Optional("1234567"),
                                subscribed: Optional(false),
                                account: Optional("dummy-account-id"),
                                address: Optional(SubscriptionEntriesResponseRecipientAddress(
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
                        "notes"
                    ]),
                    items: Optional([
                        SubscriptionEntriesResponseItemOrderItemsItem(
                            product: Optional("premium-tablet"),
                            quantity: Optional(1),
                            display: Optional("Premium Tablet"),
                            sku: Optional("sku-67890"),
                            shortDisplay: Optional("Tablet"),
                            subtotal: Optional(799.99),
                            subtotalDisplay: Optional("$799.99"),
                            subtotalInPayoutCurrency: Optional(799.99),
                            subtotalInPayoutCurrencyDisplay: Optional("$799.99"),
                            attributes: Optional(SubscriptionEntriesResponseItemOrderItemsItemAttributes(
                                color: Optional("Black"),
                                storage: Optional("128GB")
                            )),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discountInPayoutCurrency: Optional(0),
                            discountInPayoutCurrencyDisplay: Optional("$0.00"),
                            isSubscription: Optional(true),
                            subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                            fulfillments: Optional(SubscriptionEntriesResponseItemOrderItemsItemFulfillments(
                                instructions: Optional("<p>Expected delivery within 5 business days.</p>")
                            )),
                            withholdings: Optional(SubscriptionEntriesResponseItemOrderItemsItemWithholdings(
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
                    returns: Optional([
                        SubscriptionEntriesResponseItemOrderReturnsItem(
                            return: Optional("AbC1D2eFGH34ijklmnopQrs"),
                            amount: Optional(799.99),
                            amountDisplay: Optional("$799.99"),
                            amountInPayoutCurrency: Optional(799.99),
                            amountInPayoutCurrencyDisplay: Optional("$799.99")
                        )
                    ])
                ))
            )
        ]
        let response = try await client.subscriptions.listEntries(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func rebill1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "subscriptions": [
                    {
                      "subscription": "subscription-id",
                      "action": "subscription.charge",
                      "result": "success",
                      "error": {
                        "subscription": "DECLINED",
                        "reasonCodeMessage": "Insufficient funds",
                        "retry": true
                      }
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
        let expectedResponse = ChargeSubscriptionResponse(
            subscriptions: Optional([
                ChargeSubscriptionResponseSubscriptionsItem(
                    subscription: Optional("subscription-id"),
                    action: Optional("subscription.charge"),
                    result: Optional(ChargeSubscriptionResponseSubscriptionsItemResult.success),
                    error: Optional(ChargeSubscriptionResponseSubscriptionsItemError(
                        subscription: Optional("DECLINED"),
                        reasonCodeMessage: Optional("Insufficient funds"),
                        retry: Optional(true)
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.rebill(
            request: .init(subscriptions: [
                ChargeSubscriptionRequestSubscriptionsItem(
                    subscription: "subscription-id"
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func pause1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "aBCDE12fGH3iJkL4mNOpqr",
                  "quote": "quote",
                  "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                  "active": true,
                  "state": "active",
                  "isSubscriptionEligibleForPauseByBuyer": false,
                  "isPauseScheduled": true,
                  "changed": 1737753214722,
                  "changedValue": 1737753214722,
                  "changedInSeconds": 1737753214,
                  "changedDisplay": "1/24/25",
                  "changedDisplayISO8601": "2025-01-24",
                  "changedDisplayEmailEnhancements": "Jan 01, 2025",
                  "changedDisplayEmailEnhancementsWithTime": "Jan 01, 2025 09:13:34 PM",
                  "live": false,
                  "currency": "USD",
                  "account": "abCdE1FGH2Hij3KLMnOpqR",
                  "product": "furious-falcon-annual-subscription",
                  "sku": "sku",
                  "display": "Furious Falcon Annual Subscription",
                  "quantity": 1,
                  "adhoc": false,
                  "autoRenew": true,
                  "price": 10,
                  "priceDisplay": "$10.00",
                  "priceInPayoutCurrency": 10,
                  "priceInPayoutCurrencyDisplay": "$10.00",
                  "discount": 0,
                  "discountDisplay": "$0.00",
                  "discountInPayoutCurrency": 0,
                  "discountInPayoutCurrencyDisplay": "$0.00",
                  "subtotal": 10,
                  "subtotalDisplay": "$10.00",
                  "subtotalInPayoutCurrency": 10,
                  "subtotalInPayoutCurrencyDisplay": "$10.00",
                  "next": 1825977600000,
                  "nextValue": 1825977600000,
                  "nextInSeconds": 1825977600,
                  "nextDisplay": "11/12/27",
                  "nextDisplayISO8601": "2027-11-12",
                  "end": "end",
                  "endValue": "endValue",
                  "endInSeconds": 1000000,
                  "endDisplay": "endDisplay",
                  "endDisplayISO8601": "2023-01-15",
                  "canceledDate": "canceledDate",
                  "canceledDateValue": "canceledDateValue",
                  "canceledDateInSeconds": 1000000,
                  "canceledDateDisplay": "canceledDateDisplay",
                  "canceledDateDisplayISO8601": "2023-01-15",
                  "deactivationDate": "deactivationDate",
                  "deactivationDateValue": "deactivationDateValue",
                  "deactivationDateInSeconds": 1000000,
                  "deactivationDateDisplay": "deactivationDateDisplay",
                  "deactivationDateDisplayISO8601": "2023-01-15",
                  "sequence": 1,
                  "periods": "periods",
                  "remainingPeriods": "remainingPeriods",
                  "begin": 1731383443568,
                  "beginValue": 1731383443568,
                  "beginInSeconds": 1731383443,
                  "beginDisplay": "11/12/24",
                  "beginDisplayISO8601": "2025-01-01",
                  "beginDisplayEmailEnhancements": "Jan 01, 2025",
                  "beginDisplayEmailEnhancementsWithTime": "Jan 01, 2025 03:50:43 AM",
                  "nextDisplayEmailEnhancements": "Jan 01, 2027",
                  "nextDisplayEmailEnhancementsWithTime": "Jan 01, 2027 12:00:00 AM",
                  "intervalUnit": "year",
                  "intervalUnitAbbreviation": "yr",
                  "intervalLength": 1,
                  "intervalLengthGtOne": false,
                  "nextChargeCurrency": "USD",
                  "nextChargeDate": 1825977600000,
                  "nextChargeDateValue": 1825977600000,
                  "nextChargeDateInSeconds": 1825977600,
                  "nextChargeDateDisplay": "11/12/27",
                  "nextChargeDateDisplayISO8601": "2027-11-12",
                  "nextChargePreTax": 10,
                  "nextChargePreTaxDisplay": "$10.00",
                  "nextChargePreTaxInPayoutCurrency": 10,
                  "nextChargePreTaxInPayoutCurrencyDisplay": "$10.00",
                  "nextChargeTotal": 10,
                  "nextChargeTotalDisplay": "$10.00",
                  "nextChargeTotalInPayoutCurrency": 10,
                  "nextChargeTotalInPayoutCurrencyDisplay": "$10.00",
                  "nextNotificationType": "PAYMENT_REMINDER",
                  "nextNotificationDate": 1825372800000,
                  "nextNotificationDateValue": 1825372800000,
                  "nextNotificationDateInSeconds": 1825372800,
                  "nextNotificationDateDisplay": "11/5/27",
                  "nextNotificationDateDisplayISO8601": "2027-11-05",
                  "paymentReminder": {
                    "intervalUnit": "week",
                    "intervalLength": 1
                  },
                  "paymentOverdue": {
                    "intervalUnit": "week",
                    "intervalLength": 1,
                    "total": 4,
                    "sent": 0
                  },
                  "cancellationSetting": {
                    "cancellation": "AFTER_LAST_NOTIFICATION",
                    "intervalUnit": "week",
                    "intervalLength": 1
                  },
                  "pauseDate": 1762905600000,
                  "pauseDateValue": 1762905600000,
                  "pauseDateInSeconds": 1762905600,
                  "pauseDateDisplay": "11/12/25",
                  "pauseDateDisplayISO8601": "2025-11-12",
                  "resumeDate": 1825977600000,
                  "resumeDateValue": 1825977600000,
                  "resumeDateInSeconds": 1825977600,
                  "resumeDateDisplay": "11/12/27",
                  "resumeDateDisplayISO8601": "2027-11-12",
                  "fulfillments": {
                    "key": "value"
                  },
                  "instructions": [
                    {
                      "product": "furious-falcon-annual-subscription",
                      "type": "regular",
                      "isNotTrial": true,
                      "periodStartDate": 1731369600000,
                      "periodStartDateValue": 1731369600000,
                      "periodStartDateInSeconds": 1731369600,
                      "periodStartDateDisplay": "11/12/24",
                      "periodStartDateDisplayISO8601": "2025-01-01",
                      "periodEndDate": 1000000,
                      "periodEndDateValue": 1000000,
                      "periodEndDateInSeconds": 1000000,
                      "periodEndDateDisplay": "periodEndDateDisplay",
                      "periodEndDateDisplayISO8601": "2023-01-15",
                      "intervalUnit": "year",
                      "intervalLength": 1,
                      "discountPercent": 0,
                      "discountPercentValue": 0,
                      "discountPercentDisplay": "0%",
                      "discountTotal": 0,
                      "discountTotalDisplay": "$0.00",
                      "discountTotalInPayoutCurrency": 0,
                      "discountTotalInPayoutCurrencyDisplay": "$0.00",
                      "unitDiscount": 0,
                      "unitDiscountDisplay": "$0.00",
                      "unitDiscountInPayoutCurrency": 0,
                      "unitDiscountInPayoutCurrencyDisplay": "$0.00",
                      "price": 10,
                      "priceDisplay": "$10.00",
                      "priceInPayoutCurrency": 10,
                      "priceInPayoutCurrencyDisplay": "$10.00",
                      "priceTotal": 10,
                      "priceTotalDisplay": "$10.00",
                      "priceTotalInPayoutCurrency": 10,
                      "priceTotalInPayoutCurrencyDisplay": "$10.00",
                      "unitPrice": 10,
                      "unitPriceDisplay": "$10.00",
                      "unitPriceInPayoutCurrency": 10,
                      "unitPriceInPayoutCurrencyDisplay": "$10.00",
                      "total": 10,
                      "totalDisplay": "$10.00",
                      "totalInPayoutCurrency": 10,
                      "totalInPayoutCurrencyDisplay": "$10.00",
                      "totalWithTaxes": 10,
                      "totalWithTaxesDisplay": "$10.00",
                      "totalWithTaxesInPayoutCurrency": 10,
                      "totalWithTaxesInPayoutCurrencyDisplay": "$10.00"
                    }
                  ],
                  "initialOrderId": "9_fopjeBRBuCgCz0Nm2VXw",
                  "initialOrderReference": "NKO241112-7593-98143",
                  "action": "subscriptions.pause.get",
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
        let expectedResponse = PauseSubscriptionResponse(
            id: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            quote: Optional(Nullable<String>.value("quote")),
            subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            active: Optional(true),
            state: Optional("active"),
            isSubscriptionEligibleForPauseByBuyer: Optional(false),
            isPauseScheduled: Optional(true),
            changed: Optional(1737753214722),
            changedValue: Optional(1737753214722),
            changedInSeconds: Optional(1737753214),
            changedDisplay: Optional("1/24/25"),
            changedDisplayIso8601: Optional(CalendarDate("2025-01-24")!),
            changedDisplayEmailEnhancements: Optional("Jan 01, 2025"),
            changedDisplayEmailEnhancementsWithTime: Optional("Jan 01, 2025 09:13:34 PM"),
            live: Optional(false),
            currency: Optional("USD"),
            account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
            product: Optional("furious-falcon-annual-subscription"),
            sku: Optional(Nullable<String>.value("sku")),
            display: Optional("Furious Falcon Annual Subscription"),
            quantity: Optional(1),
            adhoc: Optional(false),
            autoRenew: Optional(true),
            price: Optional(10),
            priceDisplay: Optional("$10.00"),
            priceInPayoutCurrency: Optional(10),
            priceInPayoutCurrencyDisplay: Optional("$10.00"),
            discount: Optional(0),
            discountDisplay: Optional("$0.00"),
            discountInPayoutCurrency: Optional(0),
            discountInPayoutCurrencyDisplay: Optional("$0.00"),
            subtotal: Optional(10),
            subtotalDisplay: Optional("$10.00"),
            subtotalInPayoutCurrency: Optional(10),
            subtotalInPayoutCurrencyDisplay: Optional("$10.00"),
            next: Optional(1825977600000),
            nextValue: Optional(1825977600000),
            nextInSeconds: Optional(1825977600),
            nextDisplay: Optional("11/12/27"),
            nextDisplayIso8601: Optional(CalendarDate("2027-11-12")!),
            end: Optional(Nullable<String>.value("end")),
            endValue: Optional(Nullable<String>.value("endValue")),
            endInSeconds: Optional(Nullable<Int64>.value(1000000)),
            endDisplay: Optional(Nullable<String>.value("endDisplay")),
            endDisplayIso8601: Optional(Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)),
            canceledDate: Optional(Nullable<String>.value("canceledDate")),
            canceledDateValue: Optional(Nullable<String>.value("canceledDateValue")),
            canceledDateInSeconds: Optional(Nullable<Int64>.value(1000000)),
            canceledDateDisplay: Optional(Nullable<String>.value("canceledDateDisplay")),
            canceledDateDisplayIso8601: Optional(Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)),
            deactivationDate: Optional(Nullable<String>.value("deactivationDate")),
            deactivationDateValue: Optional(Nullable<String>.value("deactivationDateValue")),
            deactivationDateInSeconds: Optional(Nullable<Int64>.value(1000000)),
            deactivationDateDisplay: Optional(Nullable<String>.value("deactivationDateDisplay")),
            deactivationDateDisplayIso8601: Optional(Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)),
            sequence: Optional(1),
            periods: Optional(Nullable<String>.value("periods")),
            remainingPeriods: Optional(Nullable<String>.value("remainingPeriods")),
            begin: Optional(1731383443568),
            beginValue: Optional(1731383443568),
            beginInSeconds: Optional(1731383443),
            beginDisplay: Optional("11/12/24"),
            beginDisplayIso8601: Optional(CalendarDate("2025-01-01")!),
            beginDisplayEmailEnhancements: Optional("Jan 01, 2025"),
            beginDisplayEmailEnhancementsWithTime: Optional("Jan 01, 2025 03:50:43 AM"),
            nextDisplayEmailEnhancements: Optional("Jan 01, 2027"),
            nextDisplayEmailEnhancementsWithTime: Optional("Jan 01, 2027 12:00:00 AM"),
            intervalUnit: Optional("year"),
            intervalUnitAbbreviation: Optional("yr"),
            intervalLength: Optional(1),
            intervalLengthGtOne: Optional(false),
            nextChargeCurrency: Optional("USD"),
            nextChargeDate: Optional(1825977600000),
            nextChargeDateValue: Optional(1825977600000),
            nextChargeDateInSeconds: Optional(1825977600),
            nextChargeDateDisplay: Optional("11/12/27"),
            nextChargeDateDisplayIso8601: Optional(CalendarDate("2027-11-12")!),
            nextChargePreTax: Optional(10),
            nextChargePreTaxDisplay: Optional("$10.00"),
            nextChargePreTaxInPayoutCurrency: Optional(10),
            nextChargePreTaxInPayoutCurrencyDisplay: Optional("$10.00"),
            nextChargeTotal: Optional(10),
            nextChargeTotalDisplay: Optional("$10.00"),
            nextChargeTotalInPayoutCurrency: Optional(10),
            nextChargeTotalInPayoutCurrencyDisplay: Optional("$10.00"),
            nextNotificationType: Optional("PAYMENT_REMINDER"),
            nextNotificationDate: Optional(1825372800000),
            nextNotificationDateValue: Optional(1825372800000),
            nextNotificationDateInSeconds: Optional(1825372800),
            nextNotificationDateDisplay: Optional("11/5/27"),
            nextNotificationDateDisplayIso8601: Optional(CalendarDate("2027-11-05")!),
            paymentReminder: Optional(PauseSubscriptionResponsePaymentReminder(
                intervalUnit: Optional("week"),
                intervalLength: Optional(1)
            )),
            paymentOverdue: Optional(PauseSubscriptionResponsePaymentOverdue(
                intervalUnit: Optional("week"),
                intervalLength: Optional(1),
                total: Optional(4),
                sent: Optional(0)
            )),
            cancellationSetting: Optional(PauseSubscriptionResponseCancellationSetting(
                cancellation: Optional("AFTER_LAST_NOTIFICATION"),
                intervalUnit: Optional("week"),
                intervalLength: Optional(1)
            )),
            pauseDate: Optional(1762905600000),
            pauseDateValue: Optional(1762905600000),
            pauseDateInSeconds: Optional(1762905600),
            pauseDateDisplay: Optional("11/12/25"),
            pauseDateDisplayIso8601: Optional(CalendarDate("2025-11-12")!),
            resumeDate: Optional(1825977600000),
            resumeDateValue: Optional(1825977600000),
            resumeDateInSeconds: Optional(1825977600),
            resumeDateDisplay: Optional("11/12/27"),
            resumeDateDisplayIso8601: Optional(CalendarDate("2027-11-12")!),
            fulfillments: Optional([
                "key": JSONValue.string("value")
            ]),
            instructions: Optional([
                PauseSubscriptionResponseInstructionsItem(
                    product: Optional("furious-falcon-annual-subscription"),
                    type: Optional("regular"),
                    isNotTrial: Optional(true),
                    periodStartDate: Optional(1731369600000),
                    periodStartDateValue: Optional(1731369600000),
                    periodStartDateInSeconds: Optional(1731369600),
                    periodStartDateDisplay: Optional("11/12/24"),
                    periodStartDateDisplayIso8601: Optional(CalendarDate("2025-01-01")!),
                    periodEndDate: Optional(1000000),
                    periodEndDateValue: Optional(1000000),
                    periodEndDateInSeconds: Optional(1000000),
                    periodEndDateDisplay: Optional("periodEndDateDisplay"),
                    periodEndDateDisplayIso8601: Optional(CalendarDate("2023-01-15")!),
                    intervalUnit: Optional("year"),
                    intervalLength: Optional(1),
                    discountPercent: Optional(0),
                    discountPercentValue: Optional(0),
                    discountPercentDisplay: Optional("0%"),
                    discountTotal: Optional(0),
                    discountTotalDisplay: Optional("$0.00"),
                    discountTotalInPayoutCurrency: Optional(0),
                    discountTotalInPayoutCurrencyDisplay: Optional("$0.00"),
                    unitDiscount: Optional(0),
                    unitDiscountDisplay: Optional("$0.00"),
                    unitDiscountInPayoutCurrency: Optional(0),
                    unitDiscountInPayoutCurrencyDisplay: Optional("$0.00"),
                    price: Optional(10),
                    priceDisplay: Optional("$10.00"),
                    priceInPayoutCurrency: Optional(10),
                    priceInPayoutCurrencyDisplay: Optional("$10.00"),
                    priceTotal: Optional(10),
                    priceTotalDisplay: Optional("$10.00"),
                    priceTotalInPayoutCurrency: Optional(10),
                    priceTotalInPayoutCurrencyDisplay: Optional("$10.00"),
                    unitPrice: Optional(10),
                    unitPriceDisplay: Optional("$10.00"),
                    unitPriceInPayoutCurrency: Optional(10),
                    unitPriceInPayoutCurrencyDisplay: Optional("$10.00"),
                    total: Optional(10),
                    totalDisplay: Optional("$10.00"),
                    totalInPayoutCurrency: Optional(10),
                    totalInPayoutCurrencyDisplay: Optional("$10.00"),
                    totalWithTaxes: Optional(10),
                    totalWithTaxesDisplay: Optional("$10.00"),
                    totalWithTaxesInPayoutCurrency: Optional(10),
                    totalWithTaxesInPayoutCurrencyDisplay: Optional("$10.00")
                )
            ]),
            initialOrderId: Optional("9_fopjeBRBuCgCz0Nm2VXw"),
            initialOrderReference: Optional("NKO241112-7593-98143"),
            action: Optional("subscriptions.pause.get"),
            result: Optional("success")
        )
        let response = try await client.subscriptions.pause(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            request: .init(pausePeriodCount: 2),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func resume1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "aBCDE12fGH3iJkL4mNOpqr",
                  "quote": "quote",
                  "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                  "active": true,
                  "state": "active",
                  "isSubscriptionEligibleForPauseByBuyer": false,
                  "isPauseScheduled": true,
                  "changed": 1737753214722,
                  "changedValue": 1737753214722,
                  "changedInSeconds": 1737753214,
                  "changedDisplay": "1/24/25",
                  "changedDisplayISO8601": "2025-01-24",
                  "changedDisplayEmailEnhancements": "Jan 01, 2025",
                  "changedDisplayEmailEnhancementsWithTime": "Jan 01, 2025 09:13:34 PM",
                  "live": false,
                  "currency": "USD",
                  "account": "abCdE1FGH2Hij3KLMnOpqR",
                  "product": "furious-falcon-annual-subscription",
                  "sku": "sku",
                  "display": "Furious Falcon Annual Subscription",
                  "quantity": 1,
                  "adhoc": false,
                  "autoRenew": true,
                  "price": 10,
                  "priceDisplay": "$10.00",
                  "priceInPayoutCurrency": 10,
                  "priceInPayoutCurrencyDisplay": "$10.00",
                  "discount": 0,
                  "discountDisplay": "$0.00",
                  "discountInPayoutCurrency": 0,
                  "discountInPayoutCurrencyDisplay": "$0.00",
                  "subtotal": 10,
                  "subtotalDisplay": "$10.00",
                  "subtotalInPayoutCurrency": 10,
                  "subtotalInPayoutCurrencyDisplay": "$10.00",
                  "next": 1825977600000,
                  "nextValue": 1825977600000,
                  "nextInSeconds": 1825977600,
                  "nextDisplay": "11/12/27",
                  "nextDisplayISO8601": "2027-11-12",
                  "end": "end",
                  "endValue": "endValue",
                  "endInSeconds": 1000000,
                  "endDisplay": "endDisplay",
                  "endDisplayISO8601": "2023-01-15",
                  "canceledDate": "canceledDate",
                  "canceledDateValue": "canceledDateValue",
                  "canceledDateInSeconds": 1000000,
                  "canceledDateDisplay": "canceledDateDisplay",
                  "canceledDateDisplayISO8601": "2023-01-15",
                  "deactivationDate": "deactivationDate",
                  "deactivationDateValue": "deactivationDateValue",
                  "deactivationDateInSeconds": 1000000,
                  "deactivationDateDisplay": "deactivationDateDisplay",
                  "deactivationDateDisplayISO8601": "2023-01-15",
                  "sequence": 1,
                  "periods": "periods",
                  "remainingPeriods": "remainingPeriods",
                  "begin": 1731383443568,
                  "beginValue": 1731383443568,
                  "beginInSeconds": 1731383443,
                  "beginDisplay": "11/12/24",
                  "beginDisplayISO8601": "2025-01-01",
                  "beginDisplayEmailEnhancements": "Jan 01, 2025",
                  "beginDisplayEmailEnhancementsWithTime": "Jan 01, 2025 03:50:43 AM",
                  "nextDisplayEmailEnhancements": "Jan 01, 2027",
                  "nextDisplayEmailEnhancementsWithTime": "Jan 01, 2027 12:00:00 AM",
                  "intervalUnit": "year",
                  "intervalUnitAbbreviation": "yr",
                  "intervalLength": 1,
                  "intervalLengthGtOne": false,
                  "nextChargeCurrency": "USD",
                  "nextChargeDate": 1825977600000,
                  "nextChargeDateValue": 1825977600000,
                  "nextChargeDateInSeconds": 1825977600,
                  "nextChargeDateDisplay": "11/12/27",
                  "nextChargeDateDisplayISO8601": "2027-11-12",
                  "nextChargePreTax": 10,
                  "nextChargePreTaxDisplay": "$10.00",
                  "nextChargePreTaxInPayoutCurrency": 10,
                  "nextChargePreTaxInPayoutCurrencyDisplay": "$10.00",
                  "nextChargeTotal": 10,
                  "nextChargeTotalDisplay": "$10.00",
                  "nextChargeTotalInPayoutCurrency": 10,
                  "nextChargeTotalInPayoutCurrencyDisplay": "$10.00",
                  "nextNotificationType": "PAYMENT_REMINDER",
                  "nextNotificationDate": 1825372800000,
                  "nextNotificationDateValue": 1825372800000,
                  "nextNotificationDateInSeconds": 1825372800,
                  "nextNotificationDateDisplay": "11/5/27",
                  "nextNotificationDateDisplayISO8601": "2027-11-05",
                  "paymentReminder": {
                    "intervalUnit": "week",
                    "intervalLength": 1
                  },
                  "paymentOverdue": {
                    "intervalUnit": "week",
                    "intervalLength": 1,
                    "total": 4,
                    "sent": 0
                  },
                  "cancellationSetting": {
                    "cancellation": "AFTER_LAST_NOTIFICATION",
                    "intervalUnit": "week",
                    "intervalLength": 1
                  },
                  "fulfillments": {
                    "key": "value"
                  },
                  "instructions": [
                    {
                      "product": "furious-falcon-annual-subscription",
                      "type": "regular",
                      "isNotTrial": true,
                      "periodStartDate": 1731369600000,
                      "periodStartDateValue": 1731369600000,
                      "periodStartDateInSeconds": 1731369600,
                      "periodStartDateDisplay": "11/12/24",
                      "periodStartDateDisplayISO8601": "2025-01-01",
                      "periodEndDate": 1000000,
                      "periodEndDateValue": 1000000,
                      "periodEndDateInSeconds": 1000000,
                      "periodEndDateDisplay": "periodEndDateDisplay",
                      "periodEndDateDisplayISO8601": "2023-01-15",
                      "intervalUnit": "year",
                      "intervalLength": 1,
                      "discountPercent": 0,
                      "discountPercentValue": 0,
                      "discountPercentDisplay": "0%",
                      "discountTotal": 0,
                      "discountTotalDisplay": "$0.00",
                      "discountTotalInPayoutCurrency": 0,
                      "discountTotalInPayoutCurrencyDisplay": "$0.00",
                      "unitDiscount": 0,
                      "unitDiscountDisplay": "$0.00",
                      "unitDiscountInPayoutCurrency": 0,
                      "unitDiscountInPayoutCurrencyDisplay": "$0.00",
                      "price": 10,
                      "priceDisplay": "$10.00",
                      "priceInPayoutCurrency": 10,
                      "priceInPayoutCurrencyDisplay": "$10.00",
                      "priceTotal": 10,
                      "priceTotalDisplay": "$10.00",
                      "priceTotalInPayoutCurrency": 10,
                      "priceTotalInPayoutCurrencyDisplay": "$10.00",
                      "unitPrice": 10,
                      "unitPriceDisplay": "$10.00",
                      "unitPriceInPayoutCurrency": 10,
                      "unitPriceInPayoutCurrencyDisplay": "$10.00",
                      "total": 10,
                      "totalDisplay": "$10.00",
                      "totalInPayoutCurrency": 10,
                      "totalInPayoutCurrencyDisplay": "$10.00",
                      "totalWithTaxes": 10,
                      "totalWithTaxesDisplay": "$10.00",
                      "totalWithTaxesInPayoutCurrency": 10,
                      "totalWithTaxesInPayoutCurrencyDisplay": "$10.00"
                    }
                  ],
                  "initialOrderId": "9_fopjeBRBuCgCz0Nm2VXw",
                  "initialOrderReference": "NKO241112-7593-98143",
                  "action": "subscriptions.resume.get",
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
        let expectedResponse = ResumeSubscriptionResponse(
            id: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            quote: Optional(Nullable<String>.value("quote")),
            subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
            active: Optional(true),
            state: Optional("active"),
            isSubscriptionEligibleForPauseByBuyer: Optional(false),
            isPauseScheduled: Optional(true),
            changed: Optional(1737753214722),
            changedValue: Optional(1737753214722),
            changedInSeconds: Optional(1737753214),
            changedDisplay: Optional("1/24/25"),
            changedDisplayIso8601: Optional(CalendarDate("2025-01-24")!),
            changedDisplayEmailEnhancements: Optional("Jan 01, 2025"),
            changedDisplayEmailEnhancementsWithTime: Optional("Jan 01, 2025 09:13:34 PM"),
            live: Optional(false),
            currency: Optional("USD"),
            account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
            product: Optional("furious-falcon-annual-subscription"),
            sku: Optional(Nullable<String>.value("sku")),
            display: Optional("Furious Falcon Annual Subscription"),
            quantity: Optional(1),
            adhoc: Optional(false),
            autoRenew: Optional(true),
            price: Optional(10),
            priceDisplay: Optional("$10.00"),
            priceInPayoutCurrency: Optional(10),
            priceInPayoutCurrencyDisplay: Optional("$10.00"),
            discount: Optional(0),
            discountDisplay: Optional("$0.00"),
            discountInPayoutCurrency: Optional(0),
            discountInPayoutCurrencyDisplay: Optional("$0.00"),
            subtotal: Optional(10),
            subtotalDisplay: Optional("$10.00"),
            subtotalInPayoutCurrency: Optional(10),
            subtotalInPayoutCurrencyDisplay: Optional("$10.00"),
            next: Optional(1825977600000),
            nextValue: Optional(1825977600000),
            nextInSeconds: Optional(1825977600),
            nextDisplay: Optional("11/12/27"),
            nextDisplayIso8601: Optional(CalendarDate("2027-11-12")!),
            end: Optional(Nullable<String>.value("end")),
            endValue: Optional(Nullable<String>.value("endValue")),
            endInSeconds: Optional(Nullable<Int64>.value(1000000)),
            endDisplay: Optional(Nullable<String>.value("endDisplay")),
            endDisplayIso8601: Optional(Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)),
            canceledDate: Optional(Nullable<String>.value("canceledDate")),
            canceledDateValue: Optional(Nullable<String>.value("canceledDateValue")),
            canceledDateInSeconds: Optional(Nullable<Int64>.value(1000000)),
            canceledDateDisplay: Optional(Nullable<String>.value("canceledDateDisplay")),
            canceledDateDisplayIso8601: Optional(Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)),
            deactivationDate: Optional(Nullable<String>.value("deactivationDate")),
            deactivationDateValue: Optional(Nullable<String>.value("deactivationDateValue")),
            deactivationDateInSeconds: Optional(Nullable<Int64>.value(1000000)),
            deactivationDateDisplay: Optional(Nullable<String>.value("deactivationDateDisplay")),
            deactivationDateDisplayIso8601: Optional(Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)),
            sequence: Optional(1),
            periods: Optional(Nullable<String>.value("periods")),
            remainingPeriods: Optional(Nullable<String>.value("remainingPeriods")),
            begin: Optional(1731383443568),
            beginValue: Optional(1731383443568),
            beginInSeconds: Optional(1731383443),
            beginDisplay: Optional("11/12/24"),
            beginDisplayIso8601: Optional(CalendarDate("2025-01-01")!),
            beginDisplayEmailEnhancements: Optional("Jan 01, 2025"),
            beginDisplayEmailEnhancementsWithTime: Optional("Jan 01, 2025 03:50:43 AM"),
            nextDisplayEmailEnhancements: Optional("Jan 01, 2027"),
            nextDisplayEmailEnhancementsWithTime: Optional("Jan 01, 2027 12:00:00 AM"),
            intervalUnit: Optional("year"),
            intervalUnitAbbreviation: Optional("yr"),
            intervalLength: Optional(1),
            intervalLengthGtOne: Optional(false),
            nextChargeCurrency: Optional("USD"),
            nextChargeDate: Optional(1825977600000),
            nextChargeDateValue: Optional(1825977600000),
            nextChargeDateInSeconds: Optional(1825977600),
            nextChargeDateDisplay: Optional("11/12/27"),
            nextChargeDateDisplayIso8601: Optional(CalendarDate("2027-11-12")!),
            nextChargePreTax: Optional(10),
            nextChargePreTaxDisplay: Optional("$10.00"),
            nextChargePreTaxInPayoutCurrency: Optional(10),
            nextChargePreTaxInPayoutCurrencyDisplay: Optional("$10.00"),
            nextChargeTotal: Optional(10),
            nextChargeTotalDisplay: Optional("$10.00"),
            nextChargeTotalInPayoutCurrency: Optional(10),
            nextChargeTotalInPayoutCurrencyDisplay: Optional("$10.00"),
            nextNotificationType: Optional("PAYMENT_REMINDER"),
            nextNotificationDate: Optional(1825372800000),
            nextNotificationDateValue: Optional(1825372800000),
            nextNotificationDateInSeconds: Optional(1825372800),
            nextNotificationDateDisplay: Optional("11/5/27"),
            nextNotificationDateDisplayIso8601: Optional(CalendarDate("2027-11-05")!),
            paymentReminder: Optional(ResumeSubscriptionResponsePaymentReminder(
                intervalUnit: Optional("week"),
                intervalLength: Optional(1)
            )),
            paymentOverdue: Optional(ResumeSubscriptionResponsePaymentOverdue(
                intervalUnit: Optional("week"),
                intervalLength: Optional(1),
                total: Optional(4),
                sent: Optional(0)
            )),
            cancellationSetting: Optional(ResumeSubscriptionResponseCancellationSetting(
                cancellation: Optional("AFTER_LAST_NOTIFICATION"),
                intervalUnit: Optional("week"),
                intervalLength: Optional(1)
            )),
            fulfillments: Optional([
                "key": JSONValue.string("value")
            ]),
            instructions: Optional([
                ResumeSubscriptionResponseInstructionsItem(
                    product: Optional("furious-falcon-annual-subscription"),
                    type: Optional("regular"),
                    isNotTrial: Optional(true),
                    periodStartDate: Optional(1731369600000),
                    periodStartDateValue: Optional(1731369600000),
                    periodStartDateInSeconds: Optional(1731369600),
                    periodStartDateDisplay: Optional("11/12/24"),
                    periodStartDateDisplayIso8601: Optional(CalendarDate("2025-01-01")!),
                    periodEndDate: Optional(1000000),
                    periodEndDateValue: Optional(1000000),
                    periodEndDateInSeconds: Optional(1000000),
                    periodEndDateDisplay: Optional("periodEndDateDisplay"),
                    periodEndDateDisplayIso8601: Optional(CalendarDate("2023-01-15")!),
                    intervalUnit: Optional("year"),
                    intervalLength: Optional(1),
                    discountPercent: Optional(0),
                    discountPercentValue: Optional(0),
                    discountPercentDisplay: Optional("0%"),
                    discountTotal: Optional(0),
                    discountTotalDisplay: Optional("$0.00"),
                    discountTotalInPayoutCurrency: Optional(0),
                    discountTotalInPayoutCurrencyDisplay: Optional("$0.00"),
                    unitDiscount: Optional(0),
                    unitDiscountDisplay: Optional("$0.00"),
                    unitDiscountInPayoutCurrency: Optional(0),
                    unitDiscountInPayoutCurrencyDisplay: Optional("$0.00"),
                    price: Optional(10),
                    priceDisplay: Optional("$10.00"),
                    priceInPayoutCurrency: Optional(10),
                    priceInPayoutCurrencyDisplay: Optional("$10.00"),
                    priceTotal: Optional(10),
                    priceTotalDisplay: Optional("$10.00"),
                    priceTotalInPayoutCurrency: Optional(10),
                    priceTotalInPayoutCurrencyDisplay: Optional("$10.00"),
                    unitPrice: Optional(10),
                    unitPriceDisplay: Optional("$10.00"),
                    unitPriceInPayoutCurrency: Optional(10),
                    unitPriceInPayoutCurrencyDisplay: Optional("$10.00"),
                    total: Optional(10),
                    totalDisplay: Optional("$10.00"),
                    totalInPayoutCurrency: Optional(10),
                    totalInPayoutCurrencyDisplay: Optional("$10.00"),
                    totalWithTaxes: Optional(10),
                    totalWithTaxesDisplay: Optional("$10.00"),
                    totalWithTaxesInPayoutCurrency: Optional(10),
                    totalWithTaxesInPayoutCurrencyDisplay: Optional("$10.00")
                )
            ]),
            initialOrderId: Optional("9_fopjeBRBuCgCz0Nm2VXw"),
            initialOrderReference: Optional("NKO241112-7593-98143"),
            action: Optional("subscriptions.resume.get"),
            result: Optional("success")
        )
        let response = try await client.subscriptions.resume(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func convert1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "1665462758431",
                  "currency": "USD",
                  "expires": 1665549158235,
                  "order": "order",
                  "account": "abCdE1FGH2Hij3KLMnOpqR",
                  "subtotal": 14.99,
                  "items": [
                    {
                      "product": "monthly-magazine",
                      "quantity": 1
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
        let expectedResponse = ConvertExpiredTrialWithoutPaymentMethodResponse(
            id: Optional("1665462758431"),
            currency: Optional("USD"),
            expires: Optional(1665549158235),
            order: Optional(Nullable<String>.value("order")),
            account: Optional("abCdE1FGH2Hij3KLMnOpqR"),
            subtotal: Optional(14.99),
            items: Optional([
                ConvertExpiredTrialWithoutPaymentMethodResponseItemsItem(
                    product: Optional("monthly-magazine"),
                    quantity: Optional(1)
                )
            ])
        )
        let response = try await client.subscriptions.convert(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listHistory1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "currency": "USD",
                  "timezone": "UTC",
                  "changes": [
                    {
                      "insertTimestamp": 1684378979000,
                      "subscriptionId": "aBCDE12fGH3iJkL4mNOpqr",
                      "siteId": "aBCDE12fGH",
                      "changeId": "AbC1D2eFGH34ijklmnopQrs",
                      "prorated": true,
                      "orderId": "AbC1D2eFGH34ijklmnopQrs",
                      "orderRef": "orderRef",
                      "itemType": "ADD_ON",
                      "itemId": "AbC1D2eFGH34ijklmnopQrs",
                      "itemProductPath": "document-viewer",
                      "itemProductDisplay": "Document Viewer",
                      "itemProductSku": "SKU-12345",
                      "changeType": "ADD_ON_REMOVE",
                      "changedFrom": "1",
                      "changedFromDisplay": "1",
                      "changedTo": "0",
                      "changedToDisplay": "0"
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
        let expectedResponse = SubscriptionHistoryResponse(
            currency: Optional("USD"),
            timezone: Optional("UTC"),
            changes: Optional([
                SubscriptionHistoryResponseChangesItem(
                    insertTimestamp: Optional(1684378979000),
                    subscriptionId: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    siteId: Optional("aBCDE12fGH"),
                    changeId: Optional("AbC1D2eFGH34ijklmnopQrs"),
                    prorated: Optional(true),
                    orderId: Optional("AbC1D2eFGH34ijklmnopQrs"),
                    orderRef: Optional(Nullable<String>.value("orderRef")),
                    itemType: Optional("ADD_ON"),
                    itemId: Optional("AbC1D2eFGH34ijklmnopQrs"),
                    itemProductPath: Optional("document-viewer"),
                    itemProductDisplay: Optional("Document Viewer"),
                    itemProductSku: Optional("SKU-12345"),
                    changeType: Optional("ADD_ON_REMOVE"),
                    changedFrom: Optional("1"),
                    changedFromDisplay: Optional("1"),
                    changedTo: Optional("0"),
                    changedToDisplay: Optional("0")
                )
            ])
        )
        let response = try await client.subscriptions.listHistory(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}