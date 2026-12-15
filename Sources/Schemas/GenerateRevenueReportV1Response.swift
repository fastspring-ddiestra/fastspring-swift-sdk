import Foundation

public enum GenerateRevenueReportV1Response: Codable, Hashable, Sendable {
    case postRevenueSyncResponse(PostRevenueSyncResponse)
    case postRevenueAsyncResponse(PostRevenueAsyncResponse)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(PostRevenueSyncResponse.self) {
            self = .postRevenueSyncResponse(value)
        } else if let value = try? container.decode(PostRevenueAsyncResponse.self) {
            self = .postRevenueAsyncResponse(value)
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
        case .postRevenueSyncResponse(let value):
            try container.encode(value)
        case .postRevenueAsyncResponse(let value):
            try container.encode(value)
        }
    }
}