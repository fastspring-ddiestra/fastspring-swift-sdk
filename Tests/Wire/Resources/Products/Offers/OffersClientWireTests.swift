import Foundation
import Testing
import DFS

@Suite("OffersClient Wire Tests") struct OffersClientWireTests {
    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "products": [
                    {
                      "action": "products.offers.get",
                      "result": "success",
                      "product": "basic-laptop",
                      "offers": [
                        {
                          "type": "cross-sell",
                          "display": {
                            "en": "Discover our complementary products to maximize your results."
                          },
                          "items": [
                            "wireless-mouse",
                            "keyboard-cover"
                          ]
                        },
                        {
                          "type": "addon",
                          "display": {
                            "en": "Enhance your experience with additional features."
                          },
                          "items": [
                            "extra-storage"
                          ]
                        },
                        {
                          "type": "upsell",
                          "display": {
                            "en": "Upgrade to the premium version for more features."
                          },
                          "items": [
                            "premium-laptop"
                          ]
                        },
                        {
                          "type": "downsell",
                          "display": {
                            "en": "Switch to a more affordable version of the product."
                          },
                          "items": [
                            "basic-laptop"
                          ]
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
        let expectedResponse = GetAllOffersforProductByOfferTypeSuccessResponse(
            products: Optional([
                GetAllOffersforProductByOfferTypeSuccessResponseProductsItem(
                    action: Optional("products.offers.get"),
                    result: Optional("success"),
                    product: Optional("basic-laptop"),
                    offers: Optional([
                        GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItem(
                            type: Optional(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType.crossSell),
                            display: Optional(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay(
                                en: Optional("Discover our complementary products to maximize your results.")
                            )),
                            items: Optional([
                                "wireless-mouse",
                                "keyboard-cover"
                            ])
                        ),
                        GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItem(
                            type: Optional(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType.addon),
                            display: Optional(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay(
                                en: Optional("Enhance your experience with additional features.")
                            )),
                            items: Optional([
                                "extra-storage"
                            ])
                        ),
                        GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItem(
                            type: Optional(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType.upsell),
                            display: Optional(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay(
                                en: Optional("Upgrade to the premium version for more features.")
                            )),
                            items: Optional([
                                "premium-laptop"
                            ])
                        ),
                        GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItem(
                            type: Optional(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType.downsell),
                            display: Optional(GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay(
                                en: Optional("Switch to a more affordable version of the product.")
                            )),
                            items: Optional([
                                "basic-laptop"
                            ])
                        )
                    ])
                )
            ])
        )
        let response = try await client.products.offers.retrieve(
            productPath: "basic-laptop",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "product": "premium-keyboard",
                  "action": "products.offers.create",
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
        let expectedResponse = ProductOffersResponses(
            product: Optional("premium-keyboard"),
            action: Optional("products.offers.create"),
            result: Optional("success")
        )
        let response = try await client.products.offers.createOrUpdate(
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
                  "product": "premium-keyboard",
                  "action": "products.offers.update",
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
        let expectedResponse = ProductOffersResponses(
            product: Optional("premium-keyboard"),
            action: Optional("products.offers.update"),
            result: Optional("success")
        )
        let response = try await client.products.offers.createOrUpdate(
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
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}