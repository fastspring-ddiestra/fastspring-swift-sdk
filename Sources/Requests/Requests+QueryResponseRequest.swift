import Foundation

extension Requests {
    public struct QueryResponseRequest: Codable, Hashable, Sendable {
        /// Start of the query window (ISO 8601 format).
        public let startDate: Date
        /// End of the query window (ISO 8601 format).
        public let endDate: Date
        /// Optional filter to limit results to a specific product.
        public let productPath: String?
        public let pagination: QueryResponseRequestPagination
        public let sorting: QueryResponseRequestSorting?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            startDate: Date,
            endDate: Date,
            productPath: String? = nil,
            pagination: QueryResponseRequestPagination,
            sorting: QueryResponseRequestSorting? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.productPath = productPath
            self.pagination = pagination
            self.sorting = sorting
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.startDate = try container.decode(Date.self, forKey: .startDate)
            self.endDate = try container.decode(Date.self, forKey: .endDate)
            self.productPath = try container.decodeIfPresent(String.self, forKey: .productPath)
            self.pagination = try container.decode(QueryResponseRequestPagination.self, forKey: .pagination)
            self.sorting = try container.decodeIfPresent(QueryResponseRequestSorting.self, forKey: .sorting)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.startDate, forKey: .startDate)
            try container.encode(self.endDate, forKey: .endDate)
            try container.encodeIfPresent(self.productPath, forKey: .productPath)
            try container.encode(self.pagination, forKey: .pagination)
            try container.encodeIfPresent(self.sorting, forKey: .sorting)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case startDate
            case endDate
            case productPath
            case pagination
            case sorting
        }
    }
}