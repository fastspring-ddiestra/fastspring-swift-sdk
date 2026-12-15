import Foundation

extension Requests {
    public struct CreateProformaInvoiceRequest: Codable, Hashable, Sendable {
        /// Unique identifier for the subscription.
        public let subscription: String
        /// The product identifier.
        public let product: String
        /// Indicates whether the invoice should account for proration.
        ///
        /// If you set prorate to `false`, FastSpring generates a proforma invoice that reflects changes that will take effect at the next renewal date.
        ///
        /// If you set prorate to `true`, FastSpring generates a proforma invoice that reflects changes that will take effect immediately.
        ///
        /// Note: Prorated invoices are only valid for one day, as the amount adjusts daily based on the remaining time until the next renewal.
        public let prorate: Bool
        /// The new quantity for the subscription.
        public let quantity: Int
        /// The language code for the response.
        public let language: CreateProformaInvoiceRequestLanguage?
        public let pricing: CreateProformaInvoiceRequestPricing?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            subscription: String,
            product: String,
            prorate: Bool,
            quantity: Int,
            language: CreateProformaInvoiceRequestLanguage? = nil,
            pricing: CreateProformaInvoiceRequestPricing? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.subscription = subscription
            self.product = product
            self.prorate = prorate
            self.quantity = quantity
            self.language = language
            self.pricing = pricing
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.subscription = try container.decode(String.self, forKey: .subscription)
            self.product = try container.decode(String.self, forKey: .product)
            self.prorate = try container.decode(Bool.self, forKey: .prorate)
            self.quantity = try container.decode(Int.self, forKey: .quantity)
            self.language = try container.decodeIfPresent(CreateProformaInvoiceRequestLanguage.self, forKey: .language)
            self.pricing = try container.decodeIfPresent(CreateProformaInvoiceRequestPricing.self, forKey: .pricing)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.subscription, forKey: .subscription)
            try container.encode(self.product, forKey: .product)
            try container.encode(self.prorate, forKey: .prorate)
            try container.encode(self.quantity, forKey: .quantity)
            try container.encodeIfPresent(self.language, forKey: .language)
            try container.encodeIfPresent(self.pricing, forKey: .pricing)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case subscription
            case product
            case prorate
            case quantity
            case language
            case pricing
        }
    }
}