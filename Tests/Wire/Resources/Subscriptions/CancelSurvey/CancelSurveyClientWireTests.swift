import Foundation
import Testing
import DFS

@Suite("CancelSurveyClient Wire Tests") struct CancelSurveyClientWireTests {
    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "language": "en",
                  "site": "ABC0DE1GHIJ2",
                  "subscription": {
                    "subscriptionId": "1abc2DE_FGhIjKLm3NoPQR",
                    "product": {
                      "path": "furious-falcon",
                      "displayName": "Furious Falcon"
                    }
                  },
                  "reasons": [
                    {
                      "id": "5",
                      "name": "integration",
                      "displayName": "Integration",
                      "enabled": true,
                      "description": "It doesn't work well with my existing tools or systems."
                    },
                    {
                      "id": "6",
                      "name": "alternative",
                      "displayName": "Alternative",
                      "enabled": true,
                      "description": "I switched to a different product or needed missing features."
                    },
                    {
                      "id": "7",
                      "name": "other",
                      "displayName": "Other",
                      "enabled": true,
                      "description": "Other"
                    }
                  ],
                  "cancelSurvey": {
                    "reasonId": "6",
                    "name": "alternative",
                    "displayName": "Alternative",
                    "description": "I switched to a different product or needed missing features.",
                    "feedbackText": "Switching to a competitor with better integration.",
                    "lang": "en"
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
        let expectedResponse = CancelSurveyResponse(
            language: Optional("en"),
            site: Optional("ABC0DE1GHIJ2"),
            subscription: Optional(CancelSurveyResponseSubscription(
                subscriptionId: Optional("1abc2DE_FGhIjKLm3NoPQR"),
                product: Optional(CancelSurveyResponseSubscriptionProduct(
                    path: Optional("furious-falcon"),
                    displayName: Optional("Furious Falcon")
                ))
            )),
            reasons: Optional([
                CancelReason(
                    id: Optional(CancelReasonId.five),
                    name: Optional(CancelReasonName.integration),
                    displayName: Optional("Integration"),
                    enabled: Optional(true),
                    description: Optional("It doesn't work well with my existing tools or systems.")
                ),
                CancelReason(
                    id: Optional(CancelReasonId.six),
                    name: Optional(CancelReasonName.alternative),
                    displayName: Optional("Alternative"),
                    enabled: Optional(true),
                    description: Optional("I switched to a different product or needed missing features.")
                ),
                CancelReason(
                    id: Optional(CancelReasonId.seven),
                    name: Optional(CancelReasonName.other),
                    displayName: Optional("Other"),
                    enabled: Optional(true),
                    description: Optional("Other")
                )
            ]),
            cancelSurvey: Optional(CancelSurveyRecord(
                reasonId: Optional("6"),
                name: Optional("alternative"),
                displayName: Optional("Alternative"),
                description: Optional("I switched to a different product or needed missing features."),
                feedbackText: Optional("Switching to a competitor with better integration."),
                lang: Optional("en")
            ))
        )
        let response = try await client.subscriptions.cancelSurvey.retrieve(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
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
                  "language": "en",
                  "site": "ABC0DE1GHIJ2",
                  "subscription": {
                    "subscriptionId": "1abc2DE_FGhIjKLm3NoPQR",
                    "product": {
                      "path": "fastspring-falcon",
                      "displayName": "FastSpring Falcon"
                    }
                  },
                  "reasons": [
                    {
                      "id": "1",
                      "name": "cost",
                      "displayName": "Alternative",
                      "enabled": true,
                      "description": "I switched to a different product or needed missing features."
                    }
                  ],
                  "cancelSurvey": {
                    "reasonId": "6",
                    "name": "alternative",
                    "displayName": "Alternative",
                    "description": "I switched to a different product or needed missing features.",
                    "feedbackText": "Switching to a competitor with better integration.",
                    "lang": "en"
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
        let expectedResponse = CancelSurveyResponse(
            language: Optional("en"),
            site: Optional("ABC0DE1GHIJ2"),
            subscription: Optional(CancelSurveyResponseSubscription(
                subscriptionId: Optional("1abc2DE_FGhIjKLm3NoPQR"),
                product: Optional(CancelSurveyResponseSubscriptionProduct(
                    path: Optional("fastspring-falcon"),
                    displayName: Optional("FastSpring Falcon")
                ))
            )),
            reasons: Optional([
                CancelReason(
                    id: Optional(CancelReasonId.one),
                    name: Optional(CancelReasonName.cost),
                    displayName: Optional("Alternative"),
                    enabled: Optional(true),
                    description: Optional("I switched to a different product or needed missing features.")
                )
            ]),
            cancelSurvey: Optional(CancelSurveyRecord(
                reasonId: Optional("6"),
                name: Optional("alternative"),
                displayName: Optional("Alternative"),
                description: Optional("I switched to a different product or needed missing features."),
                feedbackText: Optional("Switching to a competitor with better integration."),
                lang: Optional("en")
            ))
        )
        let response = try await client.subscriptions.cancelSurvey.retrieve(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}