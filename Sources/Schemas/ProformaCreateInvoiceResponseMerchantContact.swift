import Foundation

/// Merchant contact details.
public struct ProformaCreateInvoiceResponseMerchantContact: Codable, Hashable, Sendable {
    /// Name of the merchant.
    public let merchantName: String?
    /// Address of the merchant.
    public let merchantAddress: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        merchantName: String? = nil,
        merchantAddress: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.merchantName = merchantName
        self.merchantAddress = merchantAddress
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.merchantName = try container.decodeIfPresent(String.self, forKey: .merchantName)
        self.merchantAddress = try container.decodeIfPresent(String.self, forKey: .merchantAddress)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.merchantName, forKey: .merchantName)
        try container.encodeIfPresent(self.merchantAddress, forKey: .merchantAddress)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case merchantName
        case merchantAddress
    }
}