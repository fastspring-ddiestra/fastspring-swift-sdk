import Foundation

public struct QueryResponseResponseSurveysItem: Codable, Hashable, Sendable {
    /// Unique ID of the cancel survey response.
    public let id: String?
    /// ID of the subscription associated with the response.
    public let subscriptionId: String?
    /// ID of the cancel reason.
    public let reasonId: String?
    /// Predefined name for the cancel reason.
    public let name: String?
    /// Label shown to the user.
    public let displayName: String?
    /// Language code used for the survey.
    public let lang: String?
    /// Long-form explanation of the cancel reason.
    public let description: String?
    /// Freeform feedback text submitted with the survey.
    public let feedbackText: String?
    /// ID of the site associated with the subscription.
    public let site: String?
    /// Product path of the canceled subscription.
    public let productPath: String?
    /// Timestamp when the cancel survey response was created.
    public let creationTime: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        subscriptionId: String? = nil,
        reasonId: String? = nil,
        name: String? = nil,
        displayName: String? = nil,
        lang: String? = nil,
        description: String? = nil,
        feedbackText: String? = nil,
        site: String? = nil,
        productPath: String? = nil,
        creationTime: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.subscriptionId = subscriptionId
        self.reasonId = reasonId
        self.name = name
        self.displayName = displayName
        self.lang = lang
        self.description = description
        self.feedbackText = feedbackText
        self.site = site
        self.productPath = productPath
        self.creationTime = creationTime
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.subscriptionId = try container.decodeIfPresent(String.self, forKey: .subscriptionId)
        self.reasonId = try container.decodeIfPresent(String.self, forKey: .reasonId)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.lang = try container.decodeIfPresent(String.self, forKey: .lang)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.feedbackText = try container.decodeIfPresent(String.self, forKey: .feedbackText)
        self.site = try container.decodeIfPresent(String.self, forKey: .site)
        self.productPath = try container.decodeIfPresent(String.self, forKey: .productPath)
        self.creationTime = try container.decodeIfPresent(String.self, forKey: .creationTime)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.subscriptionId, forKey: .subscriptionId)
        try container.encodeIfPresent(self.reasonId, forKey: .reasonId)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.displayName, forKey: .displayName)
        try container.encodeIfPresent(self.lang, forKey: .lang)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.feedbackText, forKey: .feedbackText)
        try container.encodeIfPresent(self.site, forKey: .site)
        try container.encodeIfPresent(self.productPath, forKey: .productPath)
        try container.encodeIfPresent(self.creationTime, forKey: .creationTime)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case subscriptionId
        case reasonId
        case name
        case displayName
        case lang
        case description
        case feedbackText
        case site
        case productPath
        case creationTime
    }
}