import Foundation
import Testing
import DFS

@Suite("CouponsClient Wire Tests") struct CouponsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupons": [
                    "summer-sale-2026",
                    "new-subscriber-offer",
                    "annual-upgrade-promo"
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
        let expectedResponse = ListCouponsResponse(
            coupons: Optional([
                "summer-sale-2026",
                "new-subscriber-offer",
                "annual-upgrade-promo"
            ])
        )
        let response = try await client.coupons.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupon": "summer-sale-2026",
                  "action": "coupon.create",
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
        let expectedResponse = CreateCouponsResponse.success(
            .init(
                coupon: Optional("summer-sale-2026"),
                action: Optional(UpsertSuccessResponseAction.couponCreate),
                additionalProperties: [
                    "result": JSONValue.string("success")
                ]
            )
        )
        let response = try await client.coupons.create(
            request: .init(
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
            ),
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
                  "coupon": "summer-sale-2026",
                  "action": "coupon.create",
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
        let expectedResponse = CreateCouponsResponse.success(
            .init(
                coupon: Optional("summer-sale-2026"),
                action: Optional(UpsertSuccessResponseAction.couponCreate),
                additionalProperties: [
                    "result": JSONValue.string("success")
                ]
            )
        )
        let response = try await client.coupons.create(
            request: .init(
                coupon: "new-subscriber-offer",
                orderLevelDiscount: false,
                discount: DiscountConfig(
                    type: .percent,
                    percent: 50
                ),
                discountPeriodCount: 3,
                applyDiscountImmediately: true,
                combine: false,
                reason: CouponRequestReason(
                    en: "50% off for your first 3 months"
                ),
                codes: [
                    "NEWSUB50"
                ],
                products: [
                    "pro-plan-monthly",
                    "pro-plan-annual"
                ]
            ),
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
                  "coupon": "summer-sale-2026",
                  "action": "coupon.create",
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
        let expectedResponse = CreateCouponsResponse.success(
            .init(
                coupon: Optional("summer-sale-2026"),
                action: Optional(UpsertSuccessResponseAction.couponCreate),
                additionalProperties: [
                    "result": JSONValue.string("success")
                ]
            )
        )
        let response = try await client.coupons.create(
            request: .init(
                coupon: "annual-upgrade-promo",
                orderLevelDiscount: false,
                hasMultiDiscount: true,
                discounts: [
                    MultiDiscountTier(
                        type: .percent,
                        percent: 50,
                        products: [
                            "pro-plan-annual"
                        ],
                        discountPeriodCount: 3,
                        applyDiscountImmediately: true
                    ),
                    MultiDiscountTier(
                        type: .percent,
                        percent: 25,
                        products: [
                            "pro-plan-monthly"
                        ],
                        discountPeriodCount: 6,
                        applyDiscountImmediately: false
                    )
                ],
                combine: false,
                reason: CouponRequestReason(
                    en: "Upgrade and save"
                ),
                codes: [
                    "ANNUAL50",
                    "ANNUAL25"
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create4() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupon": "summer-sale-2026",
                  "action": "coupon.create",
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
        let expectedResponse = CreateCouponsResponse.success(
            .init(
                coupon: Optional("summer-sale-2026"),
                action: Optional(UpsertSuccessResponseAction.couponCreate),
                additionalProperties: [
                    "result": JSONValue.string("success")
                ]
            )
        )
        let response = try await client.coupons.create(
            request: .init(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create5() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupon": "summer-sale-2026",
                  "action": "coupon.create",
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
        let expectedResponse = CreateCouponsResponse.success(
            .init(
                coupon: Optional("summer-sale-2026"),
                action: Optional(UpsertSuccessResponseAction.couponCreate),
                additionalProperties: [
                    "result": JSONValue.string("success")
                ]
            )
        )
        let response = try await client.coupons.create(
            request: .init(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create6() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupon": "summer-sale-2026",
                  "action": "coupon.create",
                  "result": "error",
                  "error": "Invalid coupon code SUMMER@10"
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
        let expectedResponse = CreateCouponsResponse.error(
            .init(
                coupon: Optional("summer-sale-2026"),
                action: Optional("coupon.create"),
                result: Optional(CouponErrorResponseResult.error),
                error: Optional("Invalid coupon code SUMMER@10")
            )
        )
        let response = try await client.coupons.create(
            request: .init(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create7() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupon": "summer-sale-2026",
                  "action": "coupon.create",
                  "result": "error",
                  "error": "Invalid coupon code SUMMER@10"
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
        let expectedResponse = CreateCouponsResponse.error(
            .init(
                coupon: Optional("summer-sale-2026"),
                action: Optional("coupon.create"),
                result: Optional(CouponErrorResponseResult.error),
                error: Optional("Invalid coupon code SUMMER@10")
            )
        )
        let response = try await client.coupons.create(
            request: .init(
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
                  "coupon": "new-subscriber-offer",
                  "discount": {
                    "hasMultipleDiscounts": false,
                    "discounts": [
                      {
                        "percent": 50,
                        "amount": {
                          "USD": 10,
                          "EUR": 9,
                          "GBP": 8
                        },
                        "products": [
                          "pro-plan-annual"
                        ],
                        "discountPeriodCount": 3,
                        "applyDiscountImmediately": true
                      }
                    ],
                    "type": "percent",
                    "percent": 50,
                    "amount": {
                      "USD": 10,
                      "EUR": 9,
                      "GBP": 8
                    }
                  },
                  "discountPeriodCount": 3,
                  "applyDiscountImmediately": true,
                  "combine": false,
                  "orderLevelDiscount": true,
                  "reason": {
                    "en": "50% off for your first 3 months"
                  },
                  "limit": "500",
                  "available": {
                    "start": "2026-06-01",
                    "end": "2026-08-31"
                  },
                  "codes": [
                    "NEWSUB50"
                  ],
                  "products": [
                    "pro-plan-monthly",
                    "pro-plan-annual"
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
        let expectedResponse = CouponResponse(
            coupon: Optional("new-subscriber-offer"),
            discount: Optional(DiscountResponseConfig(
                type: Optional(DiscountConfigType.percent),
                percent: Optional(50),
                amount: Optional(DiscountConfigAmount(
                    usd: Optional(10),
                    eur: Optional(9),
                    gbp: Optional(8)
                )),
                hasMultipleDiscounts: Optional(false),
                discounts: Optional([
                    MultiDiscountTier(
                        percent: Optional(50),
                        amount: Optional(MultiDiscountTierAmount(
                            usd: Optional(10),
                            eur: Optional(9),
                            gbp: Optional(8)
                        )),
                        products: Optional([
                            "pro-plan-annual"
                        ]),
                        discountPeriodCount: Optional(3),
                        applyDiscountImmediately: Optional(true)
                    )
                ])
            )),
            discountPeriodCount: Optional(Nullable<Int>.value(3)),
            applyDiscountImmediately: Optional(true),
            combine: Optional(false),
            orderLevelDiscount: Optional(true),
            reason: Optional([
                "en": "50% off for your first 3 months"
            ]),
            limit: Optional("500"),
            available: Optional(CouponResponseAvailable(
                start: Optional("2026-06-01"),
                end: Optional("2026-08-31")
            )),
            codes: Optional([
                "NEWSUB50"
            ]),
            products: Optional([
                JSONValue.string("pro-plan-monthly"),
                JSONValue.string("pro-plan-annual")
            ])
        )
        let response = try await client.coupons.retrieve(
            couponId: "summer-sale-2026",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieve2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupon": "summer-sale-2026",
                  "discount": {
                    "hasMultipleDiscounts": false,
                    "discounts": [
                      {
                        "percent": 50,
                        "amount": {
                          "USD": 10,
                          "EUR": 9,
                          "GBP": 8
                        },
                        "products": [
                          "pro-plan-annual"
                        ],
                        "discountPeriodCount": 3,
                        "applyDiscountImmediately": true
                      }
                    ],
                    "type": "flat",
                    "percent": 25,
                    "amount": {
                      "USD": 10,
                      "EUR": 9,
                      "GBP": 8
                    }
                  },
                  "discountPeriodCount": 1,
                  "applyDiscountImmediately": true,
                  "combine": true,
                  "orderLevelDiscount": true,
                  "reason": {
                    "en": "Summer Sale — $10 off your order"
                  },
                  "limit": "500",
                  "available": {
                    "start": "2026-06-01",
                    "end": "2026-08-31"
                  },
                  "codes": [
                    "SUMMER10"
                  ],
                  "products": [
                    "pro-plan-monthly",
                    "pro-plan-annual"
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
        let expectedResponse = CouponResponse(
            coupon: Optional("summer-sale-2026"),
            discount: Optional(DiscountResponseConfig(
                type: Optional(DiscountConfigType.flat),
                percent: Optional(25),
                amount: Optional(DiscountConfigAmount(
                    usd: Optional(10),
                    eur: Optional(9),
                    gbp: Optional(8)
                )),
                hasMultipleDiscounts: Optional(false),
                discounts: Optional([
                    MultiDiscountTier(
                        percent: Optional(50),
                        amount: Optional(MultiDiscountTierAmount(
                            usd: Optional(10),
                            eur: Optional(9),
                            gbp: Optional(8)
                        )),
                        products: Optional([
                            "pro-plan-annual"
                        ]),
                        discountPeriodCount: Optional(3),
                        applyDiscountImmediately: Optional(true)
                    )
                ])
            )),
            discountPeriodCount: Optional(Nullable<Int>.value(1)),
            applyDiscountImmediately: Optional(true),
            combine: Optional(true),
            orderLevelDiscount: Optional(true),
            reason: Optional([
                "en": "Summer Sale — $10 off your order"
            ]),
            limit: Optional("500"),
            available: Optional(CouponResponseAvailable(
                start: Optional("2026-06-01"),
                end: Optional("2026-08-31")
            )),
            codes: Optional([
                "SUMMER10"
            ]),
            products: Optional([
                JSONValue.string("pro-plan-monthly"),
                JSONValue.string("pro-plan-annual")
            ])
        )
        let response = try await client.coupons.retrieve(
            couponId: "summer-sale-2026",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieve3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupon": "annual-upgrade-promo",
                  "discount": {
                    "hasMultipleDiscounts": true,
                    "discounts": [
                      {
                        "type": "percent",
                        "percent": 50,
                        "amount": {
                          "USD": 10,
                          "EUR": 9,
                          "GBP": 8
                        },
                        "products": [
                          "pro-plan-annual"
                        ],
                        "discountPeriodCount": 3,
                        "applyDiscountImmediately": true
                      },
                      {
                        "type": "percent",
                        "percent": 25,
                        "amount": {
                          "USD": 10,
                          "EUR": 9,
                          "GBP": 8
                        },
                        "products": [
                          "pro-plan-monthly"
                        ],
                        "discountPeriodCount": 6,
                        "applyDiscountImmediately": false
                      }
                    ],
                    "type": "percent",
                    "percent": 25,
                    "amount": {
                      "USD": 10,
                      "EUR": 9,
                      "GBP": 8
                    }
                  },
                  "discountPeriodCount": 3,
                  "applyDiscountImmediately": true,
                  "combine": false,
                  "orderLevelDiscount": true,
                  "reason": {
                    "en": "Upgrade and save"
                  },
                  "limit": "",
                  "available": {
                    "start": "2026-06-01",
                    "end": "2026-08-31"
                  },
                  "codes": [
                    "ANNUAL50",
                    "ANNUAL25"
                  ],
                  "products": [
                    "pro-plan-annual",
                    "pro-plan-monthly"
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
        let expectedResponse = CouponResponse(
            coupon: Optional("annual-upgrade-promo"),
            discount: Optional(DiscountResponseConfig(
                type: Optional(DiscountConfigType.percent),
                percent: Optional(25),
                amount: Optional(DiscountConfigAmount(
                    usd: Optional(10),
                    eur: Optional(9),
                    gbp: Optional(8)
                )),
                hasMultipleDiscounts: Optional(true),
                discounts: Optional([
                    MultiDiscountTier(
                        type: Optional(MultiDiscountTierType.percent),
                        percent: Optional(50),
                        amount: Optional(MultiDiscountTierAmount(
                            usd: Optional(10),
                            eur: Optional(9),
                            gbp: Optional(8)
                        )),
                        products: Optional([
                            "pro-plan-annual"
                        ]),
                        discountPeriodCount: Optional(3),
                        applyDiscountImmediately: Optional(true)
                    ),
                    MultiDiscountTier(
                        type: Optional(MultiDiscountTierType.percent),
                        percent: Optional(25),
                        amount: Optional(MultiDiscountTierAmount(
                            usd: Optional(10),
                            eur: Optional(9),
                            gbp: Optional(8)
                        )),
                        products: Optional([
                            "pro-plan-monthly"
                        ]),
                        discountPeriodCount: Optional(6),
                        applyDiscountImmediately: Optional(false)
                    )
                ])
            )),
            discountPeriodCount: Optional(Nullable<Int>.value(3)),
            applyDiscountImmediately: Optional(true),
            combine: Optional(false),
            orderLevelDiscount: Optional(true),
            reason: Optional([
                "en": "Upgrade and save"
            ]),
            limit: Optional(""),
            available: Optional(CouponResponseAvailable(
                start: Optional("2026-06-01"),
                end: Optional("2026-08-31")
            )),
            codes: Optional([
                "ANNUAL50",
                "ANNUAL25"
            ]),
            products: Optional([
                JSONValue.string("pro-plan-annual"),
                JSONValue.string("pro-plan-monthly")
            ])
        )
        let response = try await client.coupons.retrieve(
            couponId: "summer-sale-2026",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createCodes1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "coupon": "summer-sale-2026",
                  "codes": [
                    "SUMMER10",
                    "SUMMER20",
                    "SUMMER30"
                  ],
                  "result": "success",
                  "error": "Coupon does not exist."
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
        let expectedResponse = AddCodesSuccessResponse(
            coupon: Optional("summer-sale-2026"),
            codes: Optional([
                "SUMMER10",
                "SUMMER20",
                "SUMMER30"
            ]),
            result: Optional(AddCodesSuccessResponseResult.success),
            error: Optional("Coupon does not exist.")
        )
        let response = try await client.coupons.createCodes(
            couponId: "summer-sale-2026",
            request: .init(codes: [
                "SUMMER10",
                "SUMMER20",
                "SUMMER30"
            ]),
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
                  "coupon": "summer-sale-2026",
                  "action": "delete coupon",
                  "result": "success",
                  "error": "Coupon does not exist."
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
        let expectedResponse = DeleteCouponSuccessResponse(
            coupon: Optional("summer-sale-2026"),
            action: Optional("delete coupon"),
            result: Optional(DeleteCouponSuccessResponseResult.success),
            error: Optional("Coupon does not exist.")
        )
        let response = try await client.coupons.delete(
            couponId: "summer-sale-2026",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}