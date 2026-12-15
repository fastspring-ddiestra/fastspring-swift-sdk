import Foundation

extension Requests {
    public struct TaxRequest: Codable, Hashable, Sendable {
        /// Page number for paginated results.
        public let page: Int?
        /// Maximum number of items across all groups to include per page.
        public let limit: Int?
        /// One or more country/currency groups to evaluate in a single call.
        public let groups: [TaxGroup]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            page: Int? = nil,
            limit: Int? = nil,
            groups: [TaxGroup],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.page = page
            self.limit = limit
            self.groups = groups
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.page = try container.decodeIfPresent(Int.self, forKey: .page)
            self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
            self.groups = try container.decode([TaxGroup].self, forKey: .groups)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.page, forKey: .page)
            try container.encodeIfPresent(self.limit, forKey: .limit)
            try container.encode(self.groups, forKey: .groups)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case page
            case limit
            case groups
        }
    }
}