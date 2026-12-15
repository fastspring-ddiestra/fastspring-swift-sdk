import Foundation

public enum GetAllSubscriptionsInstancesResponseSubscriptionsItem: Codable, Hashable, Sendable {
    /// Subscription ID string (returned when no query parameters were supplied).
    case string(String)
    case getASubscriptionResponse(GetASubscriptionResponse)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode(GetASubscriptionResponse.self) {
            self = .getASubscriptionResponse(value)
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
        case .string(let value):
            try container.encode(value)
        case .getASubscriptionResponse(let value):
            try container.encode(value)
        }
    }
}