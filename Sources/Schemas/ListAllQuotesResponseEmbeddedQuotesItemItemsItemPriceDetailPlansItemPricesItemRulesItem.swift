import Foundation

public struct ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemRulesItem: Codable, Hashable, Sendable {
    /// Name of the rule.
    public let name: String?
    /// Reason for applying this rule.
    public let reason: String?
    /// Currency determined by the rule.
    public let outputCurrency: Nullable<String>?
    /// Indicates if a trial was factored.
    public let trial: Nullable<String>?
    /// Display of the final price after the rule.
    public let endPrice: Nullable<String>?
    /// Pricing model (e.g., "PER_UNIT").
    public let priceModel: Nullable<String>?
    /// Display of the price before the rule.
    public let startPrice: Nullable<String>?
    /// Brief explanation of the rule.
    public let description: Nullable<String>?
    /// Operation performed by the rule.
    public let operation: Nullable<String>?
    /// Secondary operation detail.
    public let operation2: Nullable<String>?
    /// NET or GROSS tax mode indicated by the rule.
    public let taxMode: Nullable<String>?
    /// Tax rate used by the rule.
    public let taxRate: Nullable<String>?
    /// Whether the item is tax exempt.
    public let taxExempt: Nullable<String>?
    /// Unit price in the context of this rule.
    public let unitPrice: Nullable<String>?
    /// Unit total used by the rule.
    public let unitTotal: Nullable<String>?
    /// Effective tax rate after the rule.
    public let effectiveTaxRate: Nullable<String>?
    /// Quantity used by the rule.
    public let quantity: Nullable<String>?
    /// Rounding amount for net unit price with tax.
    public let withTaxNetUnitRoundAmount: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String? = nil,
        reason: String? = nil,
        outputCurrency: Nullable<String>? = nil,
        trial: Nullable<String>? = nil,
        endPrice: Nullable<String>? = nil,
        priceModel: Nullable<String>? = nil,
        startPrice: Nullable<String>? = nil,
        description: Nullable<String>? = nil,
        operation: Nullable<String>? = nil,
        operation2: Nullable<String>? = nil,
        taxMode: Nullable<String>? = nil,
        taxRate: Nullable<String>? = nil,
        taxExempt: Nullable<String>? = nil,
        unitPrice: Nullable<String>? = nil,
        unitTotal: Nullable<String>? = nil,
        effectiveTaxRate: Nullable<String>? = nil,
        quantity: Nullable<String>? = nil,
        withTaxNetUnitRoundAmount: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.reason = reason
        self.outputCurrency = outputCurrency
        self.trial = trial
        self.endPrice = endPrice
        self.priceModel = priceModel
        self.startPrice = startPrice
        self.description = description
        self.operation = operation
        self.operation2 = operation2
        self.taxMode = taxMode
        self.taxRate = taxRate
        self.taxExempt = taxExempt
        self.unitPrice = unitPrice
        self.unitTotal = unitTotal
        self.effectiveTaxRate = effectiveTaxRate
        self.quantity = quantity
        self.withTaxNetUnitRoundAmount = withTaxNetUnitRoundAmount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.reason = try container.decodeIfPresent(String.self, forKey: .reason)
        self.outputCurrency = try container.decodeNullableIfPresent(String.self, forKey: .outputCurrency)
        self.trial = try container.decodeNullableIfPresent(String.self, forKey: .trial)
        self.endPrice = try container.decodeNullableIfPresent(String.self, forKey: .endPrice)
        self.priceModel = try container.decodeNullableIfPresent(String.self, forKey: .priceModel)
        self.startPrice = try container.decodeNullableIfPresent(String.self, forKey: .startPrice)
        self.description = try container.decodeNullableIfPresent(String.self, forKey: .description)
        self.operation = try container.decodeNullableIfPresent(String.self, forKey: .operation)
        self.operation2 = try container.decodeNullableIfPresent(String.self, forKey: .operation2)
        self.taxMode = try container.decodeNullableIfPresent(String.self, forKey: .taxMode)
        self.taxRate = try container.decodeNullableIfPresent(String.self, forKey: .taxRate)
        self.taxExempt = try container.decodeNullableIfPresent(String.self, forKey: .taxExempt)
        self.unitPrice = try container.decodeNullableIfPresent(String.self, forKey: .unitPrice)
        self.unitTotal = try container.decodeNullableIfPresent(String.self, forKey: .unitTotal)
        self.effectiveTaxRate = try container.decodeNullableIfPresent(String.self, forKey: .effectiveTaxRate)
        self.quantity = try container.decodeNullableIfPresent(String.self, forKey: .quantity)
        self.withTaxNetUnitRoundAmount = try container.decodeNullableIfPresent(String.self, forKey: .withTaxNetUnitRoundAmount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.reason, forKey: .reason)
        try container.encodeNullableIfPresent(self.outputCurrency, forKey: .outputCurrency)
        try container.encodeNullableIfPresent(self.trial, forKey: .trial)
        try container.encodeNullableIfPresent(self.endPrice, forKey: .endPrice)
        try container.encodeNullableIfPresent(self.priceModel, forKey: .priceModel)
        try container.encodeNullableIfPresent(self.startPrice, forKey: .startPrice)
        try container.encodeNullableIfPresent(self.description, forKey: .description)
        try container.encodeNullableIfPresent(self.operation, forKey: .operation)
        try container.encodeNullableIfPresent(self.operation2, forKey: .operation2)
        try container.encodeNullableIfPresent(self.taxMode, forKey: .taxMode)
        try container.encodeNullableIfPresent(self.taxRate, forKey: .taxRate)
        try container.encodeNullableIfPresent(self.taxExempt, forKey: .taxExempt)
        try container.encodeNullableIfPresent(self.unitPrice, forKey: .unitPrice)
        try container.encodeNullableIfPresent(self.unitTotal, forKey: .unitTotal)
        try container.encodeNullableIfPresent(self.effectiveTaxRate, forKey: .effectiveTaxRate)
        try container.encodeNullableIfPresent(self.quantity, forKey: .quantity)
        try container.encodeNullableIfPresent(self.withTaxNetUnitRoundAmount, forKey: .withTaxNetUnitRoundAmount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case reason
        case outputCurrency
        case trial
        case endPrice
        case priceModel
        case startPrice
        case description
        case operation
        case operation2
        case taxMode
        case taxRate
        case taxExempt
        case unitPrice
        case unitTotal
        case effectiveTaxRate
        case quantity
        case withTaxNetUnitRoundAmount
    }
}