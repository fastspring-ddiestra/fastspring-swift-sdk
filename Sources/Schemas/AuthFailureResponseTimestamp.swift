import Foundation

/// When the request was rejected. The invoice service returns epoch milliseconds (for example `1795609058048`); the quote and data services return an ISO 8601 string (for example `2026-11-25T12:17:33.195+00:00`).
public enum AuthFailureResponseTimestamp: Codable, Hashable, Sendable {
    /// Epoch milliseconds (invoice service).
    case int64(Int64)
    /// ISO 8601 timestamp (quote and data services).
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Int64.self) {
            self = .int64(value)
        } else if let value = try? container.decode(String.self) {
            self = .string(value)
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
        case .int64(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        }
    }
}