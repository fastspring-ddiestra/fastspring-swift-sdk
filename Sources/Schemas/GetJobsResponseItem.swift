import Foundation

/// A single report-generation job record.
public struct GetJobsResponseItem: Codable, Hashable, Sendable {
    /// Unique identifier for the job.
    public let id: String?
    /// Current status of the job (e.g., PENDING, PROCESSING, COMPLETE, FAILED).
    public let status: String?
    /// Name assigned to the job.
    public let name: String?
    /// Timestamp when the job was created (ISO 8601). The API returns it without a time zone offset (for example `2026-11-17T14:35:19`), so it isn't typed as `date-time`.
    public let created: String?
    /// Timestamp when the job was completed (ISO 8601). The API returns it without a time zone offset (for example `2026-11-17T14:35:22`), so it isn't typed as `date-time`.
    public let completeDate: String?
    /// URL to download the report once the job is complete.
    public let downloadUrl: String?
    /// List of emails to notify upon job completion.
    public let notificationEmails: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        status: String? = nil,
        name: String? = nil,
        created: String? = nil,
        completeDate: String? = nil,
        downloadUrl: String? = nil,
        notificationEmails: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.status = status
        self.name = name
        self.created = created
        self.completeDate = completeDate
        self.downloadUrl = downloadUrl
        self.notificationEmails = notificationEmails
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.created = try container.decodeIfPresent(String.self, forKey: .created)
        self.completeDate = try container.decodeIfPresent(String.self, forKey: .completeDate)
        self.downloadUrl = try container.decodeIfPresent(String.self, forKey: .downloadUrl)
        self.notificationEmails = try container.decodeIfPresent([String].self, forKey: .notificationEmails)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.created, forKey: .created)
        try container.encodeIfPresent(self.completeDate, forKey: .completeDate)
        try container.encodeIfPresent(self.downloadUrl, forKey: .downloadUrl)
        try container.encodeIfPresent(self.notificationEmails, forKey: .notificationEmails)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case status
        case name
        case created
        case completeDate
        case downloadUrl
        case notificationEmails
    }
}