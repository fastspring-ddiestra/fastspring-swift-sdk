import Foundation
import Testing
import DFS

@Suite("WebhooksClient Wire Tests") struct WebhooksClientWireTests {
    @Test func updateKeySecret1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "url": "https://example.com/webhook-endpoint",
                  "action": "webhooks.update",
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
        let expectedResponse = UpdateKeySecretWebhooksResponse(
            url: Optional("https://example.com/webhook-endpoint"),
            action: Optional("webhooks.update"),
            result: Optional("success")
        )
        let response = try await client.webhooks.updateKeySecret(
            request: .init(
                url: "https://example.com/webhook-endpoint",
                hmacSecret: "newHmacSecret123456789"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}