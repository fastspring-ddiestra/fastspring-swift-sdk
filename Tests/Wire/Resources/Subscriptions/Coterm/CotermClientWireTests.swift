import Foundation
import Testing
import DFS

@Suite("CotermClient Wire Tests") struct CotermClientWireTests {
    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "subscriptions.coterm.create",
                  "result": "success",
                  "accountId": "Mn7Op8Qr9St0Uv1Wx2Yz3A",
                  "coTermGroup": {
                    "coTermGroupId": "X_yZ1a2Bc3De4Fg5Hi6JkL",
                    "displayName": "Example co-term group name",
                    "groupingCriteria": [
                      {
                        "interval": [
                          {
                            "unit": "MONTH",
                            "length": 1
                          }
                        ],
                        "currency": [
                          "USD"
                        ],
                        "paymentMethods": [
                          {
                            "type": "card",
                            "ending": "*4242 (USD)"
                          }
                        ]
                      }
                    ],
                    "subscriptions": [
                      {
                        "subscription": "Ab1C-DeFgH-iJ2K3l4MmNo",
                        "status": "Co-Termed"
                      }
                    ]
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
        let expectedResponse = CoTermCreateResponse(
            action: Optional("subscriptions.coterm.create"),
            result: Optional("success"),
            accountId: Optional("Mn7Op8Qr9St0Uv1Wx2Yz3A"),
            coTermGroup: Optional(CoTermGroupObject(
                coTermGroupId: Optional("X_yZ1a2Bc3De4Fg5Hi6JkL"),
                displayName: Optional("Example co-term group name"),
                groupingCriteria: Optional([
                    GroupingCriteria(
                        interval: Optional([
                            GroupingCriteriaIntervalItem(
                                unit: Optional("MONTH"),
                                length: Optional(1)
                            )
                        ]),
                        currency: Optional([
                            "USD"
                        ]),
                        paymentMethods: Optional([
                            GroupingCriteriaPaymentMethodsItem(
                                type: Optional("card"),
                                ending: Optional("*4242 (USD)")
                            )
                        ])
                    )
                ]),
                subscriptions: Optional([
                    CoTermGroupObjectSubscriptionsItem(
                        subscription: Optional("Ab1C-DeFgH-iJ2K3l4MmNo"),
                        status: Optional("Co-Termed")
                    )
                ])
            ))
        )
        let response = try await client.subscriptions.coterm.create(
            request: .init(
                accountId: "Mn7Op8Qr9St0Uv1Wx2Yz3A",
                coTermGroup: CreateCoTermGroupRequestCoTermGroup(

                )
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
                  "action": "subscriptions.coterm.get",
                  "result": "success",
                  "coTermGroupId": "X_yZ1a2Bc3De4Fg5Hi6JkL",
                  "displayName": "Example co-term group name",
                  "account": "Mn7Op8Qr9St0Uv1Wx2Yz3A",
                  "initialOrder": "JQVCfHTZTSSyyV4c2D20Iw",
                  "nextPeriodDate": 1772496000000,
                  "nextPeriodDateDisplay": "3/3/26",
                  "nextPeriodDateDisplayISO8601": "2026-03-03",
                  "groupingCriteria": {
                    "interval": [
                      {
                        "unit": "MONTH",
                        "length": 1
                      }
                    ],
                    "currency": [
                      "USD"
                    ],
                    "paymentMethods": [
                      {
                        "type": "card",
                        "ending": "*4242 (USD)"
                      }
                    ]
                  },
                  "subscriptions": [
                    {
                      "subscription": "Qr5St6Uv7Wx8Yz9A0Bc1De",
                      "baseSubscriptionProduct": "furious-falcon-pro",
                      "baseSubscriptionProductDisplay": "Furious Falcon Pro",
                      "periodStartDate": 1770076800000,
                      "periodStartDateDisplay": "2/3/26",
                      "periodStartDateDisplayISO8601": "2026-02-03",
                      "nextPeriodDate": 1772496000000,
                      "nextPeriodDateDisplay": "3/3/26",
                      "nextPeriodDateDisplayISO8601": "2026-03-03",
                      "coTermStatus": "Executed",
                      "renewalAmount": "$100.00"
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
        let expectedResponse = CoTermDetailResponse(
            action: Optional("subscriptions.coterm.get"),
            result: Optional("success"),
            coTermGroupId: Optional("X_yZ1a2Bc3De4Fg5Hi6JkL"),
            displayName: Optional("Example co-term group name"),
            account: Optional("Mn7Op8Qr9St0Uv1Wx2Yz3A"),
            initialOrder: Optional("JQVCfHTZTSSyyV4c2D20Iw"),
            nextPeriodDate: Optional(1772496000000),
            nextPeriodDateDisplay: Optional("3/3/26"),
            nextPeriodDateDisplayIso8601: Optional("2026-03-03"),
            groupingCriteria: Optional(GroupingCriteria(
                interval: Optional([
                    GroupingCriteriaIntervalItem(
                        unit: Optional("MONTH"),
                        length: Optional(1)
                    )
                ]),
                currency: Optional([
                    "USD"
                ]),
                paymentMethods: Optional([
                    GroupingCriteriaPaymentMethodsItem(
                        type: Optional("card"),
                        ending: Optional("*4242 (USD)")
                    )
                ])
            )),
            subscriptions: Optional([
                SubscriptionDetail(
                    subscription: Optional("Qr5St6Uv7Wx8Yz9A0Bc1De"),
                    baseSubscriptionProduct: Optional("furious-falcon-pro"),
                    baseSubscriptionProductDisplay: Optional("Furious Falcon Pro"),
                    periodStartDate: Optional(1770076800000),
                    periodStartDateDisplay: Optional("2/3/26"),
                    periodStartDateDisplayIso8601: Optional("2026-02-03"),
                    nextPeriodDate: Optional(1772496000000),
                    nextPeriodDateDisplay: Optional("3/3/26"),
                    nextPeriodDateDisplayIso8601: Optional("2026-03-03"),
                    coTermStatus: Optional("Executed"),
                    renewalAmount: Optional("$100.00")
                )
            ])
        )
        let response = try await client.subscriptions.coterm.retrieve(
            cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL",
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
                  "action": "subscriptions.coterm.update",
                  "result": "success",
                  "coTermChangesResult": [
                    {
                      "subscription": "Fg2Hi3Jk4Lm5No6Pq7Rs8T",
                      "status": "EXECUTED",
                      "currentPlan": {
                        "display": "Furious Falcon Analytics",
                        "product": "furious-falcon-analytics",
                        "billingFrequency": "1 month",
                        "price": 100,
                        "priceDisplay": "$100.00",
                        "discount": 0,
                        "discountDisplay": "$0.00",
                        "quantity": 1,
                        "subtotal": 100,
                        "subtotalDisplay": "$100.00",
                        "tax": 8,
                        "taxDisplay": "$8.00",
                        "total": 108,
                        "totalDisplay": "$108.00",
                        "taxPercent": 8,
                        "taxPercentDisplay": "8%",
                        "periodStartDate": 1769990400000,
                        "periodStartDateDisplay": "2/2/26",
                        "periodStartDateDisplayISO8601": "2026-02-02",
                        "periodEndDate": 1769990400000,
                        "periodEndDateDisplay": "2/2/26",
                        "periodEndDateDisplayISO8601": "2026-02-02",
                        "prorationUtilizedDays": 0,
                        "prorationRemainingDays": 28,
                        "prorationTotalDays": 28,
                        "proratedItemCharge": 103.57,
                        "proratedItemChargeDisplay": "$103.57",
                        "proratedItemCredit": 100,
                        "proratedItemCreditDisplay": "$100.00",
                        "proratedItemSubtotal": 3.57,
                        "proratedItemSubtotalDisplay": "$3.57",
                        "proratedItemTax": 0.28,
                        "proratedItemTaxDisplay": "$0.28",
                        "proratedItemTotal": 3.85,
                        "proratedItemTotalDisplay": "$3.85",
                        "addons": [
                          {
                            "display": "Addon Name",
                            "product": "addon-product-path",
                            "priceDisplay": "$5.00",
                            "proratedItemChargeDisplay": "$2.50"
                          }
                        ],
                        "subscriptionSubtotal": 100,
                        "subscriptionSubtotalDisplay": "$100.00",
                        "subscriptionTax": 8,
                        "subscriptionTaxDisplay": "$8.00",
                        "subscriptionTotal": 108,
                        "subscriptionTotalDisplay": "$108.00",
                        "subscriptionProratedCredit": 100,
                        "subscriptionProratedCreditDisplay": "$100.00",
                        "subscriptionProratedCharge": 103.57,
                        "subscriptionProratedChargeDisplay": "$103.57"
                      },
                      "proposedPlan": {
                        "display": "Furious Falcon Analytics",
                        "product": "furious-falcon-analytics",
                        "billingFrequency": "1 month",
                        "price": 100,
                        "priceDisplay": "$100.00",
                        "discount": 0,
                        "discountDisplay": "$0.00",
                        "quantity": 1,
                        "subtotal": 100,
                        "subtotalDisplay": "$100.00",
                        "tax": 8,
                        "taxDisplay": "$8.00",
                        "total": 108,
                        "totalDisplay": "$108.00",
                        "taxPercent": 8,
                        "taxPercentDisplay": "8%",
                        "periodStartDate": 1769990400000,
                        "periodStartDateDisplay": "2/2/26",
                        "periodStartDateDisplayISO8601": "2026-02-02",
                        "periodEndDate": 1769990400000,
                        "periodEndDateDisplay": "2/2/26",
                        "periodEndDateDisplayISO8601": "2026-02-02",
                        "prorationUtilizedDays": 0,
                        "prorationRemainingDays": 28,
                        "prorationTotalDays": 28,
                        "proratedItemCharge": 103.57,
                        "proratedItemChargeDisplay": "$103.57",
                        "proratedItemCredit": 100,
                        "proratedItemCreditDisplay": "$100.00",
                        "proratedItemSubtotal": 3.57,
                        "proratedItemSubtotalDisplay": "$3.57",
                        "proratedItemTax": 0.28,
                        "proratedItemTaxDisplay": "$0.28",
                        "proratedItemTotal": 3.85,
                        "proratedItemTotalDisplay": "$3.85",
                        "addons": [
                          {
                            "display": "Addon Name",
                            "product": "addon-product-path",
                            "priceDisplay": "$5.00",
                            "proratedItemChargeDisplay": "$2.50"
                          }
                        ],
                        "subscriptionSubtotal": 100,
                        "subscriptionSubtotalDisplay": "$100.00",
                        "subscriptionTax": 8,
                        "subscriptionTaxDisplay": "$8.00",
                        "subscriptionTotal": 108,
                        "subscriptionTotalDisplay": "$108.00",
                        "subscriptionProratedCredit": 100,
                        "subscriptionProratedCreditDisplay": "$100.00",
                        "subscriptionProratedCharge": 103.57,
                        "subscriptionProratedChargeDisplay": "$103.57"
                      },
                      "amountDue": {
                        "prorationSubtotal": 3.57,
                        "prorationSubtotalDisplay": "$3.57",
                        "prorationTax": 0.28,
                        "prorationTaxDisplay": "$0.28",
                        "totalAmountDue": 3.85,
                        "totalAmountDueDisplay": "$3.85",
                        "nextChargeDate": 1772496000000,
                        "nextChargeDateDisplay": "3/3/26",
                        "nextChargeDateDisplayISO8601": "2026-03-03",
                        "nextChargeAmount": 108,
                        "nextChargeAmountDisplay": "$108.00"
                      },
                      "discountTotals": {
                        "productLevelDiscountTotal": 0,
                        "productLevelDiscountTotalDisplay": "$0.00",
                        "couponLevelDiscountTotal": 0,
                        "couponLevelDiscountTotalDisplay": "$0.00"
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
        let expectedResponse = CoTermUpdateResponse(
            action: Optional("subscriptions.coterm.update"),
            result: Optional("success"),
            coTermChangesResult: Optional([
                SubscriptionChangeResult(
                    subscription: Optional("Fg2Hi3Jk4Lm5No6Pq7Rs8T"),
                    status: Optional("EXECUTED"),
                    currentPlan: Optional(PlanSnapshot(
                        display: Optional("Furious Falcon Analytics"),
                        product: Optional("furious-falcon-analytics"),
                        billingFrequency: Optional("1 month"),
                        price: Optional(100),
                        priceDisplay: Optional("$100.00"),
                        discount: Optional(0),
                        discountDisplay: Optional("$0.00"),
                        quantity: Optional(1),
                        subtotal: Optional(100),
                        subtotalDisplay: Optional("$100.00"),
                        tax: Optional(8),
                        taxDisplay: Optional("$8.00"),
                        total: Optional(108),
                        totalDisplay: Optional("$108.00"),
                        taxPercent: Optional(8),
                        taxPercentDisplay: Optional("8%"),
                        periodStartDate: Optional(1769990400000),
                        periodStartDateDisplay: Optional("2/2/26"),
                        periodStartDateDisplayIso8601: Optional("2026-02-02"),
                        periodEndDate: Optional(1769990400000),
                        periodEndDateDisplay: Optional("2/2/26"),
                        periodEndDateDisplayIso8601: Optional("2026-02-02"),
                        prorationUtilizedDays: Optional(0),
                        prorationRemainingDays: Optional(28),
                        prorationTotalDays: Optional(28),
                        proratedItemCharge: Optional(103.57),
                        proratedItemChargeDisplay: Optional("$103.57"),
                        proratedItemCredit: Optional(100),
                        proratedItemCreditDisplay: Optional("$100.00"),
                        proratedItemSubtotal: Optional(3.57),
                        proratedItemSubtotalDisplay: Optional("$3.57"),
                        proratedItemTax: Optional(0.28),
                        proratedItemTaxDisplay: Optional("$0.28"),
                        proratedItemTotal: Optional(3.85),
                        proratedItemTotalDisplay: Optional("$3.85"),
                        addons: Optional([
                            AddonSnapshot(
                                display: Optional("Addon Name"),
                                product: Optional("addon-product-path"),
                                priceDisplay: Optional("$5.00"),
                                proratedItemChargeDisplay: Optional("$2.50")
                            )
                        ]),
                        subscriptionSubtotal: Optional(100),
                        subscriptionSubtotalDisplay: Optional("$100.00"),
                        subscriptionTax: Optional(8),
                        subscriptionTaxDisplay: Optional("$8.00"),
                        subscriptionTotal: Optional(108),
                        subscriptionTotalDisplay: Optional("$108.00"),
                        subscriptionProratedCredit: Optional(100),
                        subscriptionProratedCreditDisplay: Optional("$100.00"),
                        subscriptionProratedCharge: Optional(103.57),
                        subscriptionProratedChargeDisplay: Optional("$103.57")
                    )),
                    proposedPlan: Optional(PlanSnapshot(
                        display: Optional("Furious Falcon Analytics"),
                        product: Optional("furious-falcon-analytics"),
                        billingFrequency: Optional("1 month"),
                        price: Optional(100),
                        priceDisplay: Optional("$100.00"),
                        discount: Optional(0),
                        discountDisplay: Optional("$0.00"),
                        quantity: Optional(1),
                        subtotal: Optional(100),
                        subtotalDisplay: Optional("$100.00"),
                        tax: Optional(8),
                        taxDisplay: Optional("$8.00"),
                        total: Optional(108),
                        totalDisplay: Optional("$108.00"),
                        taxPercent: Optional(8),
                        taxPercentDisplay: Optional("8%"),
                        periodStartDate: Optional(1769990400000),
                        periodStartDateDisplay: Optional("2/2/26"),
                        periodStartDateDisplayIso8601: Optional("2026-02-02"),
                        periodEndDate: Optional(1769990400000),
                        periodEndDateDisplay: Optional("2/2/26"),
                        periodEndDateDisplayIso8601: Optional("2026-02-02"),
                        prorationUtilizedDays: Optional(0),
                        prorationRemainingDays: Optional(28),
                        prorationTotalDays: Optional(28),
                        proratedItemCharge: Optional(103.57),
                        proratedItemChargeDisplay: Optional("$103.57"),
                        proratedItemCredit: Optional(100),
                        proratedItemCreditDisplay: Optional("$100.00"),
                        proratedItemSubtotal: Optional(3.57),
                        proratedItemSubtotalDisplay: Optional("$3.57"),
                        proratedItemTax: Optional(0.28),
                        proratedItemTaxDisplay: Optional("$0.28"),
                        proratedItemTotal: Optional(3.85),
                        proratedItemTotalDisplay: Optional("$3.85"),
                        addons: Optional([
                            AddonSnapshot(
                                display: Optional("Addon Name"),
                                product: Optional("addon-product-path"),
                                priceDisplay: Optional("$5.00"),
                                proratedItemChargeDisplay: Optional("$2.50")
                            )
                        ]),
                        subscriptionSubtotal: Optional(100),
                        subscriptionSubtotalDisplay: Optional("$100.00"),
                        subscriptionTax: Optional(8),
                        subscriptionTaxDisplay: Optional("$8.00"),
                        subscriptionTotal: Optional(108),
                        subscriptionTotalDisplay: Optional("$108.00"),
                        subscriptionProratedCredit: Optional(100),
                        subscriptionProratedCreditDisplay: Optional("$100.00"),
                        subscriptionProratedCharge: Optional(103.57),
                        subscriptionProratedChargeDisplay: Optional("$103.57")
                    )),
                    amountDue: Optional(AmountDue(
                        prorationSubtotal: Optional(3.57),
                        prorationSubtotalDisplay: Optional("$3.57"),
                        prorationTax: Optional(0.28),
                        prorationTaxDisplay: Optional("$0.28"),
                        totalAmountDue: Optional(3.85),
                        totalAmountDueDisplay: Optional("$3.85"),
                        nextChargeDate: Optional(1772496000000),
                        nextChargeDateDisplay: Optional("3/3/26"),
                        nextChargeDateDisplayIso8601: Optional("2026-03-03"),
                        nextChargeAmount: Optional(108),
                        nextChargeAmountDisplay: Optional("$108.00")
                    )),
                    discountTotals: Optional(DiscountTotals(
                        productLevelDiscountTotal: Optional(0),
                        productLevelDiscountTotalDisplay: Optional("$0.00"),
                        couponLevelDiscountTotal: Optional(0),
                        couponLevelDiscountTotalDisplay: Optional("$0.00")
                    ))
                )
            ])
        )
        let response = try await client.subscriptions.coterm.update(
            cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL",
            request: .init(
                action: .add,
                subscriptions: [
                    "Fg2Hi3Jk4Lm5No6Pq7Rs8T"
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "subscriptions.coterm.delete",
                  "result": "success",
                  "subscriptions": [
                    {
                      "subscription": "Ab1C-DeFgH-iJ2K3l4MmNo",
                      "status": "Opted Out of Co-Terming"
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
        let expectedResponse = CoTermDeleteResponse(
            action: Optional("subscriptions.coterm.delete"),
            result: Optional("success"),
            subscriptions: Optional([
                CoTermDeleteResponseSubscriptionsItem(
                    subscription: Optional("Ab1C-DeFgH-iJ2K3l4MmNo"),
                    status: Optional("Opted Out of Co-Terming")
                )
            ])
        )
        let response = try await client.subscriptions.coterm.delete(
            cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL",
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
                  "action": "subscriptions.coterm.estimate",
                  "result": "success",
                  "coTermGroupId": "X_yZ1a2Bc3De4Fg5Hi6JkL",
                  "account": "Mn7Op8Qr9St0Uv1Wx2Yz3A",
                  "currency": "USD",
                  "UTC": "UTC",
                  "periodStartDate": 1770076800000,
                  "periodStartDateDisplay": "2/3/26",
                  "periodStartDateDisplayISO8601": "2026-02-03",
                  "periodEndDate": 1772409600000,
                  "periodEndDateDisplay": "3/2/26",
                  "periodEndDateDisplayISO8601": "2026-03-02",
                  "subscriptions": [
                    {
                      "subscription": "Ab1C-DeFgH-iJ2K3l4MmNo",
                      "currency": "USD",
                      "timezone": "UTC",
                      "periodStartDate": 1769990400000,
                      "periodStartDateDisplay": "2/2/26",
                      "periodStartDateDisplayISO8601": "2026-02-02",
                      "periodEndDate": 1772323200000,
                      "periodEndDateDisplay": "3/1/26",
                      "periodEndDateDisplayISO8601": "2026-03-01",
                      "remainingPeriods": -1,
                      "nextChargeDate": 1772496000000,
                      "nextChargeDateDisplay": "3/3/26",
                      "nextChargeDateDisplayISO8601": "2026-03-03",
                      "isProratable": true,
                      "prorationStatus": "Available",
                      "currentPlan": {
                        "display": "Furious Falcon Analytics",
                        "product": "furious-falcon-analytics",
                        "billingFrequency": "1 month",
                        "price": 100,
                        "priceDisplay": "$100.00",
                        "discount": 0,
                        "discountDisplay": "$0.00",
                        "quantity": 1,
                        "subtotal": 100,
                        "subtotalDisplay": "$100.00",
                        "tax": 8,
                        "taxDisplay": "$8.00",
                        "total": 108,
                        "totalDisplay": "$108.00",
                        "taxPercent": 8,
                        "taxPercentDisplay": "8%",
                        "periodStartDate": 1769990400000,
                        "periodStartDateDisplay": "2/2/26",
                        "periodStartDateDisplayISO8601": "2026-02-02",
                        "periodEndDate": 1769990400000,
                        "periodEndDateDisplay": "2/2/26",
                        "periodEndDateDisplayISO8601": "2026-02-02",
                        "prorationUtilizedDays": 0,
                        "prorationRemainingDays": 28,
                        "prorationTotalDays": 28,
                        "proratedItemCharge": 103.57,
                        "proratedItemChargeDisplay": "$103.57",
                        "proratedItemCredit": 100,
                        "proratedItemCreditDisplay": "$100.00",
                        "proratedItemSubtotal": 3.57,
                        "proratedItemSubtotalDisplay": "$3.57",
                        "proratedItemTax": 0.28,
                        "proratedItemTaxDisplay": "$0.28",
                        "proratedItemTotal": 3.85,
                        "proratedItemTotalDisplay": "$3.85",
                        "addons": [
                          {
                            "display": "Addon Name",
                            "product": "addon-product-path",
                            "priceDisplay": "$5.00",
                            "proratedItemChargeDisplay": "$2.50"
                          }
                        ],
                        "subscriptionSubtotal": 100,
                        "subscriptionSubtotalDisplay": "$100.00",
                        "subscriptionTax": 8,
                        "subscriptionTaxDisplay": "$8.00",
                        "subscriptionTotal": 108,
                        "subscriptionTotalDisplay": "$108.00",
                        "subscriptionProratedCredit": 100,
                        "subscriptionProratedCreditDisplay": "$100.00",
                        "subscriptionProratedCharge": 103.57,
                        "subscriptionProratedChargeDisplay": "$103.57"
                      },
                      "proposedPlan": {
                        "display": "Furious Falcon Analytics",
                        "product": "furious-falcon-analytics",
                        "billingFrequency": "1 month",
                        "price": 100,
                        "priceDisplay": "$100.00",
                        "discount": 0,
                        "discountDisplay": "$0.00",
                        "quantity": 1,
                        "subtotal": 100,
                        "subtotalDisplay": "$100.00",
                        "tax": 8,
                        "taxDisplay": "$8.00",
                        "total": 108,
                        "totalDisplay": "$108.00",
                        "taxPercent": 8,
                        "taxPercentDisplay": "8%",
                        "periodStartDate": 1769990400000,
                        "periodStartDateDisplay": "2/2/26",
                        "periodStartDateDisplayISO8601": "2026-02-02",
                        "periodEndDate": 1769990400000,
                        "periodEndDateDisplay": "2/2/26",
                        "periodEndDateDisplayISO8601": "2026-02-02",
                        "prorationUtilizedDays": 0,
                        "prorationRemainingDays": 28,
                        "prorationTotalDays": 28,
                        "proratedItemCharge": 103.57,
                        "proratedItemChargeDisplay": "$103.57",
                        "proratedItemCredit": 100,
                        "proratedItemCreditDisplay": "$100.00",
                        "proratedItemSubtotal": 3.57,
                        "proratedItemSubtotalDisplay": "$3.57",
                        "proratedItemTax": 0.28,
                        "proratedItemTaxDisplay": "$0.28",
                        "proratedItemTotal": 3.85,
                        "proratedItemTotalDisplay": "$3.85",
                        "addons": [
                          {
                            "display": "Addon Name",
                            "product": "addon-product-path",
                            "priceDisplay": "$5.00",
                            "proratedItemChargeDisplay": "$2.50"
                          }
                        ],
                        "subscriptionSubtotal": 100,
                        "subscriptionSubtotalDisplay": "$100.00",
                        "subscriptionTax": 8,
                        "subscriptionTaxDisplay": "$8.00",
                        "subscriptionTotal": 108,
                        "subscriptionTotalDisplay": "$108.00",
                        "subscriptionProratedCredit": 100,
                        "subscriptionProratedCreditDisplay": "$100.00",
                        "subscriptionProratedCharge": 103.57,
                        "subscriptionProratedChargeDisplay": "$103.57"
                      },
                      "amountDue": {
                        "prorationSubtotal": 3.57,
                        "prorationSubtotalDisplay": "$3.57",
                        "prorationTax": 0.28,
                        "prorationTaxDisplay": "$0.28",
                        "totalAmountDue": 3.85,
                        "totalAmountDueDisplay": "$3.85",
                        "nextChargeDate": 1772496000000,
                        "nextChargeDateDisplay": "3/3/26",
                        "nextChargeDateDisplayISO8601": "2026-03-03",
                        "nextChargeAmount": 108,
                        "nextChargeAmountDisplay": "$108.00"
                      },
                      "discountTotals": {
                        "productLevelDiscountTotal": 0,
                        "productLevelDiscountTotalDisplay": "$0.00",
                        "couponLevelDiscountTotal": 0,
                        "couponLevelDiscountTotalDisplay": "$0.00"
                      },
                      "status": "Ready to Prorate"
                    }
                  ],
                  "amountDueTotal": {
                    "prorationSubtotal": 3.57,
                    "prorationSubtotalDisplay": "$3.57",
                    "prorationTax": 0.28,
                    "prorationTaxDisplay": "$0.28",
                    "totalAmountDue": 3.85,
                    "totalAmountDueDisplay": "$3.85",
                    "nextChargeDate": 1772496000000,
                    "nextChargeDateDisplay": "3/3/26",
                    "nextChargeDateDisplayISO8601": "2026-03-03",
                    "nextChargeAmount": 108,
                    "nextChargeAmountDisplay": "$108.00"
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
        let expectedResponse = CoTermEstimateResponse(
            action: Optional("subscriptions.coterm.estimate"),
            result: Optional("success"),
            coTermGroupId: Optional("X_yZ1a2Bc3De4Fg5Hi6JkL"),
            account: Optional("Mn7Op8Qr9St0Uv1Wx2Yz3A"),
            currency: Optional("USD"),
            utc: Optional("UTC"),
            periodStartDate: Optional(1770076800000),
            periodStartDateDisplay: Optional("2/3/26"),
            periodStartDateDisplayIso8601: Optional("2026-02-03"),
            periodEndDate: Optional(1772409600000),
            periodEndDateDisplay: Optional("3/2/26"),
            periodEndDateDisplayIso8601: Optional("2026-03-02"),
            subscriptions: Optional([
                SubscriptionEstimate(
                    subscription: Optional("Ab1C-DeFgH-iJ2K3l4MmNo"),
                    currency: Optional("USD"),
                    timezone: Optional("UTC"),
                    periodStartDate: Optional(1769990400000),
                    periodStartDateDisplay: Optional("2/2/26"),
                    periodStartDateDisplayIso8601: Optional("2026-02-02"),
                    periodEndDate: Optional(1772323200000),
                    periodEndDateDisplay: Optional("3/1/26"),
                    periodEndDateDisplayIso8601: Optional("2026-03-01"),
                    remainingPeriods: Optional(-1),
                    nextChargeDate: Optional(1772496000000),
                    nextChargeDateDisplay: Optional("3/3/26"),
                    nextChargeDateDisplayIso8601: Optional("2026-03-03"),
                    isProratable: Optional(true),
                    prorationStatus: Optional("Available"),
                    currentPlan: Optional(PlanSnapshot(
                        display: Optional("Furious Falcon Analytics"),
                        product: Optional("furious-falcon-analytics"),
                        billingFrequency: Optional("1 month"),
                        price: Optional(100),
                        priceDisplay: Optional("$100.00"),
                        discount: Optional(0),
                        discountDisplay: Optional("$0.00"),
                        quantity: Optional(1),
                        subtotal: Optional(100),
                        subtotalDisplay: Optional("$100.00"),
                        tax: Optional(8),
                        taxDisplay: Optional("$8.00"),
                        total: Optional(108),
                        totalDisplay: Optional("$108.00"),
                        taxPercent: Optional(8),
                        taxPercentDisplay: Optional("8%"),
                        periodStartDate: Optional(1769990400000),
                        periodStartDateDisplay: Optional("2/2/26"),
                        periodStartDateDisplayIso8601: Optional("2026-02-02"),
                        periodEndDate: Optional(1769990400000),
                        periodEndDateDisplay: Optional("2/2/26"),
                        periodEndDateDisplayIso8601: Optional("2026-02-02"),
                        prorationUtilizedDays: Optional(0),
                        prorationRemainingDays: Optional(28),
                        prorationTotalDays: Optional(28),
                        proratedItemCharge: Optional(103.57),
                        proratedItemChargeDisplay: Optional("$103.57"),
                        proratedItemCredit: Optional(100),
                        proratedItemCreditDisplay: Optional("$100.00"),
                        proratedItemSubtotal: Optional(3.57),
                        proratedItemSubtotalDisplay: Optional("$3.57"),
                        proratedItemTax: Optional(0.28),
                        proratedItemTaxDisplay: Optional("$0.28"),
                        proratedItemTotal: Optional(3.85),
                        proratedItemTotalDisplay: Optional("$3.85"),
                        addons: Optional([
                            AddonSnapshot(
                                display: Optional("Addon Name"),
                                product: Optional("addon-product-path"),
                                priceDisplay: Optional("$5.00"),
                                proratedItemChargeDisplay: Optional("$2.50")
                            )
                        ]),
                        subscriptionSubtotal: Optional(100),
                        subscriptionSubtotalDisplay: Optional("$100.00"),
                        subscriptionTax: Optional(8),
                        subscriptionTaxDisplay: Optional("$8.00"),
                        subscriptionTotal: Optional(108),
                        subscriptionTotalDisplay: Optional("$108.00"),
                        subscriptionProratedCredit: Optional(100),
                        subscriptionProratedCreditDisplay: Optional("$100.00"),
                        subscriptionProratedCharge: Optional(103.57),
                        subscriptionProratedChargeDisplay: Optional("$103.57")
                    )),
                    proposedPlan: Optional(PlanSnapshot(
                        display: Optional("Furious Falcon Analytics"),
                        product: Optional("furious-falcon-analytics"),
                        billingFrequency: Optional("1 month"),
                        price: Optional(100),
                        priceDisplay: Optional("$100.00"),
                        discount: Optional(0),
                        discountDisplay: Optional("$0.00"),
                        quantity: Optional(1),
                        subtotal: Optional(100),
                        subtotalDisplay: Optional("$100.00"),
                        tax: Optional(8),
                        taxDisplay: Optional("$8.00"),
                        total: Optional(108),
                        totalDisplay: Optional("$108.00"),
                        taxPercent: Optional(8),
                        taxPercentDisplay: Optional("8%"),
                        periodStartDate: Optional(1769990400000),
                        periodStartDateDisplay: Optional("2/2/26"),
                        periodStartDateDisplayIso8601: Optional("2026-02-02"),
                        periodEndDate: Optional(1769990400000),
                        periodEndDateDisplay: Optional("2/2/26"),
                        periodEndDateDisplayIso8601: Optional("2026-02-02"),
                        prorationUtilizedDays: Optional(0),
                        prorationRemainingDays: Optional(28),
                        prorationTotalDays: Optional(28),
                        proratedItemCharge: Optional(103.57),
                        proratedItemChargeDisplay: Optional("$103.57"),
                        proratedItemCredit: Optional(100),
                        proratedItemCreditDisplay: Optional("$100.00"),
                        proratedItemSubtotal: Optional(3.57),
                        proratedItemSubtotalDisplay: Optional("$3.57"),
                        proratedItemTax: Optional(0.28),
                        proratedItemTaxDisplay: Optional("$0.28"),
                        proratedItemTotal: Optional(3.85),
                        proratedItemTotalDisplay: Optional("$3.85"),
                        addons: Optional([
                            AddonSnapshot(
                                display: Optional("Addon Name"),
                                product: Optional("addon-product-path"),
                                priceDisplay: Optional("$5.00"),
                                proratedItemChargeDisplay: Optional("$2.50")
                            )
                        ]),
                        subscriptionSubtotal: Optional(100),
                        subscriptionSubtotalDisplay: Optional("$100.00"),
                        subscriptionTax: Optional(8),
                        subscriptionTaxDisplay: Optional("$8.00"),
                        subscriptionTotal: Optional(108),
                        subscriptionTotalDisplay: Optional("$108.00"),
                        subscriptionProratedCredit: Optional(100),
                        subscriptionProratedCreditDisplay: Optional("$100.00"),
                        subscriptionProratedCharge: Optional(103.57),
                        subscriptionProratedChargeDisplay: Optional("$103.57")
                    )),
                    amountDue: Optional(AmountDue(
                        prorationSubtotal: Optional(3.57),
                        prorationSubtotalDisplay: Optional("$3.57"),
                        prorationTax: Optional(0.28),
                        prorationTaxDisplay: Optional("$0.28"),
                        totalAmountDue: Optional(3.85),
                        totalAmountDueDisplay: Optional("$3.85"),
                        nextChargeDate: Optional(1772496000000),
                        nextChargeDateDisplay: Optional("3/3/26"),
                        nextChargeDateDisplayIso8601: Optional("2026-03-03"),
                        nextChargeAmount: Optional(108),
                        nextChargeAmountDisplay: Optional("$108.00")
                    )),
                    discountTotals: Optional(DiscountTotals(
                        productLevelDiscountTotal: Optional(0),
                        productLevelDiscountTotalDisplay: Optional("$0.00"),
                        couponLevelDiscountTotal: Optional(0),
                        couponLevelDiscountTotalDisplay: Optional("$0.00")
                    )),
                    status: Optional("Ready to Prorate")
                )
            ]),
            amountDueTotal: Optional(AmountDue(
                prorationSubtotal: Optional(3.57),
                prorationSubtotalDisplay: Optional("$3.57"),
                prorationTax: Optional(0.28),
                prorationTaxDisplay: Optional("$0.28"),
                totalAmountDue: Optional(3.85),
                totalAmountDueDisplay: Optional("$3.85"),
                nextChargeDate: Optional(1772496000000),
                nextChargeDateDisplay: Optional("3/3/26"),
                nextChargeDateDisplayIso8601: Optional("2026-03-03"),
                nextChargeAmount: Optional(108),
                nextChargeAmountDisplay: Optional("$108.00")
            ))
        )
        let response = try await client.subscriptions.coterm.estimate(
            cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func execute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "subscriptions.coterm.execute",
                  "result": "success",
                  "coTermGroupId": "X_yZ1a2Bc3De4Fg5Hi6JkL",
                  "order": "JQVCfHTZTSSyyV4c2D20Iw",
                  "prorated": true,
                  "timezone": "UTC",
                  "periodStartDate": 1770076800000,
                  "periodStartDateDisplay": "2/3/26",
                  "periodStartDateDisplayISO8601": "2026-02-03",
                  "periodEndDate": 1772409600000,
                  "periodEndDateDisplay": "3/2/26",
                  "periodEndDateDisplayISO8601": "2026-03-02",
                  "subscriptions": [
                    "Ab1C-DeFgH-iJ2K3l4MmNo"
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
        let expectedResponse = CoTermExecutionResponse(
            action: Optional("subscriptions.coterm.execute"),
            result: Optional("success"),
            coTermGroupId: Optional("X_yZ1a2Bc3De4Fg5Hi6JkL"),
            order: Optional("JQVCfHTZTSSyyV4c2D20Iw"),
            prorated: Optional(true),
            timezone: Optional("UTC"),
            periodStartDate: Optional(1770076800000),
            periodStartDateDisplay: Optional("2/3/26"),
            periodStartDateDisplayIso8601: Optional("2026-02-03"),
            periodEndDate: Optional(1772409600000),
            periodEndDateDisplay: Optional("3/2/26"),
            periodEndDateDisplayIso8601: Optional("2026-03-02"),
            subscriptions: Optional([
                "Ab1C-DeFgH-iJ2K3l4MmNo"
            ])
        )
        let response = try await client.subscriptions.coterm.execute(
            cotermGroupId: "X_yZ1a2Bc3De4Fg5Hi6JkL",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}