import Foundation

/// Cancel survey state of a subscription. For an active subscription the response has `reasons`
/// (the cancel reasons to display); for a subscription that was already canceled it has
/// `cancelSurvey` (the reason and feedback recorded at cancellation) instead.
public struct CancelSurveyResponse: Codable, Hashable, Sendable {
    /// Language code used for localized reason fields, or used when the cancel survey was submitted.
    public let language: String?
    /// Site identifier for the subscription.
    public let site: String?
    /// Subscription and product metadata.
    public let subscription: CancelSurveyResponseSubscription?
    /// List of cancel reasons configured for this subscription. Present only when the subscription is active.
    public let reasons: [CancelReason]?
    public let cancelSurvey: CancelSurveyRecord?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        language: String? = nil,
        site: String? = nil,
        subscription: CancelSurveyResponseSubscription? = nil,
        reasons: [CancelReason]? = nil,
        cancelSurvey: CancelSurveyRecord? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.language = language
        self.site = site
        self.subscription = subscription
        self.reasons = reasons
        self.cancelSurvey = cancelSurvey
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.site = try container.decodeIfPresent(String.self, forKey: .site)
        self.subscription = try container.decodeIfPresent(CancelSurveyResponseSubscription.self, forKey: .subscription)
        self.reasons = try container.decodeIfPresent([CancelReason].self, forKey: .reasons)
        self.cancelSurvey = try container.decodeIfPresent(CancelSurveyRecord.self, forKey: .cancelSurvey)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.site, forKey: .site)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.reasons, forKey: .reasons)
        try container.encodeIfPresent(self.cancelSurvey, forKey: .cancelSurvey)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case language
        case site
        case subscription
        case reasons
        case cancelSurvey
    }
}