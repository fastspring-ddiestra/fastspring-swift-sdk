import Foundation

public struct QueryResponseRequestSorting: Codable, Hashable, Sendable {
    /// Field to sort by. Options include:
    /// - `creationTime`: Time the survey was submitted
    /// - `reasonId`: Cancel reason ID
    public let field: QueryResponseRequestSortingField?
    /// Sort direction.
    public let order: QueryResponseRequestSortingOrder?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        field: QueryResponseRequestSortingField? = nil,
        order: QueryResponseRequestSortingOrder? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.field = field
        self.order = order
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.field = try container.decodeIfPresent(QueryResponseRequestSortingField.self, forKey: .field)
        self.order = try container.decodeIfPresent(QueryResponseRequestSortingOrder.self, forKey: .order)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.field, forKey: .field)
        try container.encodeIfPresent(self.order, forKey: .order)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case field
        case order
    }
}