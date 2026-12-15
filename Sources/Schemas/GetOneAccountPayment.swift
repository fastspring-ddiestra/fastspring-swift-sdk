import Foundation

public struct GetOneAccountPayment: Codable, Hashable, Sendable {
    /// Total of payment methods available.
    public let methods: Int?
    /// Total of active payment methods available.
    public let active: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        methods: Int? = nil,
        active: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.methods = methods
        self.active = active
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.methods = try container.decodeIfPresent(Int.self, forKey: .methods)
        self.active = try container.decodeIfPresent(Int.self, forKey: .active)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.methods, forKey: .methods)
        try container.encodeIfPresent(self.active, forKey: .active)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case methods
        case active
    }
}