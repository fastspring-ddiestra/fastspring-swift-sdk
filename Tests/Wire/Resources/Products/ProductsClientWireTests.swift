import Foundation
import Testing
import DFS

@Suite("ProductsClient Wire Tests") struct ProductsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "products.getall",
                  "result": "success",
                  "page": 1,
                  "limit": 1,
                  "nextPage": 1,
                  "total": 0,
                  "products": [
                    "product-path-1",
                    "product-path-2",
                    "product-path-3"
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
        let expectedResponse = GetAllProducts(
            action: Optional("products.getall"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(1),
            nextPage: Optional(1),
            total: Optional(0),
            products: Optional([
                "product-path-1",
                "product-path-2",
                "product-path-3"
            ])
        )
        let response = try await client.products.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "products": [
                    {
                      "product": "new-laptop",
                      "action": "product.create",
                      "created.id": "kyCJS3ovQ4qhfjA-PPzv_g",
                      "updated.id": "kyCJS3ovQ4qhfjA-PPzv_g",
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
        let expectedResponse = CreateOrUpdateProductsResponse(
            products: Optional([
                CreateOrUpdateProductsResponseProductsItem(
                    product: Optional("new-laptop"),
                    action: Optional("product.create"),
                    createdId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    updatedId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.products.createOrUpdate(
            request: .init(products: [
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
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "products": [
                    {
                      "product": "new-laptop",
                      "action": "product.create",
                      "created.id": "kyCJS3ovQ4qhfjA-PPzv_g",
                      "updated.id": "kyCJS3ovQ4qhfjA-PPzv_g",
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
        let expectedResponse = CreateOrUpdateProductsResponse(
            products: Optional([
                CreateOrUpdateProductsResponseProductsItem(
                    product: Optional("new-laptop"),
                    action: Optional("product.create"),
                    createdId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    updatedId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.products.createOrUpdate(
            request: .init(products: [
                CreateoneormorenewproductsRequestProductsItem(
                    product: "existing-laptop",
                    display: CreateoneormorenewproductsRequestProductsItemDisplay(
                        en: "Updated Laptop Name"
                    ),
                    pricing: CreateoneormorenewproductsRequestProductsItemPricing(
                        price: CreateoneormorenewproductsRequestProductsItemPricingPrice(
                            usd: 899.99,
                            eur: 799.99
                        )
                    )
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdate3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "products": [
                    {
                      "product": "new-laptop",
                      "action": "product.create",
                      "created.id": "kyCJS3ovQ4qhfjA-PPzv_g",
                      "updated.id": "kyCJS3ovQ4qhfjA-PPzv_g",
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
        let expectedResponse = CreateOrUpdateProductsResponse(
            products: Optional([
                CreateOrUpdateProductsResponseProductsItem(
                    product: Optional("new-laptop"),
                    action: Optional("product.create"),
                    createdId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    updatedId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.products.createOrUpdate(
            request: .init(products: [
                CreateoneormorenewproductsRequestProductsItem(
                    product: "trial-plan-premium",
                    display: CreateoneormorenewproductsRequestProductsItemDisplay(
                        en: "Premium Plan Trial - No Payment Required"
                    ),
                    pricing: CreateoneormorenewproductsRequestProductsItemPricing(
                        price: CreateoneormorenewproductsRequestProductsItemPricingPrice(
                            usd: 19.99,
                            eur: 17.99
                        ),
                        trial: 30,
                        interval: .month,
                        intervalLength: 1,
                        quantityDefault: 1,
                        paymentCollected: false,
                        paidTrial: false,
                        trialPrice: CreateoneormorenewproductsRequestProductsItemPricingTrialPrice(
                            usd: 0,
                            eur: 0
                        )
                    ),
                    description: CreateoneormorenewproductsRequestProductsItemDescription(
                        summary: CreateoneormorenewproductsRequestProductsItemDescriptionSummary(
                            en: "Start your free trial of the Premium Plan today. No payment method needed."
                        )
                    )
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdate4() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "products": [
                    {
                      "product": "new-laptop",
                      "action": "product.create",
                      "created.id": "kyCJS3ovQ4qhfjA-PPzv_g",
                      "updated.id": "kyCJS3ovQ4qhfjA-PPzv_g",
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
        let expectedResponse = CreateOrUpdateProductsResponse(
            products: Optional([
                CreateOrUpdateProductsResponseProductsItem(
                    product: Optional("new-laptop"),
                    action: Optional("product.create"),
                    createdId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    updatedId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.products.createOrUpdate(
            request: .init(products: [
                CreateoneormorenewproductsRequestProductsItem(
                    product: "basic",
                    display: CreateoneormorenewproductsRequestProductsItemDisplay(
                        en: "Basic Plan"
                    ),
                    pricing: CreateoneormorenewproductsRequestProductsItemPricing(
                        price: CreateoneormorenewproductsRequestProductsItemPricingPrice(
                            usd: 9.99
                        )
                    ),
                    badge: CreateoneormorenewproductsRequestProductsItemBadge(
                        en: "Basic"
                    ),
                    rank: 2
                ),
                CreateoneormorenewproductsRequestProductsItem(
                    product: "premium",
                    display: CreateoneormorenewproductsRequestProductsItemDisplay(
                        en: "Premium Plan"
                    ),
                    pricing: CreateoneormorenewproductsRequestProductsItemPricing(
                        price: CreateoneormorenewproductsRequestProductsItemPricingPrice(
                            usd: 19.99
                        )
                    ),
                    badge: CreateoneormorenewproductsRequestProductsItemBadge(
                        en: "Best Value"
                    ),
                    rank: 1
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdate5() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "products": [
                    {
                      "product": "new-laptop",
                      "action": "product.create",
                      "created.id": "kyCJS3ovQ4qhfjA-PPzv_g",
                      "updated.id": "kyCJS3ovQ4qhfjA-PPzv_g",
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
        let expectedResponse = CreateOrUpdateProductsResponse(
            products: Optional([
                CreateOrUpdateProductsResponseProductsItem(
                    product: Optional("new-laptop"),
                    action: Optional("product.create"),
                    createdId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    updatedId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.products.createOrUpdate(
            request: .init(products: [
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
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdate6() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "products": [
                    {
                      "product": "existing-laptop",
                      "action": "product.update",
                      "created.id": "kyCJS3ovQ4qhfjA-PPzv_g",
                      "updated.id": "kyCJS3ovQ4qhfjA-PPzv_g",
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
        let expectedResponse = CreateOrUpdateProductsResponse(
            products: Optional([
                CreateOrUpdateProductsResponseProductsItem(
                    product: Optional("existing-laptop"),
                    action: Optional("product.update"),
                    createdId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    updatedId: Optional("kyCJS3ovQ4qhfjA-PPzv_g"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.products.createOrUpdate(
            request: .init(products: [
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
                  "products": [
                    {
                      "product": "premium-laptop",
                      "parent": "parent",
                      "productAppReference": "abcDEFgHiJklM1N-3OP9q",
                      "display": {
                        "en": "FastSpring Falcon"
                      },
                      "description": {
                        "summary": {
                          "en": "The original FastSpring Falcon"
                        },
                        "action": {
                          "en": "Order now and experience cutting-edge technology."
                        },
                        "full": {
                          "en": "The Premium Laptop comes with an Intel Core i9 processor, 16GB of RAM, and a 1TB SSD. It's designed for power users who demand speed and efficiency in a sleek, portable package."
                        }
                      },
                      "image": "https://image.com/furious-falcon-logo.png",
                      "sku": "sku-12345",
                      "badge": "badge",
                      "rank": 1,
                      "attributes": {
                        "key": "value"
                      },
                      "visibility": "private",
                      "quotable": true,
                      "offers": [
                        {
                          "display": {
                            "en": "Discover our complementary products to maximize your results."
                          },
                          "items": [
                            "wireless-mouse"
                          ]
                        }
                      ],
                      "fulfillments": {
                        "sub-auto-addon_file_0": {
                          "fulfillment": "sub-auto-addon_file_0",
                          "name": "File Download (signed.pdf)",
                          "display": "sub-auto-addon_file.pdf"
                        }
                      },
                      "format": "digital",
                      "taxcode": "DC020500",
                      "taxcodeDescription": "Computer software - prewritten - electronically downloaded",
                      "pricing": {
                        "trial": 2,
                        "intervalLength": 3,
                        "intervalCount": 5,
                        "quantityDefault": 1,
                        "price": {
                          "USD": 10
                        },
                        "quantityDiscounts": {
                          "30": 25
                        },
                        "dateLimitsEnabled": false,
                        "setupFee": {
                          "price": {
                            "USD": 100
                          },
                          "title": {
                            "en": "One-time Setup Fee Title"
                          }
                        },
                        "reminderNotification": {
                          "enabled": true,
                          "intervalLength": 1
                        },
                        "overdueNotification": {
                          "enabled": true,
                          "intervalLength": 1,
                          "amount": 3
                        },
                        "cancellation": {
                          "intervalLength": 1
                        }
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
        let expectedResponse = GetProductsByPth(
            products: Optional([
                GetProductsByPthProductsItem(
                    product: Optional("premium-laptop"),
                    parent: Optional("parent"),
                    productAppReference: Optional("abcDEFgHiJklM1N-3OP9q"),
                    display: Optional(GetProductsByPthProductsItemDisplay(
                        en: Optional("FastSpring Falcon")
                    )),
                    description: Optional(GetProductsByPthProductsItemDescription(
                        summary: Optional(GetProductsByPthProductsItemDescriptionSummary(
                            en: Optional("The original FastSpring Falcon")
                        )),
                        action: Optional(GetProductsByPthProductsItemDescriptionAction(
                            en: Optional("Order now and experience cutting-edge technology.")
                        )),
                        full: Optional(GetProductsByPthProductsItemDescriptionFull(
                            en: Optional("The Premium Laptop comes with an Intel Core i9 processor, 16GB of RAM, and a 1TB SSD. It's designed for power users who demand speed and efficiency in a sleek, portable package.")
                        ))
                    )),
                    image: Optional("https://image.com/furious-falcon-logo.png"),
                    sku: Optional("sku-12345"),
                    badge: Optional(Nullable<String>.value("badge")),
                    rank: Optional(Nullable<Int>.value(1)),
                    attributes: Optional([
                        "key": "value"
                    ]),
                    visibility: Optional(GetProductsByPthProductsItemVisibility.private),
                    quotable: Optional(true),
                    offers: Optional([
                        GetProductsByPthProductsItemOffersItem(
                            display: Optional(GetProductsByPthProductsItemOffersItemDisplay(
                                en: Optional("Discover our complementary products to maximize your results.")
                            )),
                            items: Optional([
                                "wireless-mouse"
                            ])
                        )
                    ]),
                    fulfillments: Optional(GetProductsByPthProductsItemFulfillments(
                        subAutoAddonFile0: Optional(GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0(
                            fulfillment: Optional("sub-auto-addon_file_0"),
                            name: Optional("File Download (signed.pdf)"),
                            display: Optional("sub-auto-addon_file.pdf")
                        ))
                    )),
                    format: Optional(GetProductsByPthProductsItemFormat.digital),
                    taxcode: Optional("DC020500"),
                    taxcodeDescription: Optional("Computer software - prewritten - electronically downloaded"),
                    pricing: Optional(GetProductsByPthProductsItemPricing(
                        trial: Optional(2),
                        intervalLength: Optional(3),
                        intervalCount: Optional(5),
                        quantityDefault: Optional(1),
                        price: Optional(GetProductsByPthProductsItemPricingPrice(
                            usd: Optional(10)
                        )),
                        quantityDiscounts: Optional([
                            "30": GetProductsByPthProductsItemPricingQuantityDiscountsValue.double(
                                25
                            )
                        ]),
                        dateLimitsEnabled: Optional(false),
                        setupFee: Optional(GetProductsByPthProductsItemPricingSetupFee(
                            price: Optional(GetProductsByPthProductsItemPricingSetupFeePrice(
                                usd: Optional(100)
                            )),
                            title: Optional(GetProductsByPthProductsItemPricingSetupFeeTitle(
                                en: Optional("One-time Setup Fee Title")
                            ))
                        )),
                        reminderNotification: Optional(GetProductsByPthProductsItemPricingReminderNotification(
                            enabled: Optional(true),
                            intervalLength: Optional(1)
                        )),
                        overdueNotification: Optional(GetProductsByPthProductsItemPricingOverdueNotification(
                            enabled: Optional(true),
                            intervalLength: Optional(1),
                            amount: Optional(3)
                        )),
                        cancellation: Optional(GetProductsByPthProductsItemPricingCancellation(
                            intervalLength: Optional(1)
                        ))
                    ))
                )
            ])
        )
        let response = try await client.products.retrieve(
            productPath: "premium-laptop",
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
                  "products": [
                    {
                      "action": "products.delete",
                      "result": "success",
                      "product": "basic-laptop"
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
        let expectedResponse = DeleteProductSuccessResponse(
            products: Optional([
                DeleteProductSuccessResponseProductsItem(
                    action: Optional("products.delete"),
                    result: Optional("success"),
                    product: Optional("basic-laptop")
                )
            ])
        )
        let response = try await client.products.delete(
            productPath: "premium-laptop",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func previewTax1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "product.tax.lookup",
                  "result": "success",
                  "page": 1,
                  "limit": 1,
                  "totalItems": 1,
                  "totalPages": 1,
                  "priceMode": "GROSS",
                  "results": [
                    {
                      "country": "US",
                      "currency": "USD",
                      "zip": "35006",
                      "totalGroupItems": 1,
                      "items": [
                        {
                          "productPath": "virtual-coaching",
                          "listPrice": 276.85,
                          "listPriceDisplay": "$276.85",
                          "tax": {
                            "jurisdiction": "US",
                            "taxCode": "DC020500",
                            "taxType": "US_SALES_TAX",
                            "taxRate": 0.08,
                            "taxPercent": 8,
                            "taxPrice": 22.15,
                            "taxPriceDisplay": "$22.15"
                          },
                          "productTotal": {
                            "total": 299,
                            "totalDisplay": "$299.00"
                          },
                          "error": {
                            "message": "The virtual product price is invalid for path: virtual-coaching"
                          }
                        }
                      ]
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
        let expectedResponse = TaxResponse(
            action: Optional("product.tax.lookup"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(1),
            totalItems: Optional(1),
            totalPages: Optional(1),
            priceMode: Optional("GROSS"),
            results: Optional([
                TaxResult(
                    country: Optional("US"),
                    currency: Optional("USD"),
                    zip: Optional("35006"),
                    totalGroupItems: Optional(1),
                    items: Optional([
                        TaxResultItem(
                            productPath: Optional("virtual-coaching"),
                            listPrice: Optional(276.85),
                            listPriceDisplay: Optional("$276.85"),
                            tax: Optional(TaxDetail(
                                jurisdiction: Optional("US"),
                                taxCode: Optional("DC020500"),
                                taxType: Optional("US_SALES_TAX"),
                                taxRate: Optional(0.08),
                                taxPercent: Optional(8),
                                taxPrice: Optional(22.15),
                                taxPriceDisplay: Optional("$22.15")
                            )),
                            productTotal: Optional(ProductTotal(
                                total: Optional(299),
                                totalDisplay: Optional("$299.00")
                            )),
                            error: Optional(TaxResultItemError(
                                message: Optional("The virtual product price is invalid for path: virtual-coaching")
                            ))
                        )
                    ])
                )
            ])
        )
        let response = try await client.products.previewTax(
            request: .init(groups: [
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
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func previewTax2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "product.tax.lookup",
                  "result": "success",
                  "page": 1,
                  "limit": 3,
                  "totalItems": 3,
                  "totalPages": 1,
                  "priceMode": "GROSS",
                  "results": [
                    {
                      "country": "US",
                      "currency": "USD",
                      "zip": "35006",
                      "totalGroupItems": 1,
                      "items": [
                        {
                          "productPath": "virtual-coaching",
                          "listPrice": 276.85,
                          "listPriceDisplay": "$276.85",
                          "tax": {
                            "jurisdiction": "US",
                            "taxCode": "DC020500",
                            "taxType": "US_SALES_TAX",
                            "taxRate": 0.08,
                            "taxPercent": 8,
                            "taxPrice": 22.15,
                            "taxPriceDisplay": "$22.15"
                          },
                          "productTotal": {
                            "total": 299,
                            "totalDisplay": "$299.00"
                          },
                          "error": {
                            "message": "The virtual product price is invalid for path: virtual-coaching"
                          }
                        }
                      ]
                    },
                    {
                      "country": "AT",
                      "currency": "EUR",
                      "zip": "35006",
                      "totalGroupItems": 2,
                      "items": [
                        {
                          "productPath": "virtual-coaching",
                          "listPrice": 249.17,
                          "listPriceDisplay": "€ 249,17",
                          "tax": {
                            "jurisdiction": "AT",
                            "taxCode": "DC020500",
                            "taxType": "VAT_TAX",
                            "taxRate": 0.2,
                            "taxPercent": 20,
                            "taxPrice": 49.83,
                            "taxPriceDisplay": "€ 49,83"
                          },
                          "productTotal": {
                            "total": 299,
                            "totalDisplay": "€ 299,00"
                          },
                          "error": {
                            "message": "The virtual product price is invalid for path: virtual-coaching"
                          }
                        },
                        {
                          "productPath": "advanced-analytics-pro",
                          "listPrice": 1095,
                          "listPriceDisplay": "€ 1 095,00",
                          "tax": {
                            "jurisdiction": "AT",
                            "taxCode": "DC020500",
                            "taxType": "VAT_TAX",
                            "taxRate": 0.2,
                            "taxPercent": 20,
                            "taxPrice": 219,
                            "taxPriceDisplay": "€ 219,00"
                          },
                          "productTotal": {
                            "total": 1314,
                            "totalDisplay": "€ 1 314,00"
                          },
                          "error": {
                            "message": "The virtual product price is invalid for path: virtual-coaching"
                          }
                        }
                      ]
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
        let expectedResponse = TaxResponse(
            action: Optional("product.tax.lookup"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(3),
            totalItems: Optional(3),
            totalPages: Optional(1),
            priceMode: Optional("GROSS"),
            results: Optional([
                TaxResult(
                    country: Optional("US"),
                    currency: Optional("USD"),
                    zip: Optional("35006"),
                    totalGroupItems: Optional(1),
                    items: Optional([
                        TaxResultItem(
                            productPath: Optional("virtual-coaching"),
                            listPrice: Optional(276.85),
                            listPriceDisplay: Optional("$276.85"),
                            tax: Optional(TaxDetail(
                                jurisdiction: Optional("US"),
                                taxCode: Optional("DC020500"),
                                taxType: Optional("US_SALES_TAX"),
                                taxRate: Optional(0.08),
                                taxPercent: Optional(8),
                                taxPrice: Optional(22.15),
                                taxPriceDisplay: Optional("$22.15")
                            )),
                            productTotal: Optional(ProductTotal(
                                total: Optional(299),
                                totalDisplay: Optional("$299.00")
                            )),
                            error: Optional(TaxResultItemError(
                                message: Optional("The virtual product price is invalid for path: virtual-coaching")
                            ))
                        )
                    ])
                ),
                TaxResult(
                    country: Optional("AT"),
                    currency: Optional("EUR"),
                    zip: Optional("35006"),
                    totalGroupItems: Optional(2),
                    items: Optional([
                        TaxResultItem(
                            productPath: Optional("virtual-coaching"),
                            listPrice: Optional(249.17),
                            listPriceDisplay: Optional("€ 249,17"),
                            tax: Optional(TaxDetail(
                                jurisdiction: Optional("AT"),
                                taxCode: Optional("DC020500"),
                                taxType: Optional("VAT_TAX"),
                                taxRate: Optional(0.2),
                                taxPercent: Optional(20),
                                taxPrice: Optional(49.83),
                                taxPriceDisplay: Optional("€ 49,83")
                            )),
                            productTotal: Optional(ProductTotal(
                                total: Optional(299),
                                totalDisplay: Optional("€ 299,00")
                            )),
                            error: Optional(TaxResultItemError(
                                message: Optional("The virtual product price is invalid for path: virtual-coaching")
                            ))
                        ),
                        TaxResultItem(
                            productPath: Optional("advanced-analytics-pro"),
                            listPrice: Optional(1095),
                            listPriceDisplay: Optional("€ 1 095,00"),
                            tax: Optional(TaxDetail(
                                jurisdiction: Optional("AT"),
                                taxCode: Optional("DC020500"),
                                taxType: Optional("VAT_TAX"),
                                taxRate: Optional(0.2),
                                taxPercent: Optional(20),
                                taxPrice: Optional(219),
                                taxPriceDisplay: Optional("€ 219,00")
                            )),
                            productTotal: Optional(ProductTotal(
                                total: Optional(1314),
                                totalDisplay: Optional("€ 1 314,00")
                            )),
                            error: Optional(TaxResultItemError(
                                message: Optional("The virtual product price is invalid for path: virtual-coaching")
                            ))
                        )
                    ])
                )
            ])
        )
        let response = try await client.products.previewTax(
            request: .init(groups: [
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
                ),
                TaxGroup(
                    country: "AT",
                    currency: "EUR",
                    items: [
                        TaxGroupItem(
                            product: "virtual-coaching",
                            pricing: TaxGroupItemPricing(
                                price: 299
                            )
                        ),
                        TaxGroupItem(
                            product: "advanced-analytics-pro"
                        )
                    ]
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func previewTax3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "product.tax.lookup",
                  "result": "success",
                  "page": 1,
                  "limit": 1,
                  "totalItems": 1,
                  "totalPages": 1,
                  "priceMode": "GROSS",
                  "results": [
                    {
                      "country": "US",
                      "currency": "USD",
                      "zip": "35006",
                      "totalGroupItems": 1,
                      "items": [
                        {
                          "productPath": "virtual-coaching",
                          "listPrice": 276.85,
                          "listPriceDisplay": "$276.85",
                          "tax": {
                            "jurisdiction": "US",
                            "taxCode": "DC020500",
                            "taxType": "US_SALES_TAX",
                            "taxRate": 0.08,
                            "taxPercent": 8,
                            "taxPrice": 22.15,
                            "taxPriceDisplay": "$22.15"
                          },
                          "productTotal": {
                            "total": 299,
                            "totalDisplay": "$299.00"
                          },
                          "error": {
                            "message": "The virtual product price is invalid for path: virtual-coaching"
                          }
                        }
                      ]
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
        let expectedResponse = TaxResponse(
            action: Optional("product.tax.lookup"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(1),
            totalItems: Optional(1),
            totalPages: Optional(1),
            priceMode: Optional("GROSS"),
            results: Optional([
                TaxResult(
                    country: Optional("US"),
                    currency: Optional("USD"),
                    zip: Optional("35006"),
                    totalGroupItems: Optional(1),
                    items: Optional([
                        TaxResultItem(
                            productPath: Optional("virtual-coaching"),
                            listPrice: Optional(276.85),
                            listPriceDisplay: Optional("$276.85"),
                            tax: Optional(TaxDetail(
                                jurisdiction: Optional("US"),
                                taxCode: Optional("DC020500"),
                                taxType: Optional("US_SALES_TAX"),
                                taxRate: Optional(0.08),
                                taxPercent: Optional(8),
                                taxPrice: Optional(22.15),
                                taxPriceDisplay: Optional("$22.15")
                            )),
                            productTotal: Optional(ProductTotal(
                                total: Optional(299),
                                totalDisplay: Optional("$299.00")
                            )),
                            error: Optional(TaxResultItemError(
                                message: Optional("The virtual product price is invalid for path: virtual-coaching")
                            ))
                        )
                    ])
                )
            ])
        )
        let response = try await client.products.previewTax(
            request: .init(groups: [
                TaxGroup(
                    country: "US",
                    currency: "USD",
                    zip: "35006",
                    items: [
                        TaxGroupItem(
                            product: "virtual-coaching"
                        )
                    ]
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}