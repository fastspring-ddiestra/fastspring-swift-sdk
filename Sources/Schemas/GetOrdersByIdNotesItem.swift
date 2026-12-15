import Foundation

public struct GetOrdersByIdNotesItem: Codable, Hashable, Sendable {
    /// The note text.
    public let note: String?
    /// Email of the user who added the note.
    public let creator: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        note: String? = nil,
        creator: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.note = note
        self.creator = creator
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.note = try container.decodeIfPresent(String.self, forKey: .note)
        self.creator = try container.decodeIfPresent(String.self, forKey: .creator)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.note, forKey: .note)
        try container.encodeIfPresent(self.creator, forKey: .creator)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case note
        case creator
    }
}