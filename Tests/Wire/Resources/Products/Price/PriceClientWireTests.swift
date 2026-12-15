import Foundation
import Testing
import DFS

@Suite("PriceClient Wire Tests") struct PriceClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "page": 1,
                  "limit": 1,
                  "nextPage": 2,
                  "products": [
                    {
                      "action": "product.price.getall",
                      "result": "success",
                      "product": "basic-laptop",
                      "pricing": {
                        "US": {
                          "currency": "USD",
                          "price": 600,
                          "display": "$600.00",
                          "discountReason": {
                            "en": "Seasonal Promotion"
                          },
                          "discountPeriodCount": 3,
                          "available": {
                            "start": "2025-01-01",
                            "end": "2025-12-31"
                          },
                          "setupFeePrice": 100,
                          "setupFeePriceDisplay": "$100.00",
                          "setupFeeReason": {
                            "en": "One-time Setup Fee"
                          }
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
        let expectedResponse = GetAllProductPriceSuccessResponse(
            page: Optional(1),
            limit: Optional(1),
            nextPage: Optional(2),
            products: Optional([
                GetAllProductPriceSuccessResponseProductsItem(
                    action: Optional("product.price.getall"),
                    result: Optional("success"),
                    product: Optional("basic-laptop"),
                    pricing: Optional(GetAllProductPriceSuccessResponseProductsItemPricing(
                        us: Optional(GetAllProductPriceSuccessResponseProductsItemPricingUs(
                            currency: Optional("USD"),
                            price: Optional(600),
                            display: Optional("$600.00"),
                            discountReason: Optional(GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountReason.stringToStringDictionary(
                                [
                                    "en": "Seasonal Promotion"
                                ]
                            )),
                            discountPeriodCount: Optional(GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount.int(
                                3
                            )),
                            available: Optional(GetAllProductPriceSuccessResponseProductsItemPricingUsAvailable(
                                start: Optional("2025-01-01"),
                                end: Optional("2025-12-31")
                            )),
                            setupFeePrice: Optional(100),
                            setupFeePriceDisplay: Optional("$100.00"),
                            setupFeeReason: Optional(GetAllProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason(
                                en: Optional("One-time Setup Fee")
                            ))
                        ))
                    ))
                )
            ])
        )
        let response = try await client.products.price.list(
            country: "US",
            currency: "USD",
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
                  "page": 1,
                  "limit": 50,
                  "products": [
                    {
                      "action": "product.price.get",
                      "result": "success",
                      "product": "basic-laptop",
                      "pricing": {
                        "US": {
                          "currency": "USD",
                          "price": 600,
                          "display": "$600.00",
                          "discountReason": {
                            "en": "Seasonal Promotion"
                          },
                          "discountPeriodCount": 3,
                          "available": {
                            "start": "2025-01-01",
                            "end": "2025-12-31"
                          },
                          "setupFeePrice": 100,
                          "setupFeePriceDisplay": "$100.00",
                          "setupFeeReason": {
                            "en": "One-time Setup Fee"
                          }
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
        let expectedResponse = GetProductPriceSuccessResponse(
            page: Optional(1),
            limit: Optional(50),
            products: Optional([
                GetProductPriceSuccessResponseProductsItem(
                    action: Optional("product.price.get"),
                    result: Optional("success"),
                    product: Optional("basic-laptop"),
                    pricing: Optional(GetProductPriceSuccessResponseProductsItemPricing(
                        us: Optional(GetProductPriceSuccessResponseProductsItemPricingUs(
                            currency: Optional("USD"),
                            price: Optional(600),
                            display: Optional("$600.00"),
                            discountReason: Optional(GetProductPriceSuccessResponseProductsItemPricingUsDiscountReason.stringToStringDictionary(
                                [
                                    "en": "Seasonal Promotion"
                                ]
                            )),
                            discountPeriodCount: Optional(GetProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount.int(
                                3
                            )),
                            available: Optional(GetProductPriceSuccessResponseProductsItemPricingUsAvailable(
                                start: Optional("2025-01-01"),
                                end: Optional("2025-12-31")
                            )),
                            setupFeePrice: Optional(100),
                            setupFeePriceDisplay: Optional("$100.00"),
                            setupFeeReason: Optional(GetProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason(
                                en: Optional("One-time Setup Fee")
                            ))
                        ))
                    ))
                )
            ])
        )
        let response = try await client.products.price.retrieve(
            productPath: "basic-laptop",
            country: "US",
            currency: "USD",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}