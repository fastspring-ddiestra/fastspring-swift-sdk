import Foundation

public final class DataClient: Sendable {
    public let v1: V1Client
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.v1 = V1Client(config: config)
        self.httpClient = HTTPClient(config: config)
    }
}