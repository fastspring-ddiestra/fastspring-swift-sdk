import Foundation

extension Requests {
    public struct AddCodesRequest: Codable, Hashable, Sendable {
        /// Coupon codes to add to the coupon.
        ///
        /// **Code handling**
        ///
        /// - **Case:** Codes are normalized to uppercase on storage.
        ///   `summer10` and `SUMMER10` are stored as the same code.
        /// - **Duplicates:** Duplicate codes within a single request do
        ///   not cause the request to be rejected. The API accepts the
        ///   request, returns `result: success`, and echoes every
        ///   submitted code verbatim in the response. However, storage
        ///   silently dedupes (case-insensitively) to a single entry per
        ///   unique code. Call `GET /coupons/{coupon_id}/codes`
        ///   after the write to confirm the stored state.
        /// - **Format:** Alphanumeric characters, hyphens, and
        ///   underscores only. Spaces and other special characters are
        ///   rejected.
        public let codes: [String]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            codes: [String],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.codes = codes
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.codes = try container.decode([String].self, forKey: .codes)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.codes, forKey: .codes)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case codes
        }
    }
}