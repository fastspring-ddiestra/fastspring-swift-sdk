import Foundation
import Testing
import DFS

@Suite("ResponseClient Wire Tests") struct ResponseClientWireTests {
    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "2cDfgHIjKLmNOPqRs_tUV",
                  "reasonId": "7",
                  "name": "other",
                  "displayName": "Other",
                  "description": "Other",
                  "feedbackText": "Optional feedback text",
                  "lang": "en"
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
        let expectedResponse = CreateResponseResponse(
            id: Optional("2cDfgHIjKLmNOPqRs_tUV"),
            reasonId: Optional("7"),
            name: Optional("other"),
            displayName: Optional("Other"),
            description: Optional("Other"),
            feedbackText: Optional("Optional feedback text"),
            lang: Optional("en")
        )
        let response = try await client.subscriptions.cancelSurvey.response.create(
            request: .init(
                subscription: "aBCDE12fGH3iJkL4mNOpqr",
                cancelSurvey: CreateResponseRequestCancelSurvey(
                    reasonId: .one
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func query1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "totalRecords": 3,
                  "totalPages": 1,
                  "surveys": [
                    {
                      "id": "2cDfgHIjKLmNOPqRs_tUV",
                      "subscriptionId": "aBCDE12fGH3iJkL4mNOpqr",
                      "reasonId": "7",
                      "name": "other",
                      "displayName": "Other",
                      "lang": "en",
                      "description": "Other",
                      "feedbackText": "We decided to switch to another tool that better meets our integration needs.",
                      "site": "ABC0DE1GHIJ2",
                      "productPath": "fastspring-falcon",
                      "creationTime": "Tue Mar 25 17:27:52 UTC 2025"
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
        let expectedResponse = QueryResponseResponse(
            totalRecords: Optional(3),
            totalPages: Optional(1),
            surveys: Optional([
                QueryResponseResponseSurveysItem(
                    id: Optional("2cDfgHIjKLmNOPqRs_tUV"),
                    subscriptionId: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                    reasonId: Optional("7"),
                    name: Optional("other"),
                    displayName: Optional("Other"),
                    lang: Optional("en"),
                    description: Optional("Other"),
                    feedbackText: Optional("We decided to switch to another tool that better meets our integration needs."),
                    site: Optional("ABC0DE1GHIJ2"),
                    productPath: Optional("fastspring-falcon"),
                    creationTime: Optional("Tue Mar 25 17:27:52 UTC 2025")
                )
            ])
        )
        let response = try await client.subscriptions.cancelSurvey.response.query(
            request: .init(
                startDate: try! Date("2025-01-01T00:00:00Z", strategy: .iso8601),
                endDate: try! Date("2026-01-31T23:59:59Z", strategy: .iso8601),
                pagination: QueryResponseRequestPagination(
                    limit: 30,
                    offset: 0
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}