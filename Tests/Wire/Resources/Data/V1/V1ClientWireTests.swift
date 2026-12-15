import Foundation
import Testing
import DFS

@Suite("V1Client Wire Tests") struct V1ClientWireTests {
    @Test func generateSubscriptionReport1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "totalRows": 1,
                  "report": [
                    {
                      "arr": 1080,
                      "subscriptions": 1,
                      "subscriber_loss": 0,
                      "customer_churn": 0,
                      "subscribers": 1,
                      "mrr_growth_rate": 0,
                      "new_subscribers": 0,
                      "average_mrr": 90,
                      "mrr": 90,
                      "product_name": "primary subscription (addon-subscription)",
                      "occurred_date": "2025-01-01",
                      "cancellations": 0,
                      "revenue_churn": 0,
                      "lifetime_value": 0,
                      "mrr_decrease": 0,
                      "mrr_increase": 0,
                      "site_id": "AbC1De2FGhi",
                      "country_name": "Uruguay",
                      "activations": 0
                    }
                  ],
                  "request": {
                    "filter": {
                      "startDate": "2025-01-01",
                      "endDate": "2025-12-31",
                      "productNames": [
                        "primary subscription (addon-subscription)"
                      ],
                      "countryNames": [
                        "Uruguay"
                      ]
                    },
                    "reportColumns": [
                      "arr",
                      "subscriptions",
                      "subscriber_loss",
                      "mrr_add_on",
                      "product_name"
                    ],
                    "pageCount": 30,
                    "pageNumber": 1,
                    "async": false,
                    "notificationEmails": [
                      "jane.doe@example.com"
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
        let expectedResponse = GenerateSubscriptionReportV1Response.postSubscriptionSyncResponse(
            PostSubscriptionSyncResponse(
                totalRows: Optional(1),
                report: Optional([
                    PostSubscriptionSyncResponseReportItem(
                        arr: Optional(1080),
                        subscriptions: Optional(1),
                        subscriberLoss: Optional(0),
                        customerChurn: Optional(0),
                        subscribers: Optional(1),
                        mrrGrowthRate: Optional(0),
                        newSubscribers: Optional(0),
                        averageMrr: Optional(90),
                        mrr: Optional(90),
                        productName: Optional("primary subscription (addon-subscription)"),
                        occurredDate: Optional(CalendarDate("2025-01-01")!),
                        cancellations: Optional(0),
                        revenueChurn: Optional(0),
                        lifetimeValue: Optional(0),
                        mrrDecrease: Optional(0),
                        mrrIncrease: Optional(0),
                        siteId: Optional("AbC1De2FGhi"),
                        countryName: Optional("Uruguay"),
                        activations: Optional(0)
                    )
                ]),
                request: Optional(PostSubscriptionSyncResponseRequest(
                    filter: Optional(PostSubscriptionSyncResponseRequestFilter(
                        startDate: Optional(CalendarDate("2025-01-01")!),
                        endDate: Optional(CalendarDate("2025-12-31")!),
                        productNames: Optional([
                            "primary subscription (addon-subscription)"
                        ]),
                        countryNames: Optional([
                            "Uruguay"
                        ])
                    )),
                    reportColumns: Optional([
                        "arr",
                        "subscriptions",
                        "subscriber_loss",
                        "mrr_add_on",
                        "product_name"
                    ]),
                    pageCount: Optional(30),
                    pageNumber: Optional(1),
                    async: Optional(false),
                    notificationEmails: Optional([
                        "jane.doe@example.com"
                    ])
                ))
            )
        )
        let response = try await client.data.v1.generateSubscriptionReport(
            request: .init(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func generateRevenueReport1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "totalRows": 1,
                  "report": [
                    {
                      "coupon": "10OFF",
                      "company_name": "FastSpring QA",
                      "country_name": "Colombia",
                      "country_iso": "CO",
                      "return_true_false": false
                    }
                  ],
                  "request": {
                    "filter": {
                      "startDate": "2025-01-01",
                      "endDate": "2025-12-31",
                      "syncDate": "2024-12-31",
                      "productNames": [
                        "toxin product (toxin-product)"
                      ],
                      "productPaths": [
                        "toxin-product"
                      ],
                      "countryISO": [
                        "CO"
                      ]
                    },
                    "reportColumns": [
                      "Company_Name",
                      "Country_ISO",
                      "Country_Name",
                      "Coupon"
                    ],
                    "groupBy": [
                      "Company_Name",
                      "Country_ISO",
                      "Country_Name"
                    ],
                    "pageCount": 30,
                    "pageNumber": 1,
                    "async": false,
                    "notificationEmails": [
                      "jane.doe@example.com"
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
        let expectedResponse = GenerateRevenueReportV1Response.postRevenueSyncResponse(
            PostRevenueSyncResponse(
                totalRows: Optional(1),
                report: Optional([
                    PostRevenueSyncResponseReportItem(
                        coupon: Optional("10OFF"),
                        companyName: Optional("FastSpring QA"),
                        countryName: Optional("Colombia"),
                        countryIso: Optional("CO"),
                        returnTrueFalse: Optional(false)
                    )
                ]),
                request: Optional(PostRevenueSyncResponseRequest(
                    filter: Optional(PostRevenueSyncResponseRequestFilter(
                        startDate: Optional(CalendarDate("2025-01-01")!),
                        endDate: Optional(CalendarDate("2025-12-31")!),
                        syncDate: Optional(CalendarDate("2024-12-31")!),
                        productNames: Optional([
                            "toxin product (toxin-product)"
                        ]),
                        productPaths: Optional([
                            "toxin-product"
                        ]),
                        countryIso: Optional([
                            "CO"
                        ])
                    )),
                    reportColumns: Optional([
                        "Company_Name",
                        "Country_ISO",
                        "Country_Name",
                        "Coupon"
                    ]),
                    groupBy: Optional([
                        "Company_Name",
                        "Country_ISO",
                        "Country_Name"
                    ]),
                    pageCount: Optional(30),
                    pageNumber: Optional(1),
                    async: Optional(false),
                    notificationEmails: Optional([
                        "jane.doe@example.com"
                    ])
                ))
            )
        )
        let response = try await client.data.v1.generateRevenueReport(
            request: .init(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}