import Foundation

public struct EventsUpdateError400NotFoundEventsItem: Codable, Hashable, Sendable {
    /// The action performed by the API call.
    public let action: String?
    /// The unique order identifier.
    public let event: String?
    /// The result of the action (e.g., success or error).
    public let result: String?
    public let error: EventsUpdateError400NotFoundEventsItemError?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: String? = nil,
        event: String? = nil,
        result: String? = nil,
        error: EventsUpdateError400NotFoundEventsItemError? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.event = event
        self.result = result
        self.error = error
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.event = try container.decodeIfPresent(String.self, forKey: .event)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.error = try container.decodeIfPresent(EventsUpdateError400NotFoundEventsItemError.self, forKey: .error)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.event, forKey: .event)
        try container.encodeIfPresent(self.result, forKey: .result)
        try container.encodeIfPresent(self.error, forKey: .error)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case event
        case result
        case error
    }
}