import Foundation

extension Requests {
    public struct UpdateCoTermGroupRequest: Codable, Hashable, Sendable {
        /// The operation to perform on the group.
        public let action: UpdateCoTermGroupRequestAction
        /// Optional new name for the group.
        public let displayName: String?
        /// If true, returns an estimate without executing changes.
        public let preview: Bool?
        /// If true, executes changes immediately with proration.
        public let prorate: Bool?
        /// List of Subscription IDs to add or remove.
        public let subscriptions: [String]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            action: UpdateCoTermGroupRequestAction,
            displayName: String? = nil,
            preview: Bool? = nil,
            prorate: Bool? = nil,
            subscriptions: [String],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.action = action
            self.displayName = displayName
            self.preview = preview
            self.prorate = prorate
            self.subscriptions = subscriptions
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.action = try container.decode(UpdateCoTermGroupRequestAction.self, forKey: .action)
            self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
            self.preview = try container.decodeIfPresent(Bool.self, forKey: .preview)
            self.prorate = try container.decodeIfPresent(Bool.self, forKey: .prorate)
            self.subscriptions = try container.decode([String].self, forKey: .subscriptions)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.action, forKey: .action)
            try container.encodeIfPresent(self.displayName, forKey: .displayName)
            try container.encodeIfPresent(self.preview, forKey: .preview)
            try container.encodeIfPresent(self.prorate, forKey: .prorate)
            try container.encode(self.subscriptions, forKey: .subscriptions)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case action
            case displayName
            case preview
            case prorate
            case subscriptions
        }
    }
}