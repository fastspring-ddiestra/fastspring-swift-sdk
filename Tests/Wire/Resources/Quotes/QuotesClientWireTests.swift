import Foundation
import Testing
import DFS

@Suite("QuotesClient Wire Tests") struct QuotesClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_embedded": {
                    "quotes": [
                      {
                        "id": "AB1CD23EFG45H6IJKLMNOPQ78R9S",
                        "buyerGenerated": false,
                        "copyNotesToInvoice": false,
                        "coupon": "TENOFF",
                        "created": "2026-09-09T14:51:34Z",
                        "createdBy": {
                          "company": "Example Company",
                          "email": "jane.doe@example.com",
                          "first": "Jane",
                          "last": "Doe",
                          "phone": "5555551234",
                          "userId": "abCDEFGHijkLmNOpQr_S"
                        },
                        "currency": "USD",
                        "discount": 40,
                        "discountDisplay": "$40.00",
                        "discountInPayoutCurrency": 40,
                        "discountInPayoutCurrencyDisplay": "$40.00",
                        "expires": "2026-10-09T14:51:34Z",
                        "expirationDateDays": 30,
                        "items": [
                          {
                            "product": "add-on-subscription",
                            "attributes": {
                              "licenseType": "pro",
                              "seats": "5"
                            },
                            "customPrice": false,
                            "display": "Add-on Subscription",
                            "period": "Monthly",
                            "quantity": 2,
                            "renewIntoProducts": [
                              {
                                "renewIntoProductId": "DG4UH337PVYDC33XEP3ZH3JHD",
                                "renewIntoPath": "video-subscription",
                                "renewIntoPrice": 9.99,
                                "renewIntoPeriod": "Weekly",
                                "renewIntoLevel": 1,
                                "renewIntoIntervalCount": "2",
                                "renewIntoUpcomingProduct": "audio-subscription"
                              }
                            ],
                            "taxes": [
                              {
                                "taxValue": 0,
                                "totalTaxable": 360
                              }
                            ],
                            "subscription": true,
                            "unitTrialPrice": 0,
                            "unitCouponDiscount": 0,
                            "unitCouponDiscountDisplay": "$0.00",
                            "unitCouponDiscountInPayoutCurrency": 0,
                            "unitCouponDiscountInPayoutCurrencyDisplay": "$0.00",
                            "unitDiscount": 20,
                            "unitDiscountWithoutTax": 20,
                            "unitDiscountDisplay": "$20.00",
                            "unitDiscountInPayoutCurrency": 20,
                            "unitDiscountInPayoutCurrencyDisplay": "$20.00",
                            "unitListPrice": 200,
                            "unitListPriceDisplay": "$200.00",
                            "unitListPriceInPayoutCurrency": 200,
                            "unitListPriceInPayoutCurrencyDisplay": "$200.00",
                            "unitPrice": 180,
                            "unitPriceDisplay": "$180.00",
                            "unitPriceInPayoutCurrency": 180,
                            "unitPriceInPayoutCurrencyDisplay": "$180.00",
                            "unitPriceWithoutTax": 180,
                            "unitPriceWithoutTaxDisplay": "$180.00",
                            "unitListPriceWithoutTax": 200,
                            "unitListPriceWithoutTaxDisplay": "$200.00",
                            "taxMode": "NET",
                            "priceDetail": {
                              "path": "add-on-subscription",
                              "quantity": 2,
                              "plans": [
                                {
                                  "path": "add-on-subscription",
                                  "interval": "month",
                                  "intervalLength": 1,
                                  "prices": [
                                    {
                                      "path": "add-on-subscription",
                                      "showUnitListPrice": 200,
                                      "showUnitNetPrice": 180,
                                      "showExtendedNetPrice": 360,
                                      "showExtendedListPrice": 400,
                                      "showUnitDiscountAmount": 20,
                                      "showExtendedDiscountAmount": 40,
                                      "showExtendedTaxes": 0,
                                      "showTaxPercent": 0,
                                      "subscriptionUnitListPrice": 200,
                                      "subscriptionExtendedNetPrice": 360,
                                      "subscriptionUnitDiscountAmount": 20,
                                      "subscriptionTaxMode": "NET",
                                      "unitListPrice": 200,
                                      "unitNetPrice": 180,
                                      "unitDiscountAmount": 20,
                                      "extendedListPrice": 400,
                                      "extendedNetPrice": 360,
                                      "extendedDiscountAmount": 40,
                                      "withTaxUnitListPrice": 200,
                                      "withTaxUnitNetPrice": 180,
                                      "withTaxUnitDiscountAmount": 20,
                                      "withTaxExtendedListPrice": 400,
                                      "withTaxExtendedNetPrice": 360,
                                      "withTaxExtendedDiscountAmount": 40,
                                      "withoutTaxUnitListPrice": 200,
                                      "withoutTaxUnitNetPrice": 180,
                                      "withoutTaxUnitDiscountAmount": 20,
                                      "withoutTaxExtendedListPrice": 400,
                                      "withoutTaxExtendedNetPrice": 360,
                                      "withoutTaxExtendedDiscountAmount": 40,
                                      "discountPercent": 10,
                                      "withTaxUnitProductDiscount": 20,
                                      "withTaxExtendedProductDiscount": 40,
                                      "withoutTaxUnitProductDiscount": 20,
                                      "withoutTaxExtendedProductDiscount": 40,
                                      "productDiscountPercent": 0,
                                      "roundedWithoutTaxUnitNetPrice": 180,
                                      "roundedWithoutTaxExtendedNetPrice": 360,
                                      "roundedExtendedTaxes": 0,
                                      "roundedWithTaxExtendedNetPrice": 360,
                                      "unitTaxes": 0,
                                      "extendedTaxes": 0,
                                      "taxPercent": 0,
                                      "sourceListPrice": 200,
                                      "sourceCurrency": "USD",
                                      "lineNumber": "LNNS3BGRMB65JEK1FF3N9W9FEEKC",
                                      "withholdingAmount": 0,
                                      "withholdingAmountUSD": 0,
                                      "rules": [
                                        {
                                          "name": "DetermineCurrencyCode",
                                          "reason": "Input currency",
                                          "outputCurrency": "USD",
                                          "trial": "false",
                                          "endPrice": "$200.00 USD",
                                          "priceModel": "PER_UNIT",
                                          "description": "Load price",
                                          "operation": "+ 0.0000",
                                          "taxMode": "NET",
                                          "taxRate": "0.0000",
                                          "taxExempt": "false",
                                          "unitPrice": "180.0000",
                                          "quantity": "2"
                                        }
                                      ],
                                      "effectiveTaxMode": "NET",
                                      "dateLimitsEnabled": false,
                                      "discountTiers": [
                                        {
                                          "min": 1,
                                          "withTaxUnitNetPrice": 180,
                                          "withoutTaxUnitNetPrice": 180,
                                          "withoutTaxUnitDiscountAmount": 20,
                                          "withTaxUnitDiscountAmount": 20,
                                          "discountPercent": 10,
                                          "type": "VOLUME_PERCENT_OFF"
                                        }
                                      ],
                                      "discounts": [
                                        {
                                          "discountType": "VOLUME_PERCENT_OFF",
                                          "discountDuration": 5,
                                          "discountPath": "add-on-subscription",
                                          "discountUnitAmount": 20,
                                          "discountPercent": 10
                                        }
                                      ],
                                      "withTaxStoreCurrencyExtendedNetPrice": 360,
                                      "withTaxUSDExtendedNetPrice": 360,
                                      "taxCode": "DV021010",
                                      "taxFormat": "DIGITAL_ONLY",
                                      "pricingPlanRenew": "auto",
                                      "customPrice": false,
                                      "paidTrial": false,
                                      "paymentRequired": true,
                                      "reactivationEnabled": false,
                                      "reactivationExpirationDays": 0,
                                      "taxExemptedUnitAmount": 0,
                                      "taxExemptedExtendedAmount": 0,
                                      "withoutTaxExemptionUnitNetPrice": 180,
                                      "withoutTaxExemptionUnitListPrice": 200,
                                      "quantity": 2,
                                      "discountPath": "add-on-subscription"
                                    }
                                  ]
                                }
                              ]
                            },
                            "quantityBehavior": "allow",
                            "quantityDefault": 1,
                            "discountDuration": 5,
                            "cancellationChoice": "AFTER_LAST_NOTIFICATION",
                            "startNewTerm": false,
                            "subscriptionCancelDisabled": false,
                            "notifications": [
                              {
                                "notificationType": "TRIAL_CONVERSION_REMINDER",
                                "enabled": false,
                                "intervals": [
                                  {
                                    "intervalUnit": "day",
                                    "intervalLength": 3
                                  }
                                ],
                                "firstIntervalUnit": "day",
                                "firstIntervalLength": 3
                              }
                            ],
                            "productDescriptions": {
                              "display": {
                                "en": "Add-on Subscription"
                              },
                              "summary": {
                                "en": "This is my product summary"
                              }
                            }
                          }
                        ],
                        "name": "Name of the quote",
                        "netTermsDays": 30,
                        "quoteUrl": "https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S",
                        "recipient": {
                          "company": "Example Company",
                          "email": "jane.doe@example.com",
                          "first": "Jane",
                          "last": "Doe",
                          "phone": "5555551234"
                        },
                        "recipientAddress": {
                          "addressLine1": "123 Main Street",
                          "city": "Example City",
                          "country": "US",
                          "postalCode": "12345",
                          "region": "California"
                        },
                        "siteId": "aB0CdEFGHIjK",
                        "statusHistory": [
                          {
                            "statusUpdatedTo": "EXPIRED",
                            "statusUpdatedByFullName": "SYSTEM SYSTEM",
                            "statusUpdatedByEmail": "SYSTEM",
                            "statusUpdatedOn": "2026-10-10T00:04:24Z"
                          }
                        ],
                        "subtotal": 400,
                        "subtotalDisplay": "$400.00",
                        "subtotalInPayoutCurrency": 400,
                        "subtotalInPayoutCurrencyDisplay": "$400.00",
                        "tags": [
                          {
                            "key": "tag-key",
                            "value": "Tag Value"
                          }
                        ],
                        "tax": 0,
                        "taxRate": 0,
                        "taxType": "TAX",
                        "total": 360,
                        "totalDisplay": "$360.00",
                        "totalInPayoutCurrency": 360,
                        "totalInPayoutCurrencyDisplay": "$360.00",
                        "updated": "2026-10-10T00:04:24Z",
                        "taxId": "BE09999999XX",
                        "source": "MANAGER",
                        "sourceIP": "198.51.100.45",
                        "orderReference": "AB1234567-8910-11121",
                        "isGrossTax": false,
                        "invoiceId": "AB12CDE35FGHIJKLMN6OPQRSTUV"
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
        let expectedResponse = ListAllQuotesResponse(
            embedded: Optional(ListAllQuotesResponseEmbedded(
                quotes: Optional([
                    ListAllQuotesResponseEmbeddedQuotesItem(
                        id: Optional("AB1CD23EFG45H6IJKLMNOPQ78R9S"),
                        buyerGenerated: Optional(false),
                        copyNotesToInvoice: Optional(false),
                        coupon: Optional(Nullable<String>.value("TENOFF")),
                        created: Optional(try! Date("2026-09-09T14:51:34Z", strategy: .iso8601)),
                        createdBy: Optional(ListAllQuotesResponseEmbeddedQuotesItemCreatedBy(
                            company: Optional("Example Company"),
                            email: Optional("jane.doe@example.com"),
                            first: Optional("Jane"),
                            last: Optional("Doe"),
                            phone: Optional(Nullable<String>.value("5555551234")),
                            userId: Optional(Nullable<String>.value("abCDEFGHijkLmNOpQr_S"))
                        )),
                        currency: Optional("USD"),
                        discount: Optional(40),
                        discountDisplay: Optional("$40.00"),
                        discountInPayoutCurrency: Optional(40),
                        discountInPayoutCurrencyDisplay: Optional("$40.00"),
                        expires: Optional(try! Date("2026-10-09T14:51:34Z", strategy: .iso8601)),
                        expirationDateDays: Optional(30),
                        items: Optional([
                            ListAllQuotesResponseEmbeddedQuotesItemItemsItem(
                                product: Optional("add-on-subscription"),
                                attributes: Optional(Nullable<[String: Nullable<String>]>.value([
                                    "licenseType": Nullable<String>.value("pro"), 
                                    "seats": Nullable<String>.value("5")
                                ])),
                                customPrice: Optional(false),
                                display: Optional("Add-on Subscription"),
                                period: Optional(Nullable<String>.value("Monthly")),
                                quantity: Optional(2),
                                renewIntoProducts: Optional([
                                    ListAllQuotesResponseEmbeddedQuotesItemItemsItemRenewIntoProductsItem(
                                        renewIntoProductId: Optional("DG4UH337PVYDC33XEP3ZH3JHD"),
                                        renewIntoPath: Optional("video-subscription"),
                                        renewIntoPrice: Optional(9.99),
                                        renewIntoPeriod: Optional("Weekly"),
                                        renewIntoLevel: Optional(1),
                                        renewIntoIntervalCount: Optional("2"),
                                        renewIntoUpcomingProduct: Optional("audio-subscription")
                                    )
                                ]),
                                taxes: Optional([
                                    ListAllQuotesResponseEmbeddedQuotesItemItemsItemTaxesItem(
                                        taxValue: Optional(0),
                                        totalTaxable: Optional(360)
                                    )
                                ]),
                                subscription: Optional(true),
                                unitTrialPrice: Optional(0),
                                unitCouponDiscount: Optional(0),
                                unitCouponDiscountDisplay: Optional("$0.00"),
                                unitCouponDiscountInPayoutCurrency: Optional(0),
                                unitCouponDiscountInPayoutCurrencyDisplay: Optional("$0.00"),
                                unitDiscount: Optional(20),
                                unitDiscountWithoutTax: Optional(20),
                                unitDiscountDisplay: Optional("$20.00"),
                                unitDiscountInPayoutCurrency: Optional(20),
                                unitDiscountInPayoutCurrencyDisplay: Optional("$20.00"),
                                unitListPrice: Optional(200),
                                unitListPriceDisplay: Optional("$200.00"),
                                unitListPriceInPayoutCurrency: Optional(200),
                                unitListPriceInPayoutCurrencyDisplay: Optional("$200.00"),
                                unitPrice: Optional(180),
                                unitPriceDisplay: Optional("$180.00"),
                                unitPriceInPayoutCurrency: Optional(180),
                                unitPriceInPayoutCurrencyDisplay: Optional("$180.00"),
                                unitPriceWithoutTax: Optional(180),
                                unitPriceWithoutTaxDisplay: Optional("$180.00"),
                                unitListPriceWithoutTax: Optional(200),
                                unitListPriceWithoutTaxDisplay: Optional("$200.00"),
                                taxMode: Optional("NET"),
                                priceDetail: Optional(ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetail(
                                    path: Optional("add-on-subscription"),
                                    quantity: Optional(2),
                                    plans: Optional([
                                        ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItem(
                                            path: Optional("add-on-subscription"),
                                            interval: Optional("month"),
                                            intervalLength: Optional(1),
                                            prices: Optional([
                                                ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItem(
                                                    path: Optional("add-on-subscription"),
                                                    showUnitListPrice: Optional(200),
                                                    showUnitNetPrice: Optional(180),
                                                    showExtendedNetPrice: Optional(360),
                                                    showExtendedListPrice: Optional(400),
                                                    showUnitDiscountAmount: Optional(20),
                                                    showExtendedDiscountAmount: Optional(40),
                                                    showExtendedTaxes: Optional(0),
                                                    showTaxPercent: Optional(0),
                                                    subscriptionUnitListPrice: Optional(200),
                                                    subscriptionExtendedNetPrice: Optional(360),
                                                    subscriptionUnitDiscountAmount: Optional(20),
                                                    subscriptionTaxMode: Optional("NET"),
                                                    unitListPrice: Optional(200),
                                                    unitNetPrice: Optional(180),
                                                    unitDiscountAmount: Optional(20),
                                                    extendedListPrice: Optional(400),
                                                    extendedNetPrice: Optional(360),
                                                    extendedDiscountAmount: Optional(40),
                                                    withTaxUnitListPrice: Optional(200),
                                                    withTaxUnitNetPrice: Optional(180),
                                                    withTaxUnitDiscountAmount: Optional(20),
                                                    withTaxExtendedListPrice: Optional(400),
                                                    withTaxExtendedNetPrice: Optional(360),
                                                    withTaxExtendedDiscountAmount: Optional(40),
                                                    withoutTaxUnitListPrice: Optional(200),
                                                    withoutTaxUnitNetPrice: Optional(180),
                                                    withoutTaxUnitDiscountAmount: Optional(20),
                                                    withoutTaxExtendedListPrice: Optional(400),
                                                    withoutTaxExtendedNetPrice: Optional(360),
                                                    withoutTaxExtendedDiscountAmount: Optional(40),
                                                    discountPercent: Optional(10),
                                                    withTaxUnitProductDiscount: Optional(20),
                                                    withTaxExtendedProductDiscount: Optional(40),
                                                    withoutTaxUnitProductDiscount: Optional(20),
                                                    withoutTaxExtendedProductDiscount: Optional(40),
                                                    productDiscountPercent: Optional(0),
                                                    roundedWithoutTaxUnitNetPrice: Optional(180),
                                                    roundedWithoutTaxExtendedNetPrice: Optional(360),
                                                    roundedExtendedTaxes: Optional(0),
                                                    roundedWithTaxExtendedNetPrice: Optional(360),
                                                    unitTaxes: Optional(0),
                                                    extendedTaxes: Optional(0),
                                                    taxPercent: Optional(0),
                                                    sourceListPrice: Optional(200),
                                                    sourceCurrency: Optional("USD"),
                                                    lineNumber: Optional("LNNS3BGRMB65JEK1FF3N9W9FEEKC"),
                                                    withholdingAmount: Optional(0),
                                                    withholdingAmountUsd: Optional(0),
                                                    rules: Optional([
                                                        ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemRulesItem(
                                                            name: Optional("DetermineCurrencyCode"),
                                                            reason: Optional("Input currency"),
                                                            outputCurrency: Optional(Nullable<String>.value("USD")),
                                                            trial: Optional(Nullable<String>.value("false")),
                                                            endPrice: Optional(Nullable<String>.value("$200.00 USD")),
                                                            priceModel: Optional(Nullable<String>.value("PER_UNIT")),
                                                            description: Optional(Nullable<String>.value("Load price")),
                                                            operation: Optional(Nullable<String>.value("+ 0.0000")),
                                                            taxMode: Optional(Nullable<String>.value("NET")),
                                                            taxRate: Optional(Nullable<String>.value("0.0000")),
                                                            taxExempt: Optional(Nullable<String>.value("false")),
                                                            unitPrice: Optional(Nullable<String>.value("180.0000")),
                                                            quantity: Optional(Nullable<String>.value("2"))
                                                        )
                                                    ]),
                                                    effectiveTaxMode: Optional("NET"),
                                                    dateLimitsEnabled: Optional(false),
                                                    discountTiers: Optional([
                                                        ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem(
                                                            min: Optional(1),
                                                            withTaxUnitNetPrice: Optional(180),
                                                            withoutTaxUnitNetPrice: Optional(180),
                                                            withoutTaxUnitDiscountAmount: Optional(20),
                                                            withTaxUnitDiscountAmount: Optional(20),
                                                            discountPercent: Optional(10),
                                                            type: Optional("VOLUME_PERCENT_OFF")
                                                        )
                                                    ]),
                                                    discounts: Optional([
                                                        DiscountApplied(
                                                            discountType: Optional("VOLUME_PERCENT_OFF"),
                                                            discountDuration: Optional(5),
                                                            discountPath: Optional("add-on-subscription"),
                                                            discountUnitAmount: Optional(20),
                                                            discountPercent: Optional(10)
                                                        )
                                                    ]),
                                                    withTaxStoreCurrencyExtendedNetPrice: Optional(360),
                                                    withTaxUsdExtendedNetPrice: Optional(360),
                                                    taxCode: Optional("DV021010"),
                                                    taxFormat: Optional("DIGITAL_ONLY"),
                                                    pricingPlanRenew: Optional("auto"),
                                                    customPrice: Optional(false),
                                                    paidTrial: Optional(false),
                                                    paymentRequired: Optional(true),
                                                    reactivationEnabled: Optional(false),
                                                    reactivationExpirationDays: Optional(0),
                                                    taxExemptedUnitAmount: Optional(0),
                                                    taxExemptedExtendedAmount: Optional(0),
                                                    withoutTaxExemptionUnitNetPrice: Optional(180),
                                                    withoutTaxExemptionUnitListPrice: Optional(200),
                                                    quantity: Optional(2),
                                                    discountPath: Optional("add-on-subscription")
                                                )
                                            ])
                                        )
                                    ])
                                )),
                                quantityBehavior: Optional("allow"),
                                quantityDefault: Optional(1),
                                discountDuration: Optional(5),
                                cancellationChoice: Optional("AFTER_LAST_NOTIFICATION"),
                                startNewTerm: Optional(false),
                                subscriptionCancelDisabled: Optional(false),
                                notifications: Optional([
                                    ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItem(
                                        notificationType: Optional("TRIAL_CONVERSION_REMINDER"),
                                        enabled: Optional(false),
                                        intervals: Optional([
                                            ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItemIntervalsItem(
                                                intervalUnit: Optional("day"),
                                                intervalLength: Optional(3)
                                            )
                                        ]),
                                        firstIntervalUnit: Optional("day"),
                                        firstIntervalLength: Optional(3)
                                    )
                                ]),
                                productDescriptions: Optional(ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptions(
                                    display: Optional(ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsDisplay(
                                        en: Optional("Add-on Subscription")
                                    )),
                                    summary: Optional(ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsSummary(
                                        en: Optional("This is my product summary")
                                    ))
                                ))
                            )
                        ]),
                        name: Optional("Name of the quote"),
                        netTermsDays: Optional(30),
                        quoteUrl: Optional("https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S"),
                        recipient: Optional(ListAllQuotesResponseEmbeddedQuotesItemRecipient(
                            company: Optional(Nullable<String>.value("Example Company")),
                            email: Optional("jane.doe@example.com"),
                            first: Optional("Jane"),
                            last: Optional("Doe"),
                            phone: Optional("5555551234")
                        )),
                        recipientAddress: Optional(ListAllQuotesResponseEmbeddedQuotesItemRecipientAddress(
                            addressLine1: Optional("123 Main Street"),
                            city: Optional("Example City"),
                            country: Optional("US"),
                            postalCode: Optional("12345"),
                            region: Optional("California")
                        )),
                        siteId: Optional("aB0CdEFGHIjK"),
                        statusHistory: Optional([
                            ListAllQuotesResponseEmbeddedQuotesItemStatusHistoryItem(
                                statusUpdatedTo: Optional("EXPIRED"),
                                statusUpdatedByFullName: Optional("SYSTEM SYSTEM"),
                                statusUpdatedByEmail: Optional("SYSTEM"),
                                statusUpdatedOn: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601))
                            )
                        ]),
                        subtotal: Optional(400),
                        subtotalDisplay: Optional("$400.00"),
                        subtotalInPayoutCurrency: Optional(400),
                        subtotalInPayoutCurrencyDisplay: Optional("$400.00"),
                        tags: Optional([
                            ListAllQuotesResponseEmbeddedQuotesItemTagsItem(
                                key: Optional("tag-key"),
                                value: Optional("Tag Value")
                            )
                        ]),
                        tax: Optional(0),
                        taxRate: Optional(0),
                        taxType: Optional("TAX"),
                        total: Optional(360),
                        totalDisplay: Optional("$360.00"),
                        totalInPayoutCurrency: Optional(360),
                        totalInPayoutCurrencyDisplay: Optional("$360.00"),
                        updated: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601)),
                        taxId: Optional(Nullable<String>.value("BE09999999XX")),
                        source: Optional("MANAGER"),
                        sourceIp: Optional(Nullable<String>.value("198.51.100.45")),
                        orderReference: Optional(Nullable<String>.value("AB1234567-8910-11121")),
                        isGrossTax: Optional(false),
                        invoiceId: Optional(Nullable<String>.value("AB12CDE35FGHIJKLMN6OPQRSTUV"))
                    )
                ])
            ))
        )
        let response = try await client.quotes.list(
            createdEmail: "jane.doe@example.com",
            onlyQuoteId: true,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "AB1CD23EFG45H6IJKLMNOPQ78R9S",
                  "buyerGenerated": false,
                  "copyNotesToInvoice": false,
                  "coupon": "TENOFF",
                  "created": "2026-09-09T14:51:34Z",
                  "createdBy": {
                    "company": "Example Company",
                    "email": "jane.doe@example.com",
                    "first": "Jane",
                    "last": "Doe",
                    "phone": "5555551234",
                    "userId": "abCDEFGHijkLmNOpQr_S"
                  },
                  "currency": "USD",
                  "discount": 40,
                  "discountDisplay": "$40.00",
                  "discountInPayoutCurrency": 40,
                  "discountInPayoutCurrencyDisplay": "$40.00",
                  "expires": "2026-10-09T14:51:34Z",
                  "expirationDateDays": 30,
                  "fulfillmentTerm": "ON_PAYMENT",
                  "items": [
                    {
                      "product": "add-on-subscription",
                      "attributes": {
                        "licenseType": "pro",
                        "seats": "5"
                      },
                      "customPrice": false,
                      "display": "Add-on Subscription",
                      "image": "image",
                      "intervalCount": "intervalCount",
                      "period": "Monthly",
                      "periodDays": "periodDays",
                      "quantity": 2,
                      "renewIntoProducts": [
                        {
                          "renewIntoProductId": "DG4UH337PVYDC33XEP3ZH3JHD",
                          "renewIntoPath": "video-subscription",
                          "renewIntoPrice": 9.99,
                          "renewIntoPeriod": "Weekly",
                          "renewIntoLevel": 1,
                          "renewIntoIntervalCount": "2",
                          "renewIntoUpcomingProduct": "audio-subscription"
                        }
                      ],
                      "taxes": [
                        {
                          "taxValue": 0,
                          "totalTaxable": 360
                        }
                      ],
                      "trialDays": 1,
                      "subscription": true,
                      "unitTrialPrice": 0,
                      "trialPriceWithoutTax": 1.1,
                      "trialExtendedPrice": 1.1,
                      "trialExtendedPriceWithoutTax": 1.1,
                      "trialUnitTax": 1.1,
                      "trialExtendedTax": 1.1,
                      "driver": "driver",
                      "type": "type",
                      "unitCouponDiscount": 0,
                      "unitCouponDiscountDisplay": "$0.00",
                      "unitCouponDiscountInPayoutCurrency": 0,
                      "unitCouponDiscountInPayoutCurrencyDisplay": "$0.00",
                      "unitDiscount": 20,
                      "unitDiscountWithoutTax": 20,
                      "unitDiscountDisplay": "$20.00",
                      "unitDiscountInPayoutCurrency": 20,
                      "unitDiscountInPayoutCurrencyDisplay": "$20.00",
                      "unitListPrice": 200,
                      "unitListPriceDisplay": "$200.00",
                      "unitListPriceInPayoutCurrency": 200,
                      "unitListPriceInPayoutCurrencyDisplay": "$200.00",
                      "unitPrice": 180,
                      "unitPriceDisplay": "$180.00",
                      "unitPriceInPayoutCurrency": 180,
                      "unitPriceInPayoutCurrencyDisplay": "$180.00",
                      "unitPriceWithoutTax": 180,
                      "unitPriceWithoutTaxDisplay": "$180.00",
                      "unitListPriceWithoutTax": 200,
                      "unitListPriceWithoutTaxDisplay": "$200.00",
                      "grossModeOption": "grossModeOption",
                      "taxMode": "NET",
                      "priceDetail": {
                        "path": "add-on-subscription",
                        "quantity": 2,
                        "plans": [
                          {
                            "path": "add-on-subscription",
                            "interval": "month",
                            "intervalLength": 1,
                            "prices": [
                              {
                                "path": "add-on-subscription",
                                "showUnitListPrice": 200,
                                "showUnitNetPrice": 180,
                                "showExtendedNetPrice": 360,
                                "showExtendedListPrice": 400,
                                "showUnitDiscountAmount": 20,
                                "showExtendedDiscountAmount": 40,
                                "showExtendedTaxes": 0,
                                "showTaxPercent": 0,
                                "subscriptionUnitListPrice": 200,
                                "subscriptionExtendedNetPrice": 360,
                                "subscriptionUnitDiscountAmount": 20,
                                "subscriptionTaxMode": "NET",
                                "unitListPrice": 200,
                                "unitNetPrice": 180,
                                "unitDiscountAmount": 20,
                                "extendedListPrice": 400,
                                "extendedNetPrice": 360,
                                "extendedDiscountAmount": 40,
                                "withTaxUnitListPrice": 200,
                                "withTaxUnitNetPrice": 180,
                                "withTaxUnitDiscountAmount": 20,
                                "withTaxExtendedListPrice": 400,
                                "withTaxExtendedNetPrice": 360,
                                "withTaxExtendedDiscountAmount": 40,
                                "withoutTaxUnitListPrice": 200,
                                "withoutTaxUnitNetPrice": 180,
                                "withoutTaxUnitDiscountAmount": 20,
                                "withoutTaxExtendedListPrice": 400,
                                "withoutTaxExtendedNetPrice": 360,
                                "withoutTaxExtendedDiscountAmount": 40,
                                "discountPercent": 10,
                                "withTaxUnitProductDiscount": 20,
                                "withTaxExtendedProductDiscount": 40,
                                "withoutTaxUnitProductDiscount": 20,
                                "withoutTaxExtendedProductDiscount": 40,
                                "productDiscountPercent": 0,
                                "roundedWithoutTaxUnitNetPrice": 180,
                                "roundedWithoutTaxExtendedNetPrice": 360,
                                "roundedExtendedTaxes": 0,
                                "roundedWithTaxExtendedNetPrice": 360,
                                "unitTaxes": 0,
                                "extendedTaxes": 0,
                                "taxPercent": 0,
                                "sourceListPrice": 200,
                                "sourceCurrency": "USD",
                                "lineNumber": "LNNS3BGRMB65JEK1FF3N9W9FEEKC",
                                "withholdingAmount": 0,
                                "withholdingAmountUSD": 0,
                                "rules": [
                                  {
                                    "name": "DetermineCurrencyCode",
                                    "reason": "Input currency",
                                    "outputCurrency": "USD",
                                    "trial": "false",
                                    "endPrice": "$200.00 USD",
                                    "priceModel": "PER_UNIT",
                                    "description": "Load price",
                                    "operation": "+ 0.0000",
                                    "taxMode": "NET",
                                    "taxRate": "0.0000",
                                    "taxExempt": "false",
                                    "unitPrice": "180.0000",
                                    "quantity": "2"
                                  }
                                ],
                                "effectiveTaxMode": "NET",
                                "dateLimitsEnabled": false,
                                "discountTiers": [
                                  {
                                    "min": 1,
                                    "withTaxUnitNetPrice": 180,
                                    "withoutTaxUnitNetPrice": 180,
                                    "withoutTaxUnitDiscountAmount": 20,
                                    "withTaxUnitDiscountAmount": 20,
                                    "discountPercent": 10,
                                    "type": "VOLUME_PERCENT_OFF"
                                  }
                                ],
                                "discounts": [
                                  {
                                    "discountType": "VOLUME_PERCENT_OFF",
                                    "discountDuration": 5,
                                    "discountPath": "add-on-subscription",
                                    "discountUnitAmount": 20,
                                    "discountPercent": 10
                                  }
                                ],
                                "withTaxStoreCurrencyExtendedNetPrice": 360,
                                "withTaxUSDExtendedNetPrice": 360,
                                "taxCode": "DV021010",
                                "taxFormat": "DIGITAL_ONLY",
                                "pricingPlanRenew": "auto",
                                "customPrice": false,
                                "paidTrial": false,
                                "paymentRequired": true,
                                "reactivationEnabled": false,
                                "reactivationExpirationDays": 0,
                                "taxExemptedUnitAmount": 0,
                                "taxExemptedExtendedAmount": 0,
                                "withoutTaxExemptionUnitNetPrice": 180,
                                "withoutTaxExemptionUnitListPrice": 200,
                                "quantity": 2,
                                "discountPath": "add-on-subscription"
                              }
                            ]
                          }
                        ]
                      },
                      "quantityBehavior": "allow",
                      "quantityDefault": 1,
                      "discountDuration": 5,
                      "cancellationChoice": "AFTER_LAST_NOTIFICATION",
                      "startNewTerm": false,
                      "subscriptionCancelDisabled": false,
                      "notifications": [
                        {
                          "notificationType": "TRIAL_CONVERSION_REMINDER",
                          "enabled": false,
                          "intervals": [
                            {
                              "intervalUnit": "day",
                              "intervalLength": 3
                            }
                          ],
                          "firstIntervalUnit": "day",
                          "firstIntervalLength": 3
                        }
                      ],
                      "productDescriptions": {
                        "display": {
                          "en": "Add-on Subscription"
                        },
                        "summary": {
                          "en": "This is my product summary"
                        }
                      }
                    }
                  ],
                  "name": "Name of the quote",
                  "notes": "notes",
                  "netTermsDays": 30,
                  "quoteUrl": "https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S",
                  "recipient": {
                    "company": "Example Company",
                    "email": "jane.doe@example.com",
                    "first": "Jane",
                    "last": "Doe",
                    "phone": "5555551234",
                    "userId": "userId"
                  },
                  "recipientAddress": {
                    "addressLine1": "123 Main Street",
                    "addressLine2": "addressLine2",
                    "city": "Example City",
                    "country": "US",
                    "postalCode": "12345",
                    "region": "California"
                  },
                  "siteId": "aB0CdEFGHIjK",
                  "status": "OPEN",
                  "statusHistory": [
                    {
                      "statusUpdatedTo": "EXPIRED",
                      "statusUpdatedByFullName": "SYSTEM SYSTEM",
                      "statusUpdatedByEmail": "SYSTEM",
                      "statusUpdatedOn": "2026-10-10T00:04:24Z"
                    }
                  ],
                  "subtotal": 400,
                  "subtotalDisplay": "$400.00",
                  "subtotalInPayoutCurrency": 400,
                  "subtotalInPayoutCurrencyDisplay": "$400.00",
                  "tags": [
                    {
                      "key": "tag-key",
                      "value": "Tag Value"
                    }
                  ],
                  "tax": 0,
                  "taxRate": 0,
                  "taxType": "TAX",
                  "total": 360,
                  "totalDisplay": "$360.00",
                  "totalInPayoutCurrency": 360,
                  "totalInPayoutCurrencyDisplay": "$360.00",
                  "updated": "2026-10-10T00:04:24Z",
                  "taxId": "BE09999999XX",
                  "source": "MANAGER",
                  "sourceIP": "198.51.100.45",
                  "orderReference": "AB1234567-8910-11121",
                  "isGrossTax": false,
                  "invoiceId": "AB12CDE35FGHIJKLMN6OPQRSTUV"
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
        let expectedResponse = Quote(
            id: Optional("AB1CD23EFG45H6IJKLMNOPQ78R9S"),
            buyerGenerated: Optional(false),
            copyNotesToInvoice: Optional(false),
            coupon: Optional(Nullable<String>.value("TENOFF")),
            created: Optional(try! Date("2026-09-09T14:51:34Z", strategy: .iso8601)),
            createdBy: Optional(QuoteCreatedBy(
                company: Optional("Example Company"),
                email: Optional("jane.doe@example.com"),
                first: Optional("Jane"),
                last: Optional("Doe"),
                phone: Optional(Nullable<String>.value("5555551234")),
                userId: Optional(Nullable<String>.value("abCDEFGHijkLmNOpQr_S"))
            )),
            currency: Optional("USD"),
            discount: Optional(40),
            discountDisplay: Optional("$40.00"),
            discountInPayoutCurrency: Optional(40),
            discountInPayoutCurrencyDisplay: Optional("$40.00"),
            expires: Optional(try! Date("2026-10-09T14:51:34Z", strategy: .iso8601)),
            expirationDateDays: Optional(30),
            fulfillmentTerm: Optional(QuoteFulfillmentTerm.onPayment),
            items: Optional([
                QuoteItemsItem(
                    product: Optional("add-on-subscription"),
                    attributes: Optional(Nullable<[String: Nullable<String>]>.value([
                        "licenseType": Nullable<String>.value("pro"), 
                        "seats": Nullable<String>.value("5")
                    ])),
                    customPrice: Optional(false),
                    display: Optional("Add-on Subscription"),
                    image: Optional(Nullable<String>.value("image")),
                    intervalCount: Optional(Nullable<String>.value("intervalCount")),
                    period: Optional(Nullable<String>.value("Monthly")),
                    periodDays: Optional(Nullable<String>.value("periodDays")),
                    quantity: Optional(2),
                    renewIntoProducts: Optional([
                        QuoteItemsItemRenewIntoProductsItem(
                            renewIntoProductId: Optional("DG4UH337PVYDC33XEP3ZH3JHD"),
                            renewIntoPath: Optional("video-subscription"),
                            renewIntoPrice: Optional(9.99),
                            renewIntoPeriod: Optional("Weekly"),
                            renewIntoLevel: Optional(1),
                            renewIntoIntervalCount: Optional("2"),
                            renewIntoUpcomingProduct: Optional("audio-subscription")
                        )
                    ]),
                    taxes: Optional([
                        QuoteItemsItemTaxesItem(
                            taxValue: Optional(0),
                            totalTaxable: Optional(360)
                        )
                    ]),
                    trialDays: Optional(Nullable<Int>.value(1)),
                    subscription: Optional(true),
                    unitTrialPrice: Optional(0),
                    trialPriceWithoutTax: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedPrice: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedPriceWithoutTax: Optional(Nullable<Double>.value(1.1)),
                    trialUnitTax: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedTax: Optional(Nullable<Double>.value(1.1)),
                    driver: Optional(Nullable<String>.value("driver")),
                    type: Optional(Nullable<String>.value("type")),
                    unitCouponDiscount: Optional(0),
                    unitCouponDiscountDisplay: Optional("$0.00"),
                    unitCouponDiscountInPayoutCurrency: Optional(0),
                    unitCouponDiscountInPayoutCurrencyDisplay: Optional("$0.00"),
                    unitDiscount: Optional(20),
                    unitDiscountWithoutTax: Optional(20),
                    unitDiscountDisplay: Optional("$20.00"),
                    unitDiscountInPayoutCurrency: Optional(20),
                    unitDiscountInPayoutCurrencyDisplay: Optional("$20.00"),
                    unitListPrice: Optional(200),
                    unitListPriceDisplay: Optional("$200.00"),
                    unitListPriceInPayoutCurrency: Optional(200),
                    unitListPriceInPayoutCurrencyDisplay: Optional("$200.00"),
                    unitPrice: Optional(180),
                    unitPriceDisplay: Optional("$180.00"),
                    unitPriceInPayoutCurrency: Optional(180),
                    unitPriceInPayoutCurrencyDisplay: Optional("$180.00"),
                    unitPriceWithoutTax: Optional(180),
                    unitPriceWithoutTaxDisplay: Optional("$180.00"),
                    unitListPriceWithoutTax: Optional(200),
                    unitListPriceWithoutTaxDisplay: Optional("$200.00"),
                    grossModeOption: Optional(Nullable<String>.value("grossModeOption")),
                    taxMode: Optional("NET"),
                    priceDetail: Optional(QuoteItemsItemPriceDetail(
                        path: Optional("add-on-subscription"),
                        quantity: Optional(2),
                        plans: Optional([
                            QuoteItemsItemPriceDetailPlansItem(
                                path: Optional("add-on-subscription"),
                                interval: Optional("month"),
                                intervalLength: Optional(1),
                                prices: Optional([
                                    QuoteItemsItemPriceDetailPlansItemPricesItem(
                                        path: Optional("add-on-subscription"),
                                        showUnitListPrice: Optional(200),
                                        showUnitNetPrice: Optional(180),
                                        showExtendedNetPrice: Optional(360),
                                        showExtendedListPrice: Optional(400),
                                        showUnitDiscountAmount: Optional(20),
                                        showExtendedDiscountAmount: Optional(40),
                                        showExtendedTaxes: Optional(0),
                                        showTaxPercent: Optional(0),
                                        subscriptionUnitListPrice: Optional(200),
                                        subscriptionExtendedNetPrice: Optional(360),
                                        subscriptionUnitDiscountAmount: Optional(20),
                                        subscriptionTaxMode: Optional("NET"),
                                        unitListPrice: Optional(200),
                                        unitNetPrice: Optional(180),
                                        unitDiscountAmount: Optional(20),
                                        extendedListPrice: Optional(400),
                                        extendedNetPrice: Optional(360),
                                        extendedDiscountAmount: Optional(40),
                                        withTaxUnitListPrice: Optional(200),
                                        withTaxUnitNetPrice: Optional(180),
                                        withTaxUnitDiscountAmount: Optional(20),
                                        withTaxExtendedListPrice: Optional(400),
                                        withTaxExtendedNetPrice: Optional(360),
                                        withTaxExtendedDiscountAmount: Optional(40),
                                        withoutTaxUnitListPrice: Optional(200),
                                        withoutTaxUnitNetPrice: Optional(180),
                                        withoutTaxUnitDiscountAmount: Optional(20),
                                        withoutTaxExtendedListPrice: Optional(400),
                                        withoutTaxExtendedNetPrice: Optional(360),
                                        withoutTaxExtendedDiscountAmount: Optional(40),
                                        discountPercent: Optional(10),
                                        withTaxUnitProductDiscount: Optional(20),
                                        withTaxExtendedProductDiscount: Optional(40),
                                        withoutTaxUnitProductDiscount: Optional(20),
                                        withoutTaxExtendedProductDiscount: Optional(40),
                                        productDiscountPercent: Optional(0),
                                        roundedWithoutTaxUnitNetPrice: Optional(180),
                                        roundedWithoutTaxExtendedNetPrice: Optional(360),
                                        roundedExtendedTaxes: Optional(0),
                                        roundedWithTaxExtendedNetPrice: Optional(360),
                                        unitTaxes: Optional(0),
                                        extendedTaxes: Optional(0),
                                        taxPercent: Optional(0),
                                        sourceListPrice: Optional(200),
                                        sourceCurrency: Optional("USD"),
                                        lineNumber: Optional("LNNS3BGRMB65JEK1FF3N9W9FEEKC"),
                                        withholdingAmount: Optional(0),
                                        withholdingAmountUsd: Optional(0),
                                        rules: Optional([
                                            QuoteItemsItemPriceDetailPlansItemPricesItemRulesItem(
                                                name: Optional("DetermineCurrencyCode"),
                                                reason: Optional("Input currency"),
                                                outputCurrency: Optional(Nullable<String>.value("USD")),
                                                trial: Optional(Nullable<String>.value("false")),
                                                endPrice: Optional(Nullable<String>.value("$200.00 USD")),
                                                priceModel: Optional(Nullable<String>.value("PER_UNIT")),
                                                description: Optional(Nullable<String>.value("Load price")),
                                                operation: Optional(Nullable<String>.value("+ 0.0000")),
                                                taxMode: Optional(Nullable<String>.value("NET")),
                                                taxRate: Optional(Nullable<String>.value("0.0000")),
                                                taxExempt: Optional(Nullable<String>.value("false")),
                                                unitPrice: Optional(Nullable<String>.value("180.0000")),
                                                quantity: Optional(Nullable<String>.value("2"))
                                            )
                                        ]),
                                        effectiveTaxMode: Optional("NET"),
                                        dateLimitsEnabled: Optional(false),
                                        discountTiers: Optional([
                                            QuoteItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem(
                                                min: Optional(1),
                                                withTaxUnitNetPrice: Optional(180),
                                                withoutTaxUnitNetPrice: Optional(180),
                                                withoutTaxUnitDiscountAmount: Optional(20),
                                                withTaxUnitDiscountAmount: Optional(20),
                                                discountPercent: Optional(10),
                                                type: Optional("VOLUME_PERCENT_OFF")
                                            )
                                        ]),
                                        discounts: Optional([
                                            DiscountApplied(
                                                discountType: Optional("VOLUME_PERCENT_OFF"),
                                                discountDuration: Optional(5),
                                                discountPath: Optional("add-on-subscription"),
                                                discountUnitAmount: Optional(20),
                                                discountPercent: Optional(10)
                                            )
                                        ]),
                                        withTaxStoreCurrencyExtendedNetPrice: Optional(360),
                                        withTaxUsdExtendedNetPrice: Optional(360),
                                        taxCode: Optional("DV021010"),
                                        taxFormat: Optional("DIGITAL_ONLY"),
                                        pricingPlanRenew: Optional("auto"),
                                        customPrice: Optional(false),
                                        paidTrial: Optional(false),
                                        paymentRequired: Optional(true),
                                        reactivationEnabled: Optional(false),
                                        reactivationExpirationDays: Optional(0),
                                        taxExemptedUnitAmount: Optional(0),
                                        taxExemptedExtendedAmount: Optional(0),
                                        withoutTaxExemptionUnitNetPrice: Optional(180),
                                        withoutTaxExemptionUnitListPrice: Optional(200),
                                        quantity: Optional(2),
                                        discountPath: Optional("add-on-subscription")
                                    )
                                ])
                            )
                        ])
                    )),
                    quantityBehavior: Optional("allow"),
                    quantityDefault: Optional(1),
                    discountDuration: Optional(5),
                    cancellationChoice: Optional("AFTER_LAST_NOTIFICATION"),
                    startNewTerm: Optional(false),
                    subscriptionCancelDisabled: Optional(false),
                    notifications: Optional([
                        QuoteItemsItemNotificationsItem(
                            notificationType: Optional("TRIAL_CONVERSION_REMINDER"),
                            enabled: Optional(false),
                            intervals: Optional([
                                QuoteItemsItemNotificationsItemIntervalsItem(
                                    intervalUnit: Optional("day"),
                                    intervalLength: Optional(3)
                                )
                            ]),
                            firstIntervalUnit: Optional("day"),
                            firstIntervalLength: Optional(3)
                        )
                    ]),
                    productDescriptions: Optional(QuoteItemsItemProductDescriptions(
                        display: Optional(QuoteItemsItemProductDescriptionsDisplay(
                            en: Optional("Add-on Subscription")
                        )),
                        summary: Optional(QuoteItemsItemProductDescriptionsSummary(
                            en: Optional("This is my product summary")
                        ))
                    ))
                )
            ]),
            name: Optional("Name of the quote"),
            notes: Optional(Nullable<String>.value("notes")),
            netTermsDays: Optional(30),
            quoteUrl: Optional("https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S"),
            recipient: Optional(QuoteRecipient(
                company: Optional(Nullable<String>.value("Example Company")),
                email: Optional("jane.doe@example.com"),
                first: Optional("Jane"),
                last: Optional("Doe"),
                phone: Optional("5555551234"),
                userId: Optional(Nullable<String>.value("userId"))
            )),
            recipientAddress: Optional(QuoteRecipientAddress(
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional(Nullable<String>.value("addressLine2")),
                city: Optional("Example City"),
                country: Optional("US"),
                postalCode: Optional("12345"),
                region: Optional("California")
            )),
            siteId: Optional("aB0CdEFGHIjK"),
            status: Optional(QuoteStatus.open),
            statusHistory: Optional([
                QuoteStatusHistoryItem(
                    statusUpdatedTo: Optional("EXPIRED"),
                    statusUpdatedByFullName: Optional("SYSTEM SYSTEM"),
                    statusUpdatedByEmail: Optional("SYSTEM"),
                    statusUpdatedOn: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601))
                )
            ]),
            subtotal: Optional(400),
            subtotalDisplay: Optional("$400.00"),
            subtotalInPayoutCurrency: Optional(400),
            subtotalInPayoutCurrencyDisplay: Optional("$400.00"),
            tags: Optional([
                QuoteTagsItem(
                    key: Optional("tag-key"),
                    value: Optional("Tag Value")
                )
            ]),
            tax: Optional(0),
            taxRate: Optional(0),
            taxType: Optional("TAX"),
            total: Optional(360),
            totalDisplay: Optional("$360.00"),
            totalInPayoutCurrency: Optional(360),
            totalInPayoutCurrencyDisplay: Optional("$360.00"),
            updated: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601)),
            taxId: Optional(Nullable<String>.value("BE09999999XX")),
            source: Optional("MANAGER"),
            sourceIp: Optional(Nullable<String>.value("198.51.100.45")),
            orderReference: Optional(Nullable<String>.value("AB1234567-8910-11121")),
            isGrossTax: Optional(false),
            invoiceId: Optional(Nullable<String>.value("AB12CDE35FGHIJKLMN6OPQRSTUV"))
        )
        let response = try await client.quotes.create(
            request: .init(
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
                  "id": "AB1CD23EFG45H6IJKLMNOPQ78R9S",
                  "buyerGenerated": false,
                  "copyNotesToInvoice": false,
                  "coupon": "TENOFF",
                  "created": "2026-09-09T14:51:34Z",
                  "createdBy": {
                    "company": "Example Company",
                    "email": "jane.doe@example.com",
                    "first": "Jane",
                    "last": "Doe",
                    "phone": "5555551234",
                    "userId": "abCDEFGHijkLmNOpQr_S"
                  },
                  "currency": "USD",
                  "discount": 40,
                  "discountDisplay": "$40.00",
                  "discountInPayoutCurrency": 40,
                  "discountInPayoutCurrencyDisplay": "$40.00",
                  "expires": "2026-10-09T14:51:34Z",
                  "expirationDateDays": 30,
                  "fulfillmentTerm": "ON_PAYMENT",
                  "items": [
                    {
                      "product": "add-on-subscription",
                      "attributes": {
                        "licenseType": "pro",
                        "seats": "5"
                      },
                      "customPrice": false,
                      "display": "Add-on Subscription",
                      "image": "image",
                      "intervalCount": "intervalCount",
                      "period": "Monthly",
                      "periodDays": "periodDays",
                      "quantity": 2,
                      "renewIntoProducts": [
                        {
                          "renewIntoProductId": "DG4UH337PVYDC33XEP3ZH3JHD",
                          "renewIntoPath": "video-subscription",
                          "renewIntoPrice": 9.99,
                          "renewIntoPeriod": "Weekly",
                          "renewIntoLevel": 1,
                          "renewIntoIntervalCount": "2",
                          "renewIntoUpcomingProduct": "audio-subscription"
                        }
                      ],
                      "taxes": [
                        {
                          "taxValue": 0,
                          "totalTaxable": 360
                        }
                      ],
                      "trialDays": 1,
                      "subscription": true,
                      "unitTrialPrice": 0,
                      "trialPriceWithoutTax": 1.1,
                      "trialExtendedPrice": 1.1,
                      "trialExtendedPriceWithoutTax": 1.1,
                      "trialUnitTax": 1.1,
                      "trialExtendedTax": 1.1,
                      "driver": "driver",
                      "type": "type",
                      "unitCouponDiscount": 0,
                      "unitCouponDiscountDisplay": "$0.00",
                      "unitCouponDiscountInPayoutCurrency": 0,
                      "unitCouponDiscountInPayoutCurrencyDisplay": "$0.00",
                      "unitDiscount": 20,
                      "unitDiscountWithoutTax": 20,
                      "unitDiscountDisplay": "$20.00",
                      "unitDiscountInPayoutCurrency": 20,
                      "unitDiscountInPayoutCurrencyDisplay": "$20.00",
                      "unitListPrice": 200,
                      "unitListPriceDisplay": "$200.00",
                      "unitListPriceInPayoutCurrency": 200,
                      "unitListPriceInPayoutCurrencyDisplay": "$200.00",
                      "unitPrice": 180,
                      "unitPriceDisplay": "$180.00",
                      "unitPriceInPayoutCurrency": 180,
                      "unitPriceInPayoutCurrencyDisplay": "$180.00",
                      "unitPriceWithoutTax": 180,
                      "unitPriceWithoutTaxDisplay": "$180.00",
                      "unitListPriceWithoutTax": 200,
                      "unitListPriceWithoutTaxDisplay": "$200.00",
                      "grossModeOption": "grossModeOption",
                      "taxMode": "NET",
                      "priceDetail": {
                        "path": "add-on-subscription",
                        "quantity": 2,
                        "plans": [
                          {
                            "path": "add-on-subscription",
                            "interval": "month",
                            "intervalLength": 1,
                            "prices": [
                              {
                                "path": "add-on-subscription",
                                "showUnitListPrice": 200,
                                "showUnitNetPrice": 180,
                                "showExtendedNetPrice": 360,
                                "showExtendedListPrice": 400,
                                "showUnitDiscountAmount": 20,
                                "showExtendedDiscountAmount": 40,
                                "showExtendedTaxes": 0,
                                "showTaxPercent": 0,
                                "subscriptionUnitListPrice": 200,
                                "subscriptionExtendedNetPrice": 360,
                                "subscriptionUnitDiscountAmount": 20,
                                "subscriptionTaxMode": "NET",
                                "unitListPrice": 200,
                                "unitNetPrice": 180,
                                "unitDiscountAmount": 20,
                                "extendedListPrice": 400,
                                "extendedNetPrice": 360,
                                "extendedDiscountAmount": 40,
                                "withTaxUnitListPrice": 200,
                                "withTaxUnitNetPrice": 180,
                                "withTaxUnitDiscountAmount": 20,
                                "withTaxExtendedListPrice": 400,
                                "withTaxExtendedNetPrice": 360,
                                "withTaxExtendedDiscountAmount": 40,
                                "withoutTaxUnitListPrice": 200,
                                "withoutTaxUnitNetPrice": 180,
                                "withoutTaxUnitDiscountAmount": 20,
                                "withoutTaxExtendedListPrice": 400,
                                "withoutTaxExtendedNetPrice": 360,
                                "withoutTaxExtendedDiscountAmount": 40,
                                "discountPercent": 10,
                                "withTaxUnitProductDiscount": 20,
                                "withTaxExtendedProductDiscount": 40,
                                "withoutTaxUnitProductDiscount": 20,
                                "withoutTaxExtendedProductDiscount": 40,
                                "productDiscountPercent": 0,
                                "roundedWithoutTaxUnitNetPrice": 180,
                                "roundedWithoutTaxExtendedNetPrice": 360,
                                "roundedExtendedTaxes": 0,
                                "roundedWithTaxExtendedNetPrice": 360,
                                "unitTaxes": 0,
                                "extendedTaxes": 0,
                                "taxPercent": 0,
                                "sourceListPrice": 200,
                                "sourceCurrency": "USD",
                                "lineNumber": "LNNS3BGRMB65JEK1FF3N9W9FEEKC",
                                "withholdingAmount": 0,
                                "withholdingAmountUSD": 0,
                                "rules": [
                                  {
                                    "name": "DetermineCurrencyCode",
                                    "reason": "Input currency",
                                    "outputCurrency": "USD",
                                    "trial": "false",
                                    "endPrice": "$200.00 USD",
                                    "priceModel": "PER_UNIT",
                                    "description": "Load price",
                                    "operation": "+ 0.0000",
                                    "taxMode": "NET",
                                    "taxRate": "0.0000",
                                    "taxExempt": "false",
                                    "unitPrice": "180.0000",
                                    "quantity": "2"
                                  }
                                ],
                                "effectiveTaxMode": "NET",
                                "dateLimitsEnabled": false,
                                "discountTiers": [
                                  {
                                    "min": 1,
                                    "withTaxUnitNetPrice": 180,
                                    "withoutTaxUnitNetPrice": 180,
                                    "withoutTaxUnitDiscountAmount": 20,
                                    "withTaxUnitDiscountAmount": 20,
                                    "discountPercent": 10,
                                    "type": "VOLUME_PERCENT_OFF"
                                  }
                                ],
                                "discounts": [
                                  {
                                    "discountType": "VOLUME_PERCENT_OFF",
                                    "discountDuration": 5,
                                    "discountPath": "add-on-subscription",
                                    "discountUnitAmount": 20,
                                    "discountPercent": 10
                                  }
                                ],
                                "withTaxStoreCurrencyExtendedNetPrice": 360,
                                "withTaxUSDExtendedNetPrice": 360,
                                "taxCode": "DV021010",
                                "taxFormat": "DIGITAL_ONLY",
                                "pricingPlanRenew": "auto",
                                "customPrice": false,
                                "paidTrial": false,
                                "paymentRequired": true,
                                "reactivationEnabled": false,
                                "reactivationExpirationDays": 0,
                                "taxExemptedUnitAmount": 0,
                                "taxExemptedExtendedAmount": 0,
                                "withoutTaxExemptionUnitNetPrice": 180,
                                "withoutTaxExemptionUnitListPrice": 200,
                                "quantity": 2,
                                "discountPath": "add-on-subscription"
                              }
                            ]
                          }
                        ]
                      },
                      "quantityBehavior": "allow",
                      "quantityDefault": 1,
                      "discountDuration": 5,
                      "cancellationChoice": "AFTER_LAST_NOTIFICATION",
                      "startNewTerm": false,
                      "subscriptionCancelDisabled": false,
                      "notifications": [
                        {
                          "notificationType": "TRIAL_CONVERSION_REMINDER",
                          "enabled": false,
                          "intervals": [
                            {
                              "intervalUnit": "day",
                              "intervalLength": 3
                            }
                          ],
                          "firstIntervalUnit": "day",
                          "firstIntervalLength": 3
                        }
                      ],
                      "productDescriptions": {
                        "display": {
                          "en": "Add-on Subscription"
                        },
                        "summary": {
                          "en": "This is my product summary"
                        }
                      }
                    }
                  ],
                  "name": "Name of the quote",
                  "notes": "notes",
                  "netTermsDays": 30,
                  "quoteUrl": "https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S",
                  "recipient": {
                    "company": "Example Company",
                    "email": "jane.doe@example.com",
                    "first": "Jane",
                    "last": "Doe",
                    "phone": "5555551234",
                    "userId": "userId"
                  },
                  "recipientAddress": {
                    "addressLine1": "123 Main Street",
                    "addressLine2": "addressLine2",
                    "city": "Example City",
                    "country": "US",
                    "postalCode": "12345",
                    "region": "California"
                  },
                  "siteId": "aB0CdEFGHIjK",
                  "status": "OPEN",
                  "statusHistory": [
                    {
                      "statusUpdatedTo": "EXPIRED",
                      "statusUpdatedByFullName": "SYSTEM SYSTEM",
                      "statusUpdatedByEmail": "SYSTEM",
                      "statusUpdatedOn": "2026-10-10T00:04:24Z"
                    }
                  ],
                  "subtotal": 400,
                  "subtotalDisplay": "$400.00",
                  "subtotalInPayoutCurrency": 400,
                  "subtotalInPayoutCurrencyDisplay": "$400.00",
                  "tags": [
                    {
                      "key": "tag-key",
                      "value": "Tag Value"
                    }
                  ],
                  "tax": 0,
                  "taxRate": 0,
                  "taxType": "TAX",
                  "total": 360,
                  "totalDisplay": "$360.00",
                  "totalInPayoutCurrency": 360,
                  "totalInPayoutCurrencyDisplay": "$360.00",
                  "updated": "2026-10-10T00:04:24Z",
                  "taxId": "BE09999999XX",
                  "source": "MANAGER",
                  "sourceIP": "198.51.100.45",
                  "orderReference": "AB1234567-8910-11121",
                  "isGrossTax": false,
                  "invoiceId": "AB12CDE35FGHIJKLMN6OPQRSTUV"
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
        let expectedResponse = Quote(
            id: Optional("AB1CD23EFG45H6IJKLMNOPQ78R9S"),
            buyerGenerated: Optional(false),
            copyNotesToInvoice: Optional(false),
            coupon: Optional(Nullable<String>.value("TENOFF")),
            created: Optional(try! Date("2026-09-09T14:51:34Z", strategy: .iso8601)),
            createdBy: Optional(QuoteCreatedBy(
                company: Optional("Example Company"),
                email: Optional("jane.doe@example.com"),
                first: Optional("Jane"),
                last: Optional("Doe"),
                phone: Optional(Nullable<String>.value("5555551234")),
                userId: Optional(Nullable<String>.value("abCDEFGHijkLmNOpQr_S"))
            )),
            currency: Optional("USD"),
            discount: Optional(40),
            discountDisplay: Optional("$40.00"),
            discountInPayoutCurrency: Optional(40),
            discountInPayoutCurrencyDisplay: Optional("$40.00"),
            expires: Optional(try! Date("2026-10-09T14:51:34Z", strategy: .iso8601)),
            expirationDateDays: Optional(30),
            fulfillmentTerm: Optional(QuoteFulfillmentTerm.onPayment),
            items: Optional([
                QuoteItemsItem(
                    product: Optional("add-on-subscription"),
                    attributes: Optional(Nullable<[String: Nullable<String>]>.value([
                        "licenseType": Nullable<String>.value("pro"), 
                        "seats": Nullable<String>.value("5")
                    ])),
                    customPrice: Optional(false),
                    display: Optional("Add-on Subscription"),
                    image: Optional(Nullable<String>.value("image")),
                    intervalCount: Optional(Nullable<String>.value("intervalCount")),
                    period: Optional(Nullable<String>.value("Monthly")),
                    periodDays: Optional(Nullable<String>.value("periodDays")),
                    quantity: Optional(2),
                    renewIntoProducts: Optional([
                        QuoteItemsItemRenewIntoProductsItem(
                            renewIntoProductId: Optional("DG4UH337PVYDC33XEP3ZH3JHD"),
                            renewIntoPath: Optional("video-subscription"),
                            renewIntoPrice: Optional(9.99),
                            renewIntoPeriod: Optional("Weekly"),
                            renewIntoLevel: Optional(1),
                            renewIntoIntervalCount: Optional("2"),
                            renewIntoUpcomingProduct: Optional("audio-subscription")
                        )
                    ]),
                    taxes: Optional([
                        QuoteItemsItemTaxesItem(
                            taxValue: Optional(0),
                            totalTaxable: Optional(360)
                        )
                    ]),
                    trialDays: Optional(Nullable<Int>.value(1)),
                    subscription: Optional(true),
                    unitTrialPrice: Optional(0),
                    trialPriceWithoutTax: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedPrice: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedPriceWithoutTax: Optional(Nullable<Double>.value(1.1)),
                    trialUnitTax: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedTax: Optional(Nullable<Double>.value(1.1)),
                    driver: Optional(Nullable<String>.value("driver")),
                    type: Optional(Nullable<String>.value("type")),
                    unitCouponDiscount: Optional(0),
                    unitCouponDiscountDisplay: Optional("$0.00"),
                    unitCouponDiscountInPayoutCurrency: Optional(0),
                    unitCouponDiscountInPayoutCurrencyDisplay: Optional("$0.00"),
                    unitDiscount: Optional(20),
                    unitDiscountWithoutTax: Optional(20),
                    unitDiscountDisplay: Optional("$20.00"),
                    unitDiscountInPayoutCurrency: Optional(20),
                    unitDiscountInPayoutCurrencyDisplay: Optional("$20.00"),
                    unitListPrice: Optional(200),
                    unitListPriceDisplay: Optional("$200.00"),
                    unitListPriceInPayoutCurrency: Optional(200),
                    unitListPriceInPayoutCurrencyDisplay: Optional("$200.00"),
                    unitPrice: Optional(180),
                    unitPriceDisplay: Optional("$180.00"),
                    unitPriceInPayoutCurrency: Optional(180),
                    unitPriceInPayoutCurrencyDisplay: Optional("$180.00"),
                    unitPriceWithoutTax: Optional(180),
                    unitPriceWithoutTaxDisplay: Optional("$180.00"),
                    unitListPriceWithoutTax: Optional(200),
                    unitListPriceWithoutTaxDisplay: Optional("$200.00"),
                    grossModeOption: Optional(Nullable<String>.value("grossModeOption")),
                    taxMode: Optional("NET"),
                    priceDetail: Optional(QuoteItemsItemPriceDetail(
                        path: Optional("add-on-subscription"),
                        quantity: Optional(2),
                        plans: Optional([
                            QuoteItemsItemPriceDetailPlansItem(
                                path: Optional("add-on-subscription"),
                                interval: Optional("month"),
                                intervalLength: Optional(1),
                                prices: Optional([
                                    QuoteItemsItemPriceDetailPlansItemPricesItem(
                                        path: Optional("add-on-subscription"),
                                        showUnitListPrice: Optional(200),
                                        showUnitNetPrice: Optional(180),
                                        showExtendedNetPrice: Optional(360),
                                        showExtendedListPrice: Optional(400),
                                        showUnitDiscountAmount: Optional(20),
                                        showExtendedDiscountAmount: Optional(40),
                                        showExtendedTaxes: Optional(0),
                                        showTaxPercent: Optional(0),
                                        subscriptionUnitListPrice: Optional(200),
                                        subscriptionExtendedNetPrice: Optional(360),
                                        subscriptionUnitDiscountAmount: Optional(20),
                                        subscriptionTaxMode: Optional("NET"),
                                        unitListPrice: Optional(200),
                                        unitNetPrice: Optional(180),
                                        unitDiscountAmount: Optional(20),
                                        extendedListPrice: Optional(400),
                                        extendedNetPrice: Optional(360),
                                        extendedDiscountAmount: Optional(40),
                                        withTaxUnitListPrice: Optional(200),
                                        withTaxUnitNetPrice: Optional(180),
                                        withTaxUnitDiscountAmount: Optional(20),
                                        withTaxExtendedListPrice: Optional(400),
                                        withTaxExtendedNetPrice: Optional(360),
                                        withTaxExtendedDiscountAmount: Optional(40),
                                        withoutTaxUnitListPrice: Optional(200),
                                        withoutTaxUnitNetPrice: Optional(180),
                                        withoutTaxUnitDiscountAmount: Optional(20),
                                        withoutTaxExtendedListPrice: Optional(400),
                                        withoutTaxExtendedNetPrice: Optional(360),
                                        withoutTaxExtendedDiscountAmount: Optional(40),
                                        discountPercent: Optional(10),
                                        withTaxUnitProductDiscount: Optional(20),
                                        withTaxExtendedProductDiscount: Optional(40),
                                        withoutTaxUnitProductDiscount: Optional(20),
                                        withoutTaxExtendedProductDiscount: Optional(40),
                                        productDiscountPercent: Optional(0),
                                        roundedWithoutTaxUnitNetPrice: Optional(180),
                                        roundedWithoutTaxExtendedNetPrice: Optional(360),
                                        roundedExtendedTaxes: Optional(0),
                                        roundedWithTaxExtendedNetPrice: Optional(360),
                                        unitTaxes: Optional(0),
                                        extendedTaxes: Optional(0),
                                        taxPercent: Optional(0),
                                        sourceListPrice: Optional(200),
                                        sourceCurrency: Optional("USD"),
                                        lineNumber: Optional("LNNS3BGRMB65JEK1FF3N9W9FEEKC"),
                                        withholdingAmount: Optional(0),
                                        withholdingAmountUsd: Optional(0),
                                        rules: Optional([
                                            QuoteItemsItemPriceDetailPlansItemPricesItemRulesItem(
                                                name: Optional("DetermineCurrencyCode"),
                                                reason: Optional("Input currency"),
                                                outputCurrency: Optional(Nullable<String>.value("USD")),
                                                trial: Optional(Nullable<String>.value("false")),
                                                endPrice: Optional(Nullable<String>.value("$200.00 USD")),
                                                priceModel: Optional(Nullable<String>.value("PER_UNIT")),
                                                description: Optional(Nullable<String>.value("Load price")),
                                                operation: Optional(Nullable<String>.value("+ 0.0000")),
                                                taxMode: Optional(Nullable<String>.value("NET")),
                                                taxRate: Optional(Nullable<String>.value("0.0000")),
                                                taxExempt: Optional(Nullable<String>.value("false")),
                                                unitPrice: Optional(Nullable<String>.value("180.0000")),
                                                quantity: Optional(Nullable<String>.value("2"))
                                            )
                                        ]),
                                        effectiveTaxMode: Optional("NET"),
                                        dateLimitsEnabled: Optional(false),
                                        discountTiers: Optional([
                                            QuoteItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem(
                                                min: Optional(1),
                                                withTaxUnitNetPrice: Optional(180),
                                                withoutTaxUnitNetPrice: Optional(180),
                                                withoutTaxUnitDiscountAmount: Optional(20),
                                                withTaxUnitDiscountAmount: Optional(20),
                                                discountPercent: Optional(10),
                                                type: Optional("VOLUME_PERCENT_OFF")
                                            )
                                        ]),
                                        discounts: Optional([
                                            DiscountApplied(
                                                discountType: Optional("VOLUME_PERCENT_OFF"),
                                                discountDuration: Optional(5),
                                                discountPath: Optional("add-on-subscription"),
                                                discountUnitAmount: Optional(20),
                                                discountPercent: Optional(10)
                                            )
                                        ]),
                                        withTaxStoreCurrencyExtendedNetPrice: Optional(360),
                                        withTaxUsdExtendedNetPrice: Optional(360),
                                        taxCode: Optional("DV021010"),
                                        taxFormat: Optional("DIGITAL_ONLY"),
                                        pricingPlanRenew: Optional("auto"),
                                        customPrice: Optional(false),
                                        paidTrial: Optional(false),
                                        paymentRequired: Optional(true),
                                        reactivationEnabled: Optional(false),
                                        reactivationExpirationDays: Optional(0),
                                        taxExemptedUnitAmount: Optional(0),
                                        taxExemptedExtendedAmount: Optional(0),
                                        withoutTaxExemptionUnitNetPrice: Optional(180),
                                        withoutTaxExemptionUnitListPrice: Optional(200),
                                        quantity: Optional(2),
                                        discountPath: Optional("add-on-subscription")
                                    )
                                ])
                            )
                        ])
                    )),
                    quantityBehavior: Optional("allow"),
                    quantityDefault: Optional(1),
                    discountDuration: Optional(5),
                    cancellationChoice: Optional("AFTER_LAST_NOTIFICATION"),
                    startNewTerm: Optional(false),
                    subscriptionCancelDisabled: Optional(false),
                    notifications: Optional([
                        QuoteItemsItemNotificationsItem(
                            notificationType: Optional("TRIAL_CONVERSION_REMINDER"),
                            enabled: Optional(false),
                            intervals: Optional([
                                QuoteItemsItemNotificationsItemIntervalsItem(
                                    intervalUnit: Optional("day"),
                                    intervalLength: Optional(3)
                                )
                            ]),
                            firstIntervalUnit: Optional("day"),
                            firstIntervalLength: Optional(3)
                        )
                    ]),
                    productDescriptions: Optional(QuoteItemsItemProductDescriptions(
                        display: Optional(QuoteItemsItemProductDescriptionsDisplay(
                            en: Optional("Add-on Subscription")
                        )),
                        summary: Optional(QuoteItemsItemProductDescriptionsSummary(
                            en: Optional("This is my product summary")
                        ))
                    ))
                )
            ]),
            name: Optional("Name of the quote"),
            notes: Optional(Nullable<String>.value("notes")),
            netTermsDays: Optional(30),
            quoteUrl: Optional("https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S"),
            recipient: Optional(QuoteRecipient(
                company: Optional(Nullable<String>.value("Example Company")),
                email: Optional("jane.doe@example.com"),
                first: Optional("Jane"),
                last: Optional("Doe"),
                phone: Optional("5555551234"),
                userId: Optional(Nullable<String>.value("userId"))
            )),
            recipientAddress: Optional(QuoteRecipientAddress(
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional(Nullable<String>.value("addressLine2")),
                city: Optional("Example City"),
                country: Optional("US"),
                postalCode: Optional("12345"),
                region: Optional("California")
            )),
            siteId: Optional("aB0CdEFGHIjK"),
            status: Optional(QuoteStatus.open),
            statusHistory: Optional([
                QuoteStatusHistoryItem(
                    statusUpdatedTo: Optional("EXPIRED"),
                    statusUpdatedByFullName: Optional("SYSTEM SYSTEM"),
                    statusUpdatedByEmail: Optional("SYSTEM"),
                    statusUpdatedOn: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601))
                )
            ]),
            subtotal: Optional(400),
            subtotalDisplay: Optional("$400.00"),
            subtotalInPayoutCurrency: Optional(400),
            subtotalInPayoutCurrencyDisplay: Optional("$400.00"),
            tags: Optional([
                QuoteTagsItem(
                    key: Optional("tag-key"),
                    value: Optional("Tag Value")
                )
            ]),
            tax: Optional(0),
            taxRate: Optional(0),
            taxType: Optional("TAX"),
            total: Optional(360),
            totalDisplay: Optional("$360.00"),
            totalInPayoutCurrency: Optional(360),
            totalInPayoutCurrencyDisplay: Optional("$360.00"),
            updated: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601)),
            taxId: Optional(Nullable<String>.value("BE09999999XX")),
            source: Optional("MANAGER"),
            sourceIp: Optional(Nullable<String>.value("198.51.100.45")),
            orderReference: Optional(Nullable<String>.value("AB1234567-8910-11121")),
            isGrossTax: Optional(false),
            invoiceId: Optional(Nullable<String>.value("AB12CDE35FGHIJKLMN6OPQRSTUV"))
        )
        let response = try await client.quotes.retrieve(
            quoteId: "AB1CD23EFG45H6IJKLMNOPQ78R9S",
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
                  "id": "AB1CD23EFG45H6IJKLMNOPQ78R9S",
                  "buyerGenerated": false,
                  "copyNotesToInvoice": false,
                  "coupon": "TENOFF",
                  "created": "2026-09-09T14:51:34Z",
                  "createdBy": {
                    "company": "Example Company",
                    "email": "jane.doe@example.com",
                    "first": "Jane",
                    "last": "Doe",
                    "phone": "5555551234",
                    "userId": "abCDEFGHijkLmNOpQr_S"
                  },
                  "currency": "USD",
                  "discount": 40,
                  "discountDisplay": "$40.00",
                  "discountInPayoutCurrency": 40,
                  "discountInPayoutCurrencyDisplay": "$40.00",
                  "expires": "2026-10-09T14:51:34Z",
                  "expirationDateDays": 30,
                  "fulfillmentTerm": "ON_PAYMENT",
                  "items": [
                    {
                      "product": "add-on-subscription",
                      "attributes": {
                        "licenseType": "pro",
                        "seats": "5"
                      },
                      "customPrice": false,
                      "display": "Add-on Subscription",
                      "image": "image",
                      "intervalCount": "intervalCount",
                      "period": "Monthly",
                      "periodDays": "periodDays",
                      "quantity": 2,
                      "renewIntoProducts": [
                        {
                          "renewIntoProductId": "DG4UH337PVYDC33XEP3ZH3JHD",
                          "renewIntoPath": "video-subscription",
                          "renewIntoPrice": 9.99,
                          "renewIntoPeriod": "Weekly",
                          "renewIntoLevel": 1,
                          "renewIntoIntervalCount": "2",
                          "renewIntoUpcomingProduct": "audio-subscription"
                        }
                      ],
                      "taxes": [
                        {
                          "taxValue": 0,
                          "totalTaxable": 360
                        }
                      ],
                      "trialDays": 1,
                      "subscription": true,
                      "unitTrialPrice": 0,
                      "trialPriceWithoutTax": 1.1,
                      "trialExtendedPrice": 1.1,
                      "trialExtendedPriceWithoutTax": 1.1,
                      "trialUnitTax": 1.1,
                      "trialExtendedTax": 1.1,
                      "driver": "driver",
                      "type": "type",
                      "unitCouponDiscount": 0,
                      "unitCouponDiscountDisplay": "$0.00",
                      "unitCouponDiscountInPayoutCurrency": 0,
                      "unitCouponDiscountInPayoutCurrencyDisplay": "$0.00",
                      "unitDiscount": 20,
                      "unitDiscountWithoutTax": 20,
                      "unitDiscountDisplay": "$20.00",
                      "unitDiscountInPayoutCurrency": 20,
                      "unitDiscountInPayoutCurrencyDisplay": "$20.00",
                      "unitListPrice": 200,
                      "unitListPriceDisplay": "$200.00",
                      "unitListPriceInPayoutCurrency": 200,
                      "unitListPriceInPayoutCurrencyDisplay": "$200.00",
                      "unitPrice": 180,
                      "unitPriceDisplay": "$180.00",
                      "unitPriceInPayoutCurrency": 180,
                      "unitPriceInPayoutCurrencyDisplay": "$180.00",
                      "unitPriceWithoutTax": 180,
                      "unitPriceWithoutTaxDisplay": "$180.00",
                      "unitListPriceWithoutTax": 200,
                      "unitListPriceWithoutTaxDisplay": "$200.00",
                      "grossModeOption": "grossModeOption",
                      "taxMode": "NET",
                      "priceDetail": {
                        "path": "add-on-subscription",
                        "quantity": 2,
                        "plans": [
                          {
                            "path": "add-on-subscription",
                            "interval": "month",
                            "intervalLength": 1,
                            "prices": [
                              {
                                "path": "add-on-subscription",
                                "showUnitListPrice": 200,
                                "showUnitNetPrice": 180,
                                "showExtendedNetPrice": 360,
                                "showExtendedListPrice": 400,
                                "showUnitDiscountAmount": 20,
                                "showExtendedDiscountAmount": 40,
                                "showExtendedTaxes": 0,
                                "showTaxPercent": 0,
                                "subscriptionUnitListPrice": 200,
                                "subscriptionExtendedNetPrice": 360,
                                "subscriptionUnitDiscountAmount": 20,
                                "subscriptionTaxMode": "NET",
                                "unitListPrice": 200,
                                "unitNetPrice": 180,
                                "unitDiscountAmount": 20,
                                "extendedListPrice": 400,
                                "extendedNetPrice": 360,
                                "extendedDiscountAmount": 40,
                                "withTaxUnitListPrice": 200,
                                "withTaxUnitNetPrice": 180,
                                "withTaxUnitDiscountAmount": 20,
                                "withTaxExtendedListPrice": 400,
                                "withTaxExtendedNetPrice": 360,
                                "withTaxExtendedDiscountAmount": 40,
                                "withoutTaxUnitListPrice": 200,
                                "withoutTaxUnitNetPrice": 180,
                                "withoutTaxUnitDiscountAmount": 20,
                                "withoutTaxExtendedListPrice": 400,
                                "withoutTaxExtendedNetPrice": 360,
                                "withoutTaxExtendedDiscountAmount": 40,
                                "discountPercent": 10,
                                "withTaxUnitProductDiscount": 20,
                                "withTaxExtendedProductDiscount": 40,
                                "withoutTaxUnitProductDiscount": 20,
                                "withoutTaxExtendedProductDiscount": 40,
                                "productDiscountPercent": 0,
                                "roundedWithoutTaxUnitNetPrice": 180,
                                "roundedWithoutTaxExtendedNetPrice": 360,
                                "roundedExtendedTaxes": 0,
                                "roundedWithTaxExtendedNetPrice": 360,
                                "unitTaxes": 0,
                                "extendedTaxes": 0,
                                "taxPercent": 0,
                                "sourceListPrice": 200,
                                "sourceCurrency": "USD",
                                "lineNumber": "LNNS3BGRMB65JEK1FF3N9W9FEEKC",
                                "withholdingAmount": 0,
                                "withholdingAmountUSD": 0,
                                "rules": [
                                  {
                                    "name": "DetermineCurrencyCode",
                                    "reason": "Input currency",
                                    "outputCurrency": "USD",
                                    "trial": "false",
                                    "endPrice": "$200.00 USD",
                                    "priceModel": "PER_UNIT",
                                    "description": "Load price",
                                    "operation": "+ 0.0000",
                                    "taxMode": "NET",
                                    "taxRate": "0.0000",
                                    "taxExempt": "false",
                                    "unitPrice": "180.0000",
                                    "quantity": "2"
                                  }
                                ],
                                "effectiveTaxMode": "NET",
                                "dateLimitsEnabled": false,
                                "discountTiers": [
                                  {
                                    "min": 1,
                                    "withTaxUnitNetPrice": 180,
                                    "withoutTaxUnitNetPrice": 180,
                                    "withoutTaxUnitDiscountAmount": 20,
                                    "withTaxUnitDiscountAmount": 20,
                                    "discountPercent": 10,
                                    "type": "VOLUME_PERCENT_OFF"
                                  }
                                ],
                                "discounts": [
                                  {
                                    "discountType": "VOLUME_PERCENT_OFF",
                                    "discountDuration": 5,
                                    "discountPath": "add-on-subscription",
                                    "discountUnitAmount": 20,
                                    "discountPercent": 10
                                  }
                                ],
                                "withTaxStoreCurrencyExtendedNetPrice": 360,
                                "withTaxUSDExtendedNetPrice": 360,
                                "taxCode": "DV021010",
                                "taxFormat": "DIGITAL_ONLY",
                                "pricingPlanRenew": "auto",
                                "customPrice": false,
                                "paidTrial": false,
                                "paymentRequired": true,
                                "reactivationEnabled": false,
                                "reactivationExpirationDays": 0,
                                "taxExemptedUnitAmount": 0,
                                "taxExemptedExtendedAmount": 0,
                                "withoutTaxExemptionUnitNetPrice": 180,
                                "withoutTaxExemptionUnitListPrice": 200,
                                "quantity": 2,
                                "discountPath": "add-on-subscription"
                              }
                            ]
                          }
                        ]
                      },
                      "quantityBehavior": "allow",
                      "quantityDefault": 1,
                      "discountDuration": 5,
                      "cancellationChoice": "AFTER_LAST_NOTIFICATION",
                      "startNewTerm": false,
                      "subscriptionCancelDisabled": false,
                      "notifications": [
                        {
                          "notificationType": "TRIAL_CONVERSION_REMINDER",
                          "enabled": false,
                          "intervals": [
                            {
                              "intervalUnit": "day",
                              "intervalLength": 3
                            }
                          ],
                          "firstIntervalUnit": "day",
                          "firstIntervalLength": 3
                        }
                      ],
                      "productDescriptions": {
                        "display": {
                          "en": "Add-on Subscription"
                        },
                        "summary": {
                          "en": "This is my product summary"
                        }
                      }
                    }
                  ],
                  "name": "Name of the quote",
                  "notes": "notes",
                  "netTermsDays": 30,
                  "quoteUrl": "https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S",
                  "recipient": {
                    "company": "Example Company",
                    "email": "jane.doe@example.com",
                    "first": "Jane",
                    "last": "Doe",
                    "phone": "5555551234",
                    "userId": "userId"
                  },
                  "recipientAddress": {
                    "addressLine1": "123 Main Street",
                    "addressLine2": "addressLine2",
                    "city": "Example City",
                    "country": "US",
                    "postalCode": "12345",
                    "region": "California"
                  },
                  "siteId": "aB0CdEFGHIjK",
                  "status": "OPEN",
                  "statusHistory": [
                    {
                      "statusUpdatedTo": "EXPIRED",
                      "statusUpdatedByFullName": "SYSTEM SYSTEM",
                      "statusUpdatedByEmail": "SYSTEM",
                      "statusUpdatedOn": "2026-10-10T00:04:24Z"
                    }
                  ],
                  "subtotal": 400,
                  "subtotalDisplay": "$400.00",
                  "subtotalInPayoutCurrency": 400,
                  "subtotalInPayoutCurrencyDisplay": "$400.00",
                  "tags": [
                    {
                      "key": "tag-key",
                      "value": "Tag Value"
                    }
                  ],
                  "tax": 0,
                  "taxRate": 0,
                  "taxType": "TAX",
                  "total": 360,
                  "totalDisplay": "$360.00",
                  "totalInPayoutCurrency": 360,
                  "totalInPayoutCurrencyDisplay": "$360.00",
                  "updated": "2026-10-10T00:04:24Z",
                  "taxId": "BE09999999XX",
                  "source": "MANAGER",
                  "sourceIP": "198.51.100.45",
                  "orderReference": "AB1234567-8910-11121",
                  "isGrossTax": false,
                  "invoiceId": "AB12CDE35FGHIJKLMN6OPQRSTUV"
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
        let expectedResponse = Quote(
            id: Optional("AB1CD23EFG45H6IJKLMNOPQ78R9S"),
            buyerGenerated: Optional(false),
            copyNotesToInvoice: Optional(false),
            coupon: Optional(Nullable<String>.value("TENOFF")),
            created: Optional(try! Date("2026-09-09T14:51:34Z", strategy: .iso8601)),
            createdBy: Optional(QuoteCreatedBy(
                company: Optional("Example Company"),
                email: Optional("jane.doe@example.com"),
                first: Optional("Jane"),
                last: Optional("Doe"),
                phone: Optional(Nullable<String>.value("5555551234")),
                userId: Optional(Nullable<String>.value("abCDEFGHijkLmNOpQr_S"))
            )),
            currency: Optional("USD"),
            discount: Optional(40),
            discountDisplay: Optional("$40.00"),
            discountInPayoutCurrency: Optional(40),
            discountInPayoutCurrencyDisplay: Optional("$40.00"),
            expires: Optional(try! Date("2026-10-09T14:51:34Z", strategy: .iso8601)),
            expirationDateDays: Optional(30),
            fulfillmentTerm: Optional(QuoteFulfillmentTerm.onPayment),
            items: Optional([
                QuoteItemsItem(
                    product: Optional("add-on-subscription"),
                    attributes: Optional(Nullable<[String: Nullable<String>]>.value([
                        "licenseType": Nullable<String>.value("pro"), 
                        "seats": Nullable<String>.value("5")
                    ])),
                    customPrice: Optional(false),
                    display: Optional("Add-on Subscription"),
                    image: Optional(Nullable<String>.value("image")),
                    intervalCount: Optional(Nullable<String>.value("intervalCount")),
                    period: Optional(Nullable<String>.value("Monthly")),
                    periodDays: Optional(Nullable<String>.value("periodDays")),
                    quantity: Optional(2),
                    renewIntoProducts: Optional([
                        QuoteItemsItemRenewIntoProductsItem(
                            renewIntoProductId: Optional("DG4UH337PVYDC33XEP3ZH3JHD"),
                            renewIntoPath: Optional("video-subscription"),
                            renewIntoPrice: Optional(9.99),
                            renewIntoPeriod: Optional("Weekly"),
                            renewIntoLevel: Optional(1),
                            renewIntoIntervalCount: Optional("2"),
                            renewIntoUpcomingProduct: Optional("audio-subscription")
                        )
                    ]),
                    taxes: Optional([
                        QuoteItemsItemTaxesItem(
                            taxValue: Optional(0),
                            totalTaxable: Optional(360)
                        )
                    ]),
                    trialDays: Optional(Nullable<Int>.value(1)),
                    subscription: Optional(true),
                    unitTrialPrice: Optional(0),
                    trialPriceWithoutTax: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedPrice: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedPriceWithoutTax: Optional(Nullable<Double>.value(1.1)),
                    trialUnitTax: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedTax: Optional(Nullable<Double>.value(1.1)),
                    driver: Optional(Nullable<String>.value("driver")),
                    type: Optional(Nullable<String>.value("type")),
                    unitCouponDiscount: Optional(0),
                    unitCouponDiscountDisplay: Optional("$0.00"),
                    unitCouponDiscountInPayoutCurrency: Optional(0),
                    unitCouponDiscountInPayoutCurrencyDisplay: Optional("$0.00"),
                    unitDiscount: Optional(20),
                    unitDiscountWithoutTax: Optional(20),
                    unitDiscountDisplay: Optional("$20.00"),
                    unitDiscountInPayoutCurrency: Optional(20),
                    unitDiscountInPayoutCurrencyDisplay: Optional("$20.00"),
                    unitListPrice: Optional(200),
                    unitListPriceDisplay: Optional("$200.00"),
                    unitListPriceInPayoutCurrency: Optional(200),
                    unitListPriceInPayoutCurrencyDisplay: Optional("$200.00"),
                    unitPrice: Optional(180),
                    unitPriceDisplay: Optional("$180.00"),
                    unitPriceInPayoutCurrency: Optional(180),
                    unitPriceInPayoutCurrencyDisplay: Optional("$180.00"),
                    unitPriceWithoutTax: Optional(180),
                    unitPriceWithoutTaxDisplay: Optional("$180.00"),
                    unitListPriceWithoutTax: Optional(200),
                    unitListPriceWithoutTaxDisplay: Optional("$200.00"),
                    grossModeOption: Optional(Nullable<String>.value("grossModeOption")),
                    taxMode: Optional("NET"),
                    priceDetail: Optional(QuoteItemsItemPriceDetail(
                        path: Optional("add-on-subscription"),
                        quantity: Optional(2),
                        plans: Optional([
                            QuoteItemsItemPriceDetailPlansItem(
                                path: Optional("add-on-subscription"),
                                interval: Optional("month"),
                                intervalLength: Optional(1),
                                prices: Optional([
                                    QuoteItemsItemPriceDetailPlansItemPricesItem(
                                        path: Optional("add-on-subscription"),
                                        showUnitListPrice: Optional(200),
                                        showUnitNetPrice: Optional(180),
                                        showExtendedNetPrice: Optional(360),
                                        showExtendedListPrice: Optional(400),
                                        showUnitDiscountAmount: Optional(20),
                                        showExtendedDiscountAmount: Optional(40),
                                        showExtendedTaxes: Optional(0),
                                        showTaxPercent: Optional(0),
                                        subscriptionUnitListPrice: Optional(200),
                                        subscriptionExtendedNetPrice: Optional(360),
                                        subscriptionUnitDiscountAmount: Optional(20),
                                        subscriptionTaxMode: Optional("NET"),
                                        unitListPrice: Optional(200),
                                        unitNetPrice: Optional(180),
                                        unitDiscountAmount: Optional(20),
                                        extendedListPrice: Optional(400),
                                        extendedNetPrice: Optional(360),
                                        extendedDiscountAmount: Optional(40),
                                        withTaxUnitListPrice: Optional(200),
                                        withTaxUnitNetPrice: Optional(180),
                                        withTaxUnitDiscountAmount: Optional(20),
                                        withTaxExtendedListPrice: Optional(400),
                                        withTaxExtendedNetPrice: Optional(360),
                                        withTaxExtendedDiscountAmount: Optional(40),
                                        withoutTaxUnitListPrice: Optional(200),
                                        withoutTaxUnitNetPrice: Optional(180),
                                        withoutTaxUnitDiscountAmount: Optional(20),
                                        withoutTaxExtendedListPrice: Optional(400),
                                        withoutTaxExtendedNetPrice: Optional(360),
                                        withoutTaxExtendedDiscountAmount: Optional(40),
                                        discountPercent: Optional(10),
                                        withTaxUnitProductDiscount: Optional(20),
                                        withTaxExtendedProductDiscount: Optional(40),
                                        withoutTaxUnitProductDiscount: Optional(20),
                                        withoutTaxExtendedProductDiscount: Optional(40),
                                        productDiscountPercent: Optional(0),
                                        roundedWithoutTaxUnitNetPrice: Optional(180),
                                        roundedWithoutTaxExtendedNetPrice: Optional(360),
                                        roundedExtendedTaxes: Optional(0),
                                        roundedWithTaxExtendedNetPrice: Optional(360),
                                        unitTaxes: Optional(0),
                                        extendedTaxes: Optional(0),
                                        taxPercent: Optional(0),
                                        sourceListPrice: Optional(200),
                                        sourceCurrency: Optional("USD"),
                                        lineNumber: Optional("LNNS3BGRMB65JEK1FF3N9W9FEEKC"),
                                        withholdingAmount: Optional(0),
                                        withholdingAmountUsd: Optional(0),
                                        rules: Optional([
                                            QuoteItemsItemPriceDetailPlansItemPricesItemRulesItem(
                                                name: Optional("DetermineCurrencyCode"),
                                                reason: Optional("Input currency"),
                                                outputCurrency: Optional(Nullable<String>.value("USD")),
                                                trial: Optional(Nullable<String>.value("false")),
                                                endPrice: Optional(Nullable<String>.value("$200.00 USD")),
                                                priceModel: Optional(Nullable<String>.value("PER_UNIT")),
                                                description: Optional(Nullable<String>.value("Load price")),
                                                operation: Optional(Nullable<String>.value("+ 0.0000")),
                                                taxMode: Optional(Nullable<String>.value("NET")),
                                                taxRate: Optional(Nullable<String>.value("0.0000")),
                                                taxExempt: Optional(Nullable<String>.value("false")),
                                                unitPrice: Optional(Nullable<String>.value("180.0000")),
                                                quantity: Optional(Nullable<String>.value("2"))
                                            )
                                        ]),
                                        effectiveTaxMode: Optional("NET"),
                                        dateLimitsEnabled: Optional(false),
                                        discountTiers: Optional([
                                            QuoteItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem(
                                                min: Optional(1),
                                                withTaxUnitNetPrice: Optional(180),
                                                withoutTaxUnitNetPrice: Optional(180),
                                                withoutTaxUnitDiscountAmount: Optional(20),
                                                withTaxUnitDiscountAmount: Optional(20),
                                                discountPercent: Optional(10),
                                                type: Optional("VOLUME_PERCENT_OFF")
                                            )
                                        ]),
                                        discounts: Optional([
                                            DiscountApplied(
                                                discountType: Optional("VOLUME_PERCENT_OFF"),
                                                discountDuration: Optional(5),
                                                discountPath: Optional("add-on-subscription"),
                                                discountUnitAmount: Optional(20),
                                                discountPercent: Optional(10)
                                            )
                                        ]),
                                        withTaxStoreCurrencyExtendedNetPrice: Optional(360),
                                        withTaxUsdExtendedNetPrice: Optional(360),
                                        taxCode: Optional("DV021010"),
                                        taxFormat: Optional("DIGITAL_ONLY"),
                                        pricingPlanRenew: Optional("auto"),
                                        customPrice: Optional(false),
                                        paidTrial: Optional(false),
                                        paymentRequired: Optional(true),
                                        reactivationEnabled: Optional(false),
                                        reactivationExpirationDays: Optional(0),
                                        taxExemptedUnitAmount: Optional(0),
                                        taxExemptedExtendedAmount: Optional(0),
                                        withoutTaxExemptionUnitNetPrice: Optional(180),
                                        withoutTaxExemptionUnitListPrice: Optional(200),
                                        quantity: Optional(2),
                                        discountPath: Optional("add-on-subscription")
                                    )
                                ])
                            )
                        ])
                    )),
                    quantityBehavior: Optional("allow"),
                    quantityDefault: Optional(1),
                    discountDuration: Optional(5),
                    cancellationChoice: Optional("AFTER_LAST_NOTIFICATION"),
                    startNewTerm: Optional(false),
                    subscriptionCancelDisabled: Optional(false),
                    notifications: Optional([
                        QuoteItemsItemNotificationsItem(
                            notificationType: Optional("TRIAL_CONVERSION_REMINDER"),
                            enabled: Optional(false),
                            intervals: Optional([
                                QuoteItemsItemNotificationsItemIntervalsItem(
                                    intervalUnit: Optional("day"),
                                    intervalLength: Optional(3)
                                )
                            ]),
                            firstIntervalUnit: Optional("day"),
                            firstIntervalLength: Optional(3)
                        )
                    ]),
                    productDescriptions: Optional(QuoteItemsItemProductDescriptions(
                        display: Optional(QuoteItemsItemProductDescriptionsDisplay(
                            en: Optional("Add-on Subscription")
                        )),
                        summary: Optional(QuoteItemsItemProductDescriptionsSummary(
                            en: Optional("This is my product summary")
                        ))
                    ))
                )
            ]),
            name: Optional("Name of the quote"),
            notes: Optional(Nullable<String>.value("notes")),
            netTermsDays: Optional(30),
            quoteUrl: Optional("https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S"),
            recipient: Optional(QuoteRecipient(
                company: Optional(Nullable<String>.value("Example Company")),
                email: Optional("jane.doe@example.com"),
                first: Optional("Jane"),
                last: Optional("Doe"),
                phone: Optional("5555551234"),
                userId: Optional(Nullable<String>.value("userId"))
            )),
            recipientAddress: Optional(QuoteRecipientAddress(
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional(Nullable<String>.value("addressLine2")),
                city: Optional("Example City"),
                country: Optional("US"),
                postalCode: Optional("12345"),
                region: Optional("California")
            )),
            siteId: Optional("aB0CdEFGHIjK"),
            status: Optional(QuoteStatus.open),
            statusHistory: Optional([
                QuoteStatusHistoryItem(
                    statusUpdatedTo: Optional("EXPIRED"),
                    statusUpdatedByFullName: Optional("SYSTEM SYSTEM"),
                    statusUpdatedByEmail: Optional("SYSTEM"),
                    statusUpdatedOn: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601))
                )
            ]),
            subtotal: Optional(400),
            subtotalDisplay: Optional("$400.00"),
            subtotalInPayoutCurrency: Optional(400),
            subtotalInPayoutCurrencyDisplay: Optional("$400.00"),
            tags: Optional([
                QuoteTagsItem(
                    key: Optional("tag-key"),
                    value: Optional("Tag Value")
                )
            ]),
            tax: Optional(0),
            taxRate: Optional(0),
            taxType: Optional("TAX"),
            total: Optional(360),
            totalDisplay: Optional("$360.00"),
            totalInPayoutCurrency: Optional(360),
            totalInPayoutCurrencyDisplay: Optional("$360.00"),
            updated: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601)),
            taxId: Optional(Nullable<String>.value("BE09999999XX")),
            source: Optional("MANAGER"),
            sourceIp: Optional(Nullable<String>.value("198.51.100.45")),
            orderReference: Optional(Nullable<String>.value("AB1234567-8910-11121")),
            isGrossTax: Optional(false),
            invoiceId: Optional(Nullable<String>.value("AB12CDE35FGHIJKLMN6OPQRSTUV"))
        )
        let response = try await client.quotes.update(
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
            ),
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
                  "id": "AB1CD23EFG45H6IJKLMNOPQ78R9S",
                  "buyerGenerated": false,
                  "copyNotesToInvoice": false,
                  "coupon": "TENOFF",
                  "created": "2026-09-09T14:51:34Z",
                  "createdBy": {
                    "company": "Example Company",
                    "email": "jane.doe@example.com",
                    "first": "Jane",
                    "last": "Doe",
                    "phone": "5555551234",
                    "userId": "abCDEFGHijkLmNOpQr_S"
                  },
                  "currency": "USD",
                  "discount": 40,
                  "discountDisplay": "$40.00",
                  "discountInPayoutCurrency": 40,
                  "discountInPayoutCurrencyDisplay": "$40.00",
                  "expires": "2026-10-09T14:51:34Z",
                  "expirationDateDays": 30,
                  "fulfillmentTerm": "ON_PAYMENT",
                  "items": [
                    {
                      "product": "add-on-subscription",
                      "attributes": {
                        "licenseType": "pro",
                        "seats": "5"
                      },
                      "customPrice": false,
                      "display": "Add-on Subscription",
                      "image": "image",
                      "intervalCount": "intervalCount",
                      "period": "Monthly",
                      "periodDays": "periodDays",
                      "quantity": 2,
                      "renewIntoProducts": [
                        {
                          "renewIntoProductId": "DG4UH337PVYDC33XEP3ZH3JHD",
                          "renewIntoPath": "video-subscription",
                          "renewIntoPrice": 9.99,
                          "renewIntoPeriod": "Weekly",
                          "renewIntoLevel": 1,
                          "renewIntoIntervalCount": "2",
                          "renewIntoUpcomingProduct": "audio-subscription"
                        }
                      ],
                      "taxes": [
                        {
                          "taxValue": 0,
                          "totalTaxable": 360
                        }
                      ],
                      "trialDays": 1,
                      "subscription": true,
                      "unitTrialPrice": 0,
                      "trialPriceWithoutTax": 1.1,
                      "trialExtendedPrice": 1.1,
                      "trialExtendedPriceWithoutTax": 1.1,
                      "trialUnitTax": 1.1,
                      "trialExtendedTax": 1.1,
                      "driver": "driver",
                      "type": "type",
                      "unitCouponDiscount": 0,
                      "unitCouponDiscountDisplay": "$0.00",
                      "unitCouponDiscountInPayoutCurrency": 0,
                      "unitCouponDiscountInPayoutCurrencyDisplay": "$0.00",
                      "unitDiscount": 20,
                      "unitDiscountWithoutTax": 20,
                      "unitDiscountDisplay": "$20.00",
                      "unitDiscountInPayoutCurrency": 20,
                      "unitDiscountInPayoutCurrencyDisplay": "$20.00",
                      "unitListPrice": 200,
                      "unitListPriceDisplay": "$200.00",
                      "unitListPriceInPayoutCurrency": 200,
                      "unitListPriceInPayoutCurrencyDisplay": "$200.00",
                      "unitPrice": 180,
                      "unitPriceDisplay": "$180.00",
                      "unitPriceInPayoutCurrency": 180,
                      "unitPriceInPayoutCurrencyDisplay": "$180.00",
                      "unitPriceWithoutTax": 180,
                      "unitPriceWithoutTaxDisplay": "$180.00",
                      "unitListPriceWithoutTax": 200,
                      "unitListPriceWithoutTaxDisplay": "$200.00",
                      "grossModeOption": "grossModeOption",
                      "taxMode": "NET",
                      "priceDetail": {
                        "path": "add-on-subscription",
                        "quantity": 2,
                        "plans": [
                          {
                            "path": "add-on-subscription",
                            "interval": "month",
                            "intervalLength": 1,
                            "prices": [
                              {
                                "path": "add-on-subscription",
                                "showUnitListPrice": 200,
                                "showUnitNetPrice": 180,
                                "showExtendedNetPrice": 360,
                                "showExtendedListPrice": 400,
                                "showUnitDiscountAmount": 20,
                                "showExtendedDiscountAmount": 40,
                                "showExtendedTaxes": 0,
                                "showTaxPercent": 0,
                                "subscriptionUnitListPrice": 200,
                                "subscriptionExtendedNetPrice": 360,
                                "subscriptionUnitDiscountAmount": 20,
                                "subscriptionTaxMode": "NET",
                                "unitListPrice": 200,
                                "unitNetPrice": 180,
                                "unitDiscountAmount": 20,
                                "extendedListPrice": 400,
                                "extendedNetPrice": 360,
                                "extendedDiscountAmount": 40,
                                "withTaxUnitListPrice": 200,
                                "withTaxUnitNetPrice": 180,
                                "withTaxUnitDiscountAmount": 20,
                                "withTaxExtendedListPrice": 400,
                                "withTaxExtendedNetPrice": 360,
                                "withTaxExtendedDiscountAmount": 40,
                                "withoutTaxUnitListPrice": 200,
                                "withoutTaxUnitNetPrice": 180,
                                "withoutTaxUnitDiscountAmount": 20,
                                "withoutTaxExtendedListPrice": 400,
                                "withoutTaxExtendedNetPrice": 360,
                                "withoutTaxExtendedDiscountAmount": 40,
                                "discountPercent": 10,
                                "withTaxUnitProductDiscount": 20,
                                "withTaxExtendedProductDiscount": 40,
                                "withoutTaxUnitProductDiscount": 20,
                                "withoutTaxExtendedProductDiscount": 40,
                                "productDiscountPercent": 0,
                                "roundedWithoutTaxUnitNetPrice": 180,
                                "roundedWithoutTaxExtendedNetPrice": 360,
                                "roundedExtendedTaxes": 0,
                                "roundedWithTaxExtendedNetPrice": 360,
                                "unitTaxes": 0,
                                "extendedTaxes": 0,
                                "taxPercent": 0,
                                "sourceListPrice": 200,
                                "sourceCurrency": "USD",
                                "lineNumber": "LNNS3BGRMB65JEK1FF3N9W9FEEKC",
                                "withholdingAmount": 0,
                                "withholdingAmountUSD": 0,
                                "rules": [
                                  {
                                    "name": "DetermineCurrencyCode",
                                    "reason": "Input currency",
                                    "outputCurrency": "USD",
                                    "trial": "false",
                                    "endPrice": "$200.00 USD",
                                    "priceModel": "PER_UNIT",
                                    "description": "Load price",
                                    "operation": "+ 0.0000",
                                    "taxMode": "NET",
                                    "taxRate": "0.0000",
                                    "taxExempt": "false",
                                    "unitPrice": "180.0000",
                                    "quantity": "2"
                                  }
                                ],
                                "effectiveTaxMode": "NET",
                                "dateLimitsEnabled": false,
                                "discountTiers": [
                                  {
                                    "min": 1,
                                    "withTaxUnitNetPrice": 180,
                                    "withoutTaxUnitNetPrice": 180,
                                    "withoutTaxUnitDiscountAmount": 20,
                                    "withTaxUnitDiscountAmount": 20,
                                    "discountPercent": 10,
                                    "type": "VOLUME_PERCENT_OFF"
                                  }
                                ],
                                "discounts": [
                                  {
                                    "discountType": "VOLUME_PERCENT_OFF",
                                    "discountDuration": 5,
                                    "discountPath": "add-on-subscription",
                                    "discountUnitAmount": 20,
                                    "discountPercent": 10
                                  }
                                ],
                                "withTaxStoreCurrencyExtendedNetPrice": 360,
                                "withTaxUSDExtendedNetPrice": 360,
                                "taxCode": "DV021010",
                                "taxFormat": "DIGITAL_ONLY",
                                "pricingPlanRenew": "auto",
                                "customPrice": false,
                                "paidTrial": false,
                                "paymentRequired": true,
                                "reactivationEnabled": false,
                                "reactivationExpirationDays": 0,
                                "taxExemptedUnitAmount": 0,
                                "taxExemptedExtendedAmount": 0,
                                "withoutTaxExemptionUnitNetPrice": 180,
                                "withoutTaxExemptionUnitListPrice": 200,
                                "quantity": 2,
                                "discountPath": "add-on-subscription"
                              }
                            ]
                          }
                        ]
                      },
                      "quantityBehavior": "allow",
                      "quantityDefault": 1,
                      "discountDuration": 5,
                      "cancellationChoice": "AFTER_LAST_NOTIFICATION",
                      "startNewTerm": false,
                      "subscriptionCancelDisabled": false,
                      "notifications": [
                        {
                          "notificationType": "TRIAL_CONVERSION_REMINDER",
                          "enabled": false,
                          "intervals": [
                            {
                              "intervalUnit": "day",
                              "intervalLength": 3
                            }
                          ],
                          "firstIntervalUnit": "day",
                          "firstIntervalLength": 3
                        }
                      ],
                      "productDescriptions": {
                        "display": {
                          "en": "Add-on Subscription"
                        },
                        "summary": {
                          "en": "This is my product summary"
                        }
                      }
                    }
                  ],
                  "name": "Name of the quote",
                  "notes": "notes",
                  "netTermsDays": 30,
                  "quoteUrl": "https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S",
                  "recipient": {
                    "company": "Example Company",
                    "email": "jane.doe@example.com",
                    "first": "Jane",
                    "last": "Doe",
                    "phone": "5555551234",
                    "userId": "userId"
                  },
                  "recipientAddress": {
                    "addressLine1": "123 Main Street",
                    "addressLine2": "addressLine2",
                    "city": "Example City",
                    "country": "US",
                    "postalCode": "12345",
                    "region": "California"
                  },
                  "siteId": "aB0CdEFGHIjK",
                  "status": "OPEN",
                  "statusHistory": [
                    {
                      "statusUpdatedTo": "EXPIRED",
                      "statusUpdatedByFullName": "SYSTEM SYSTEM",
                      "statusUpdatedByEmail": "SYSTEM",
                      "statusUpdatedOn": "2026-10-10T00:04:24Z"
                    }
                  ],
                  "subtotal": 400,
                  "subtotalDisplay": "$400.00",
                  "subtotalInPayoutCurrency": 400,
                  "subtotalInPayoutCurrencyDisplay": "$400.00",
                  "tags": [
                    {
                      "key": "tag-key",
                      "value": "Tag Value"
                    }
                  ],
                  "tax": 0,
                  "taxRate": 0,
                  "taxType": "TAX",
                  "total": 360,
                  "totalDisplay": "$360.00",
                  "totalInPayoutCurrency": 360,
                  "totalInPayoutCurrencyDisplay": "$360.00",
                  "updated": "2026-10-10T00:04:24Z",
                  "taxId": "BE09999999XX",
                  "source": "MANAGER",
                  "sourceIP": "198.51.100.45",
                  "orderReference": "AB1234567-8910-11121",
                  "isGrossTax": false,
                  "invoiceId": "AB12CDE35FGHIJKLMN6OPQRSTUV"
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
        let expectedResponse = Quote(
            id: Optional("AB1CD23EFG45H6IJKLMNOPQ78R9S"),
            buyerGenerated: Optional(false),
            copyNotesToInvoice: Optional(false),
            coupon: Optional(Nullable<String>.value("TENOFF")),
            created: Optional(try! Date("2026-09-09T14:51:34Z", strategy: .iso8601)),
            createdBy: Optional(QuoteCreatedBy(
                company: Optional("Example Company"),
                email: Optional("jane.doe@example.com"),
                first: Optional("Jane"),
                last: Optional("Doe"),
                phone: Optional(Nullable<String>.value("5555551234")),
                userId: Optional(Nullable<String>.value("abCDEFGHijkLmNOpQr_S"))
            )),
            currency: Optional("USD"),
            discount: Optional(40),
            discountDisplay: Optional("$40.00"),
            discountInPayoutCurrency: Optional(40),
            discountInPayoutCurrencyDisplay: Optional("$40.00"),
            expires: Optional(try! Date("2026-10-09T14:51:34Z", strategy: .iso8601)),
            expirationDateDays: Optional(30),
            fulfillmentTerm: Optional(QuoteFulfillmentTerm.onPayment),
            items: Optional([
                QuoteItemsItem(
                    product: Optional("add-on-subscription"),
                    attributes: Optional(Nullable<[String: Nullable<String>]>.value([
                        "licenseType": Nullable<String>.value("pro"), 
                        "seats": Nullable<String>.value("5")
                    ])),
                    customPrice: Optional(false),
                    display: Optional("Add-on Subscription"),
                    image: Optional(Nullable<String>.value("image")),
                    intervalCount: Optional(Nullable<String>.value("intervalCount")),
                    period: Optional(Nullable<String>.value("Monthly")),
                    periodDays: Optional(Nullable<String>.value("periodDays")),
                    quantity: Optional(2),
                    renewIntoProducts: Optional([
                        QuoteItemsItemRenewIntoProductsItem(
                            renewIntoProductId: Optional("DG4UH337PVYDC33XEP3ZH3JHD"),
                            renewIntoPath: Optional("video-subscription"),
                            renewIntoPrice: Optional(9.99),
                            renewIntoPeriod: Optional("Weekly"),
                            renewIntoLevel: Optional(1),
                            renewIntoIntervalCount: Optional("2"),
                            renewIntoUpcomingProduct: Optional("audio-subscription")
                        )
                    ]),
                    taxes: Optional([
                        QuoteItemsItemTaxesItem(
                            taxValue: Optional(0),
                            totalTaxable: Optional(360)
                        )
                    ]),
                    trialDays: Optional(Nullable<Int>.value(1)),
                    subscription: Optional(true),
                    unitTrialPrice: Optional(0),
                    trialPriceWithoutTax: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedPrice: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedPriceWithoutTax: Optional(Nullable<Double>.value(1.1)),
                    trialUnitTax: Optional(Nullable<Double>.value(1.1)),
                    trialExtendedTax: Optional(Nullable<Double>.value(1.1)),
                    driver: Optional(Nullable<String>.value("driver")),
                    type: Optional(Nullable<String>.value("type")),
                    unitCouponDiscount: Optional(0),
                    unitCouponDiscountDisplay: Optional("$0.00"),
                    unitCouponDiscountInPayoutCurrency: Optional(0),
                    unitCouponDiscountInPayoutCurrencyDisplay: Optional("$0.00"),
                    unitDiscount: Optional(20),
                    unitDiscountWithoutTax: Optional(20),
                    unitDiscountDisplay: Optional("$20.00"),
                    unitDiscountInPayoutCurrency: Optional(20),
                    unitDiscountInPayoutCurrencyDisplay: Optional("$20.00"),
                    unitListPrice: Optional(200),
                    unitListPriceDisplay: Optional("$200.00"),
                    unitListPriceInPayoutCurrency: Optional(200),
                    unitListPriceInPayoutCurrencyDisplay: Optional("$200.00"),
                    unitPrice: Optional(180),
                    unitPriceDisplay: Optional("$180.00"),
                    unitPriceInPayoutCurrency: Optional(180),
                    unitPriceInPayoutCurrencyDisplay: Optional("$180.00"),
                    unitPriceWithoutTax: Optional(180),
                    unitPriceWithoutTaxDisplay: Optional("$180.00"),
                    unitListPriceWithoutTax: Optional(200),
                    unitListPriceWithoutTaxDisplay: Optional("$200.00"),
                    grossModeOption: Optional(Nullable<String>.value("grossModeOption")),
                    taxMode: Optional("NET"),
                    priceDetail: Optional(QuoteItemsItemPriceDetail(
                        path: Optional("add-on-subscription"),
                        quantity: Optional(2),
                        plans: Optional([
                            QuoteItemsItemPriceDetailPlansItem(
                                path: Optional("add-on-subscription"),
                                interval: Optional("month"),
                                intervalLength: Optional(1),
                                prices: Optional([
                                    QuoteItemsItemPriceDetailPlansItemPricesItem(
                                        path: Optional("add-on-subscription"),
                                        showUnitListPrice: Optional(200),
                                        showUnitNetPrice: Optional(180),
                                        showExtendedNetPrice: Optional(360),
                                        showExtendedListPrice: Optional(400),
                                        showUnitDiscountAmount: Optional(20),
                                        showExtendedDiscountAmount: Optional(40),
                                        showExtendedTaxes: Optional(0),
                                        showTaxPercent: Optional(0),
                                        subscriptionUnitListPrice: Optional(200),
                                        subscriptionExtendedNetPrice: Optional(360),
                                        subscriptionUnitDiscountAmount: Optional(20),
                                        subscriptionTaxMode: Optional("NET"),
                                        unitListPrice: Optional(200),
                                        unitNetPrice: Optional(180),
                                        unitDiscountAmount: Optional(20),
                                        extendedListPrice: Optional(400),
                                        extendedNetPrice: Optional(360),
                                        extendedDiscountAmount: Optional(40),
                                        withTaxUnitListPrice: Optional(200),
                                        withTaxUnitNetPrice: Optional(180),
                                        withTaxUnitDiscountAmount: Optional(20),
                                        withTaxExtendedListPrice: Optional(400),
                                        withTaxExtendedNetPrice: Optional(360),
                                        withTaxExtendedDiscountAmount: Optional(40),
                                        withoutTaxUnitListPrice: Optional(200),
                                        withoutTaxUnitNetPrice: Optional(180),
                                        withoutTaxUnitDiscountAmount: Optional(20),
                                        withoutTaxExtendedListPrice: Optional(400),
                                        withoutTaxExtendedNetPrice: Optional(360),
                                        withoutTaxExtendedDiscountAmount: Optional(40),
                                        discountPercent: Optional(10),
                                        withTaxUnitProductDiscount: Optional(20),
                                        withTaxExtendedProductDiscount: Optional(40),
                                        withoutTaxUnitProductDiscount: Optional(20),
                                        withoutTaxExtendedProductDiscount: Optional(40),
                                        productDiscountPercent: Optional(0),
                                        roundedWithoutTaxUnitNetPrice: Optional(180),
                                        roundedWithoutTaxExtendedNetPrice: Optional(360),
                                        roundedExtendedTaxes: Optional(0),
                                        roundedWithTaxExtendedNetPrice: Optional(360),
                                        unitTaxes: Optional(0),
                                        extendedTaxes: Optional(0),
                                        taxPercent: Optional(0),
                                        sourceListPrice: Optional(200),
                                        sourceCurrency: Optional("USD"),
                                        lineNumber: Optional("LNNS3BGRMB65JEK1FF3N9W9FEEKC"),
                                        withholdingAmount: Optional(0),
                                        withholdingAmountUsd: Optional(0),
                                        rules: Optional([
                                            QuoteItemsItemPriceDetailPlansItemPricesItemRulesItem(
                                                name: Optional("DetermineCurrencyCode"),
                                                reason: Optional("Input currency"),
                                                outputCurrency: Optional(Nullable<String>.value("USD")),
                                                trial: Optional(Nullable<String>.value("false")),
                                                endPrice: Optional(Nullable<String>.value("$200.00 USD")),
                                                priceModel: Optional(Nullable<String>.value("PER_UNIT")),
                                                description: Optional(Nullable<String>.value("Load price")),
                                                operation: Optional(Nullable<String>.value("+ 0.0000")),
                                                taxMode: Optional(Nullable<String>.value("NET")),
                                                taxRate: Optional(Nullable<String>.value("0.0000")),
                                                taxExempt: Optional(Nullable<String>.value("false")),
                                                unitPrice: Optional(Nullable<String>.value("180.0000")),
                                                quantity: Optional(Nullable<String>.value("2"))
                                            )
                                        ]),
                                        effectiveTaxMode: Optional("NET"),
                                        dateLimitsEnabled: Optional(false),
                                        discountTiers: Optional([
                                            QuoteItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem(
                                                min: Optional(1),
                                                withTaxUnitNetPrice: Optional(180),
                                                withoutTaxUnitNetPrice: Optional(180),
                                                withoutTaxUnitDiscountAmount: Optional(20),
                                                withTaxUnitDiscountAmount: Optional(20),
                                                discountPercent: Optional(10),
                                                type: Optional("VOLUME_PERCENT_OFF")
                                            )
                                        ]),
                                        discounts: Optional([
                                            DiscountApplied(
                                                discountType: Optional("VOLUME_PERCENT_OFF"),
                                                discountDuration: Optional(5),
                                                discountPath: Optional("add-on-subscription"),
                                                discountUnitAmount: Optional(20),
                                                discountPercent: Optional(10)
                                            )
                                        ]),
                                        withTaxStoreCurrencyExtendedNetPrice: Optional(360),
                                        withTaxUsdExtendedNetPrice: Optional(360),
                                        taxCode: Optional("DV021010"),
                                        taxFormat: Optional("DIGITAL_ONLY"),
                                        pricingPlanRenew: Optional("auto"),
                                        customPrice: Optional(false),
                                        paidTrial: Optional(false),
                                        paymentRequired: Optional(true),
                                        reactivationEnabled: Optional(false),
                                        reactivationExpirationDays: Optional(0),
                                        taxExemptedUnitAmount: Optional(0),
                                        taxExemptedExtendedAmount: Optional(0),
                                        withoutTaxExemptionUnitNetPrice: Optional(180),
                                        withoutTaxExemptionUnitListPrice: Optional(200),
                                        quantity: Optional(2),
                                        discountPath: Optional("add-on-subscription")
                                    )
                                ])
                            )
                        ])
                    )),
                    quantityBehavior: Optional("allow"),
                    quantityDefault: Optional(1),
                    discountDuration: Optional(5),
                    cancellationChoice: Optional("AFTER_LAST_NOTIFICATION"),
                    startNewTerm: Optional(false),
                    subscriptionCancelDisabled: Optional(false),
                    notifications: Optional([
                        QuoteItemsItemNotificationsItem(
                            notificationType: Optional("TRIAL_CONVERSION_REMINDER"),
                            enabled: Optional(false),
                            intervals: Optional([
                                QuoteItemsItemNotificationsItemIntervalsItem(
                                    intervalUnit: Optional("day"),
                                    intervalLength: Optional(3)
                                )
                            ]),
                            firstIntervalUnit: Optional("day"),
                            firstIntervalLength: Optional(3)
                        )
                    ]),
                    productDescriptions: Optional(QuoteItemsItemProductDescriptions(
                        display: Optional(QuoteItemsItemProductDescriptionsDisplay(
                            en: Optional("Add-on Subscription")
                        )),
                        summary: Optional(QuoteItemsItemProductDescriptionsSummary(
                            en: Optional("This is my product summary")
                        ))
                    ))
                )
            ]),
            name: Optional("Name of the quote"),
            notes: Optional(Nullable<String>.value("notes")),
            netTermsDays: Optional(30),
            quoteUrl: Optional("https://test.onfastspring.com/popup-defaultB2B/account/order/quote/AB1CD23EFG45H6IJKLMNOPQ78R9S"),
            recipient: Optional(QuoteRecipient(
                company: Optional(Nullable<String>.value("Example Company")),
                email: Optional("jane.doe@example.com"),
                first: Optional("Jane"),
                last: Optional("Doe"),
                phone: Optional("5555551234"),
                userId: Optional(Nullable<String>.value("userId"))
            )),
            recipientAddress: Optional(QuoteRecipientAddress(
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional(Nullable<String>.value("addressLine2")),
                city: Optional("Example City"),
                country: Optional("US"),
                postalCode: Optional("12345"),
                region: Optional("California")
            )),
            siteId: Optional("aB0CdEFGHIjK"),
            status: Optional(QuoteStatus.open),
            statusHistory: Optional([
                QuoteStatusHistoryItem(
                    statusUpdatedTo: Optional("EXPIRED"),
                    statusUpdatedByFullName: Optional("SYSTEM SYSTEM"),
                    statusUpdatedByEmail: Optional("SYSTEM"),
                    statusUpdatedOn: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601))
                )
            ]),
            subtotal: Optional(400),
            subtotalDisplay: Optional("$400.00"),
            subtotalInPayoutCurrency: Optional(400),
            subtotalInPayoutCurrencyDisplay: Optional("$400.00"),
            tags: Optional([
                QuoteTagsItem(
                    key: Optional("tag-key"),
                    value: Optional("Tag Value")
                )
            ]),
            tax: Optional(0),
            taxRate: Optional(0),
            taxType: Optional("TAX"),
            total: Optional(360),
            totalDisplay: Optional("$360.00"),
            totalInPayoutCurrency: Optional(360),
            totalInPayoutCurrencyDisplay: Optional("$360.00"),
            updated: Optional(try! Date("2026-10-10T00:04:24Z", strategy: .iso8601)),
            taxId: Optional(Nullable<String>.value("BE09999999XX")),
            source: Optional("MANAGER"),
            sourceIp: Optional(Nullable<String>.value("198.51.100.45")),
            orderReference: Optional(Nullable<String>.value("AB1234567-8910-11121")),
            isGrossTax: Optional(false),
            invoiceId: Optional(Nullable<String>.value("AB12CDE35FGHIJKLMN6OPQRSTUV"))
        )
        let response = try await client.quotes.cancel(
            quoteId: "AB1CD23EFG45H6IJKLMNOPQ78R9S",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}