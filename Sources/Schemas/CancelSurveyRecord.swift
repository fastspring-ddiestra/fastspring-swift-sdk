import Foundation

/// The cancel survey the customer submitted. Empty when the subscription was canceled without a survey response.
public struct CancelSurveyRecord: Codable, Hashable, Sendable {
    /// ID of the cancel reason.
    public let reasonId: String?
    /// Name of the cancel reason.
    public let name: String?
    /// Display name of the cancel reason shown to users.
    public let displayName: String?
    /// Long-form explanation of the cancel reason.
    public let description: String?
    /// Freeform feedback provided by the customer.
    public let feedbackText: String?
    /// ISO 639-1 language code of the survey.
    public let lang: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        reasonId: String? = nil,
        name: String? = nil,
        displayName: String? = nil,
        description: String? = nil,
        feedbackText: String? = nil,
        lang: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.reasonId = reasonId
        self.name = name
        self.displayName = displayName
        self.description = description
        self.feedbackText = feedbackText
        self.lang = lang
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.reasonId = try container.decodeIfPresent(String.self, forKey: .reasonId)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.feedbackText = try container.decodeIfPresent(String.self, forKey: .feedbackText)
        self.lang = try container.decodeIfPresent(String.self, forKey: .lang)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.reasonId, forKey: .reasonId)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.displayName, forKey: .displayName)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.feedbackText, forKey: .feedbackText)
        try container.encodeIfPresent(self.lang, forKey: .lang)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case reasonId
        case name
        case displayName
        case description
        case feedbackText
        case lang
    }
}