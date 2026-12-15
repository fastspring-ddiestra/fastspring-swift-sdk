import Foundation

public final class WebhooksClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Updates the HMAC secret for a webhook endpoint.
    ///
    ///
    /// The HMAC secret is a key used to create an encrypted hash of the webhook payload, ensuring the integrity and authenticity of messages sent to your webhook URL.
    ///
    ///
    /// Ensure your server can decrypt messages with the new HMAC key before
    /// updating. Discard the old HMAC secret after the update is completed.
    ///
    ///
    /// Visit our [Message Security](https://developer.fastspring.com/reference/message-security) section for more details on how to use this HMAC secret.
    ///
    /// ```swift
    /// import Foundation
    /// import DFS
    ///
    /// private func main() async throws {
    ///     let client = DFSClient(
    ///         username: "<username>",
    ///         password: "<password>"
    ///     )
    ///
    ///     _ = try await client.webhooks.updateKeySecret(request: .init(
    ///         url: "https://example.com/webhook-endpoint",
    ///         hmacSecret: "newHmacSecret123456789"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateKeySecret(request: Requests.UpdateKeySecretWebhooksRequest, requestOptions: RequestOptions? = nil) async throws -> UpdateKeySecretWebhooksResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/webhooks/keys",
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateKeySecretWebhooksResponse.self
        )
    }
}