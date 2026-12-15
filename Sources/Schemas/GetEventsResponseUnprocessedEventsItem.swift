import Foundation

public struct GetEventsResponseUnprocessedEventsItem: Codable, Hashable, Sendable {
    /// Identifier for the event in data array.
    public let id: String?
    /// Indicates if this event has been processed.
    public let processed: Bool?
    /// Creation timestamp of the event.
    public let created: Int64?
    public let type: EventType?
    /// Indicates if the event occurred in a live environment.
    public let live: Bool?
    /// Detailed data associated with the event.
    public let data: GetEventsResponseUnprocessedEventsItemData?
    /// Unique identifier for the specific event.
    public let event: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        processed: Bool? = nil,
        created: Int64? = nil,
        type: EventType? = nil,
        live: Bool? = nil,
        data: GetEventsResponseUnprocessedEventsItemData? = nil,
        event: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.processed = processed
        self.created = created
        self.type = type
        self.live = live
        self.data = data
        self.event = event
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.processed = try container.decodeIfPresent(Bool.self, forKey: .processed)
        self.created = try container.decodeIfPresent(Int64.self, forKey: .created)
        self.type = try container.decodeIfPresent(EventType.self, forKey: .type)
        self.live = try container.decodeIfPresent(Bool.self, forKey: .live)
        self.data = try container.decodeIfPresent(GetEventsResponseUnprocessedEventsItemData.self, forKey: .data)
        self.event = try container.decodeIfPresent(String.self, forKey: .event)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.processed, forKey: .processed)
        try container.encodeIfPresent(self.created, forKey: .created)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.live, forKey: .live)
        try container.encodeIfPresent(self.data, forKey: .data)
        try container.encodeIfPresent(self.event, forKey: .event)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case processed
        case created
        case type
        case live
        case data
        case event
    }
}