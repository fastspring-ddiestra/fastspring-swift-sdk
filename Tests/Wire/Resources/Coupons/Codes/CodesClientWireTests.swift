import Foundation
import Testing
import DFS

@Suite("CodesClient Wire Tests") struct CodesClientWireTests {
    @Test func list1() async throws -> Void {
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
        let expectedResponse = CouponCodesResponse(
            coupon: Optional("summer-sale-2026"),
            codes: Optional([
                "SUMMER10",
                "SUMMER20",
                "SUMMER30"
            ])
        )
        let response = try await client.coupons.codes.list(
            couponId: "summer-sale-2026",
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
                  "codes deleted": [
                    "SUMMER10",
                    "SUMMER20",
                    "SUMMER30"
                  ],
                  "action": "delete coupon codes",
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
        let expectedResponse = DeleteCodesSuccessResponse(
            coupon: Optional("summer-sale-2026"),
            codesDeleted: Optional([
                "SUMMER10",
                "SUMMER20",
                "SUMMER30"
            ]),
            action: Optional("delete coupon codes"),
            result: Optional(DeleteCodesSuccessResponseResult.success),
            error: Optional("Coupon does not exist.")
        )
        let response = try await client.coupons.codes.delete(
            couponId: "summer-sale-2026",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}