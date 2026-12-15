import Foundation

public struct CreateResponseRequestCancelSurvey: Codable, Hashable, Sendable {
    /// ID of the cancel reason selected during cancellation.
    ///
    ///
    /// If `reasonId` is provided, it overrides `reasonName`.
    ///
    ///
    /// Each ID corresponds to a predefined system reason name:
    ///   - 1 – cost
    ///   - 2 – need
    ///   - 3 – usability
    ///   - 4 – support
    ///   - 5 – integration
    ///   - 6 – alternative
    ///   - 7 – other
    public let reasonId: CreateResponseRequestCancelSurveyReasonId
    /// Optional. Used only if `reasonId` is not provided. Must exactly match a valid reason name.
    public let reasonName: CreateResponseRequestCancelSurveyReasonName?
    /// Optional freeform feedback submitted by the user.
    public let feedbackText: String?
    /// Language code used for localizing cancel reason fields.
    public let lang: CreateResponseRequestCancelSurveyLang?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        reasonId: CreateResponseRequestCancelSurveyReasonId,
        reasonName: CreateResponseRequestCancelSurveyReasonName? = nil,
        feedbackText: String? = nil,
        lang: CreateResponseRequestCancelSurveyLang? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.reasonId = reasonId
        self.reasonName = reasonName
        self.feedbackText = feedbackText
        self.lang = lang
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.reasonId = try container.decode(CreateResponseRequestCancelSurveyReasonId.self, forKey: .reasonId)
        self.reasonName = try container.decodeIfPresent(CreateResponseRequestCancelSurveyReasonName.self, forKey: .reasonName)
        self.feedbackText = try container.decodeIfPresent(String.self, forKey: .feedbackText)
        self.lang = try container.decodeIfPresent(CreateResponseRequestCancelSurveyLang.self, forKey: .lang)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.reasonId, forKey: .reasonId)
        try container.encodeIfPresent(self.reasonName, forKey: .reasonName)
        try container.encodeIfPresent(self.feedbackText, forKey: .feedbackText)
        try container.encodeIfPresent(self.lang, forKey: .lang)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case reasonId
        case reasonName
        case feedbackText
        case lang
    }
}