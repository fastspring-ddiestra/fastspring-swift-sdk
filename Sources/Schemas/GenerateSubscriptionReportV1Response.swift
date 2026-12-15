import Foundation

public enum GenerateSubscriptionReportV1Response: Codable, Hashable, Sendable {
    case postSubscriptionSyncResponse(PostSubscriptionSyncResponse)
    case postSubscriptionAsyncResponse(PostSubscriptionAsyncResponse)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(PostSubscriptionSyncResponse.self) {
            self = .postSubscriptionSyncResponse(value)
        } else if let value = try? container.decode(PostSubscriptionAsyncResponse.self) {
            self = .postSubscriptionAsyncResponse(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .postSubscriptionSyncResponse(let value):
            try container.encode(value)
        case .postSubscriptionAsyncResponse(let value):
            try container.encode(value)
        }
    }
}