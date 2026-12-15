import Foundation

public struct Proforma404ResponseError: Codable, Hashable, Sendable {
    /// Specific error message.
    public let subscriptionsProformaInvoice: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptionsProformaInvoice: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptionsProformaInvoice = subscriptionsProformaInvoice
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptionsProformaInvoice = try container.decodeIfPresent(String.self, forKey: .subscriptionsProformaInvoice)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.subscriptionsProformaInvoice, forKey: .subscriptionsProformaInvoice)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscriptionsProformaInvoice = "subscriptions.proforma.invoice"
    }
}