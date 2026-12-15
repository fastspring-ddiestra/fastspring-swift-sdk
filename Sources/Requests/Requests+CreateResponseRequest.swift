import Foundation

extension Requests {
    public struct CreateResponseRequest: Codable, Hashable, Sendable {
        /// Unique ID of the subscription for which the survey is submitted.
        public let subscription: String
        public let cancelSurvey: CreateResponseRequestCancelSurvey
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            subscription: String,
            cancelSurvey: CreateResponseRequestCancelSurvey,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.subscription = subscription
            self.cancelSurvey = cancelSurvey
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.subscription = try container.decode(String.self, forKey: .subscription)
            self.cancelSurvey = try container.decode(CreateResponseRequestCancelSurvey.self, forKey: .cancelSurvey)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.subscription, forKey: .subscription)
            try container.encode(self.cancelSurvey, forKey: .cancelSurvey)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case subscription
            case cancelSurvey
        }
    }
}