import Foundation

public enum GetAllAccountsAccountsItem: Codable, Hashable, Sendable {
    /// Account ID string (returned when no filter parameters were supplied).
    case string(String)
    case getOneAccount(GetOneAccount)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode(GetOneAccount.self) {
            self = .getOneAccount(value)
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
        case .getOneAccount(let value):
            try container.encode(value)
        }
    }
}