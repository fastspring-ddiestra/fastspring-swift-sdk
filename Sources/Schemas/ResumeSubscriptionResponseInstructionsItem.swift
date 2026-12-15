import Foundation

public struct ResumeSubscriptionResponseInstructionsItem: Codable, Hashable, Sendable {
    /// Identifier for the product associated with the instruction.
    public let product: String?
    /// Type of the instruction (e.g., regular, discounted).
    public let type: String?
    /// Indicates whether the instruction is not for a trial period.
    public let isNotTrial: Bool?
    /// Timestamp of the period start date in milliseconds.
    public let periodStartDate: Int64?
    /// Value of the period start date in milliseconds.
    public let periodStartDateValue: Int64?
    /// Period start date in seconds.
    public let periodStartDateInSeconds: Int64?
    /// Formatted display of the period start date.
    public let periodStartDateDisplay: String?
    /// ISO 8601 formatted period start date.
    public let periodStartDateDisplayIso8601: CalendarDate?
    /// Timestamp of the period end date in milliseconds. Can be null if not applicable.
    public let periodEndDate: Int64?
    /// Value of the period end date in milliseconds. Can be null if not applicable.
    public let periodEndDateValue: Int64?
    /// Period end date in seconds. Can be null if not applicable.
    public let periodEndDateInSeconds: Int64?
    /// Formatted display of the period end date. Can be null if not applicable.
    public let periodEndDateDisplay: String?
    /// ISO 8601 formatted period end date. Can be null if not applicable.
    public let periodEndDateDisplayIso8601: CalendarDate?
    /// Unit of the subscription interval (e.g., year, month).
    public let intervalUnit: String?
    /// Length of the subscription interval.
    public let intervalLength: Int?
    /// Discount percentage applied during the period.
    public let discountPercent: Float?
    /// Value of the discount percentage.
    public let discountPercentValue: Float?
    /// Formatted display of the discount percentage.
    public let discountPercentDisplay: String?
    /// Total discount amount during the period.
    public let discountTotal: Float?
    /// Formatted display of the total discount amount.
    public let discountTotalDisplay: String?
    /// Total discount amount in payout currency during the period.
    public let discountTotalInPayoutCurrency: Float?
    /// Formatted display of the total discount amount in payout currency.
    public let discountTotalInPayoutCurrencyDisplay: String?
    /// Discount per unit during the period.
    public let unitDiscount: Float?
    /// Formatted display of the discount per unit.
    public let unitDiscountDisplay: String?
    /// Discount per unit in payout currency during the period.
    public let unitDiscountInPayoutCurrency: Float?
    /// Formatted display of the discount per unit in payout currency.
    public let unitDiscountInPayoutCurrencyDisplay: String?
    /// Price per unit during the period.
    public let price: Float?
    /// Formatted display of the price per unit.
    public let priceDisplay: String?
    /// Price per unit in payout currency during the period.
    public let priceInPayoutCurrency: Float?
    /// Formatted display of the price per unit in payout currency.
    public let priceInPayoutCurrencyDisplay: String?
    /// Total price during the period.
    public let priceTotal: Float?
    /// Formatted display of the total price.
    public let priceTotalDisplay: String?
    /// Total price in payout currency during the period.
    public let priceTotalInPayoutCurrency: Float?
    /// Formatted display of the total price in payout currency.
    public let priceTotalInPayoutCurrencyDisplay: String?
    /// Price per unit during the period.
    public let unitPrice: Float?
    /// Formatted display of the price per unit.
    public let unitPriceDisplay: String?
    /// Price per unit in payout currency during the period.
    public let unitPriceInPayoutCurrency: Float?
    /// Formatted display of the price per unit in payout currency.
    public let unitPriceInPayoutCurrencyDisplay: String?
    /// Total amount for the period.
    public let total: Float?
    /// Formatted display of the total amount.
    public let totalDisplay: String?
    /// Total amount in payout currency during the period.
    public let totalInPayoutCurrency: Float?
    /// Formatted display of the total amount in payout currency.
    public let totalInPayoutCurrencyDisplay: String?
    /// Total amount including taxes for the period.
    public let totalWithTaxes: Float?
    /// Formatted display of the total amount including taxes.
    public let totalWithTaxesDisplay: String?
    /// Total amount including taxes in payout currency during the period.
    public let totalWithTaxesInPayoutCurrency: Float?
    /// Formatted display of the total amount including taxes in payout currency.
    public let totalWithTaxesInPayoutCurrencyDisplay: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        product: String? = nil,
        type: String? = nil,
        isNotTrial: Bool? = nil,
        periodStartDate: Int64? = nil,
        periodStartDateValue: Int64? = nil,
        periodStartDateInSeconds: Int64? = nil,
        periodStartDateDisplay: String? = nil,
        periodStartDateDisplayIso8601: CalendarDate? = nil,
        periodEndDate: Int64? = nil,
        periodEndDateValue: Int64? = nil,
        periodEndDateInSeconds: Int64? = nil,
        periodEndDateDisplay: String? = nil,
        periodEndDateDisplayIso8601: CalendarDate? = nil,
        intervalUnit: String? = nil,
        intervalLength: Int? = nil,
        discountPercent: Float? = nil,
        discountPercentValue: Float? = nil,
        discountPercentDisplay: String? = nil,
        discountTotal: Float? = nil,
        discountTotalDisplay: String? = nil,
        discountTotalInPayoutCurrency: Float? = nil,
        discountTotalInPayoutCurrencyDisplay: String? = nil,
        unitDiscount: Float? = nil,
        unitDiscountDisplay: String? = nil,
        unitDiscountInPayoutCurrency: Float? = nil,
        unitDiscountInPayoutCurrencyDisplay: String? = nil,
        price: Float? = nil,
        priceDisplay: String? = nil,
        priceInPayoutCurrency: Float? = nil,
        priceInPayoutCurrencyDisplay: String? = nil,
        priceTotal: Float? = nil,
        priceTotalDisplay: String? = nil,
        priceTotalInPayoutCurrency: Float? = nil,
        priceTotalInPayoutCurrencyDisplay: String? = nil,
        unitPrice: Float? = nil,
        unitPriceDisplay: String? = nil,
        unitPriceInPayoutCurrency: Float? = nil,
        unitPriceInPayoutCurrencyDisplay: String? = nil,
        total: Float? = nil,
        totalDisplay: String? = nil,
        totalInPayoutCurrency: Float? = nil,
        totalInPayoutCurrencyDisplay: String? = nil,
        totalWithTaxes: Float? = nil,
        totalWithTaxesDisplay: String? = nil,
        totalWithTaxesInPayoutCurrency: Float? = nil,
        totalWithTaxesInPayoutCurrencyDisplay: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.product = product
        self.type = type
        self.isNotTrial = isNotTrial
        self.periodStartDate = periodStartDate
        self.periodStartDateValue = periodStartDateValue
        self.periodStartDateInSeconds = periodStartDateInSeconds
        self.periodStartDateDisplay = periodStartDateDisplay
        self.periodStartDateDisplayIso8601 = periodStartDateDisplayIso8601
        self.periodEndDate = periodEndDate
        self.periodEndDateValue = periodEndDateValue
        self.periodEndDateInSeconds = periodEndDateInSeconds
        self.periodEndDateDisplay = periodEndDateDisplay
        self.periodEndDateDisplayIso8601 = periodEndDateDisplayIso8601
        self.intervalUnit = intervalUnit
        self.intervalLength = intervalLength
        self.discountPercent = discountPercent
        self.discountPercentValue = discountPercentValue
        self.discountPercentDisplay = discountPercentDisplay
        self.discountTotal = discountTotal
        self.discountTotalDisplay = discountTotalDisplay
        self.discountTotalInPayoutCurrency = discountTotalInPayoutCurrency
        self.discountTotalInPayoutCurrencyDisplay = discountTotalInPayoutCurrencyDisplay
        self.unitDiscount = unitDiscount
        self.unitDiscountDisplay = unitDiscountDisplay
        self.unitDiscountInPayoutCurrency = unitDiscountInPayoutCurrency
        self.unitDiscountInPayoutCurrencyDisplay = unitDiscountInPayoutCurrencyDisplay
        self.price = price
        self.priceDisplay = priceDisplay
        self.priceInPayoutCurrency = priceInPayoutCurrency
        self.priceInPayoutCurrencyDisplay = priceInPayoutCurrencyDisplay
        self.priceTotal = priceTotal
        self.priceTotalDisplay = priceTotalDisplay
        self.priceTotalInPayoutCurrency = priceTotalInPayoutCurrency
        self.priceTotalInPayoutCurrencyDisplay = priceTotalInPayoutCurrencyDisplay
        self.unitPrice = unitPrice
        self.unitPriceDisplay = unitPriceDisplay
        self.unitPriceInPayoutCurrency = unitPriceInPayoutCurrency
        self.unitPriceInPayoutCurrencyDisplay = unitPriceInPayoutCurrencyDisplay
        self.total = total
        self.totalDisplay = totalDisplay
        self.totalInPayoutCurrency = totalInPayoutCurrency
        self.totalInPayoutCurrencyDisplay = totalInPayoutCurrencyDisplay
        self.totalWithTaxes = totalWithTaxes
        self.totalWithTaxesDisplay = totalWithTaxesDisplay
        self.totalWithTaxesInPayoutCurrency = totalWithTaxesInPayoutCurrency
        self.totalWithTaxesInPayoutCurrencyDisplay = totalWithTaxesInPayoutCurrencyDisplay
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.type = try container.decodeIfPresent(String.self, forKey: .type)
        self.isNotTrial = try container.decodeIfPresent(Bool.self, forKey: .isNotTrial)
        self.periodStartDate = try container.decodeIfPresent(Int64.self, forKey: .periodStartDate)
        self.periodStartDateValue = try container.decodeIfPresent(Int64.self, forKey: .periodStartDateValue)
        self.periodStartDateInSeconds = try container.decodeIfPresent(Int64.self, forKey: .periodStartDateInSeconds)
        self.periodStartDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodStartDateDisplay)
        self.periodStartDateDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .periodStartDateDisplayIso8601)
        self.periodEndDate = try container.decodeIfPresent(Int64.self, forKey: .periodEndDate)
        self.periodEndDateValue = try container.decodeIfPresent(Int64.self, forKey: .periodEndDateValue)
        self.periodEndDateInSeconds = try container.decodeIfPresent(Int64.self, forKey: .periodEndDateInSeconds)
        self.periodEndDateDisplay = try container.decodeIfPresent(String.self, forKey: .periodEndDateDisplay)
        self.periodEndDateDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .periodEndDateDisplayIso8601)
        self.intervalUnit = try container.decodeIfPresent(String.self, forKey: .intervalUnit)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.discountPercent = try container.decodeIfPresent(Float.self, forKey: .discountPercent)
        self.discountPercentValue = try container.decodeIfPresent(Float.self, forKey: .discountPercentValue)
        self.discountPercentDisplay = try container.decodeIfPresent(String.self, forKey: .discountPercentDisplay)
        self.discountTotal = try container.decodeIfPresent(Float.self, forKey: .discountTotal)
        self.discountTotalDisplay = try container.decodeIfPresent(String.self, forKey: .discountTotalDisplay)
        self.discountTotalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .discountTotalInPayoutCurrency)
        self.discountTotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .discountTotalInPayoutCurrencyDisplay)
        self.unitDiscount = try container.decodeIfPresent(Float.self, forKey: .unitDiscount)
        self.unitDiscountDisplay = try container.decodeIfPresent(String.self, forKey: .unitDiscountDisplay)
        self.unitDiscountInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .unitDiscountInPayoutCurrency)
        self.unitDiscountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .unitDiscountInPayoutCurrencyDisplay)
        self.price = try container.decodeIfPresent(Float.self, forKey: .price)
        self.priceDisplay = try container.decodeIfPresent(String.self, forKey: .priceDisplay)
        self.priceInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .priceInPayoutCurrency)
        self.priceInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .priceInPayoutCurrencyDisplay)
        self.priceTotal = try container.decodeIfPresent(Float.self, forKey: .priceTotal)
        self.priceTotalDisplay = try container.decodeIfPresent(String.self, forKey: .priceTotalDisplay)
        self.priceTotalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .priceTotalInPayoutCurrency)
        self.priceTotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .priceTotalInPayoutCurrencyDisplay)
        self.unitPrice = try container.decodeIfPresent(Float.self, forKey: .unitPrice)
        self.unitPriceDisplay = try container.decodeIfPresent(String.self, forKey: .unitPriceDisplay)
        self.unitPriceInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .unitPriceInPayoutCurrency)
        self.unitPriceInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .unitPriceInPayoutCurrencyDisplay)
        self.total = try container.decodeIfPresent(Float.self, forKey: .total)
        self.totalDisplay = try container.decodeIfPresent(String.self, forKey: .totalDisplay)
        self.totalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .totalInPayoutCurrency)
        self.totalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .totalInPayoutCurrencyDisplay)
        self.totalWithTaxes = try container.decodeIfPresent(Float.self, forKey: .totalWithTaxes)
        self.totalWithTaxesDisplay = try container.decodeIfPresent(String.self, forKey: .totalWithTaxesDisplay)
        self.totalWithTaxesInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .totalWithTaxesInPayoutCurrency)
        self.totalWithTaxesInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .totalWithTaxesInPayoutCurrencyDisplay)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.isNotTrial, forKey: .isNotTrial)
        try container.encodeIfPresent(self.periodStartDate, forKey: .periodStartDate)
        try container.encodeIfPresent(self.periodStartDateValue, forKey: .periodStartDateValue)
        try container.encodeIfPresent(self.periodStartDateInSeconds, forKey: .periodStartDateInSeconds)
        try container.encodeIfPresent(self.periodStartDateDisplay, forKey: .periodStartDateDisplay)
        try container.encodeIfPresent(self.periodStartDateDisplayIso8601, forKey: .periodStartDateDisplayIso8601)
        try container.encodeIfPresent(self.periodEndDate, forKey: .periodEndDate)
        try container.encodeIfPresent(self.periodEndDateValue, forKey: .periodEndDateValue)
        try container.encodeIfPresent(self.periodEndDateInSeconds, forKey: .periodEndDateInSeconds)
        try container.encodeIfPresent(self.periodEndDateDisplay, forKey: .periodEndDateDisplay)
        try container.encodeIfPresent(self.periodEndDateDisplayIso8601, forKey: .periodEndDateDisplayIso8601)
        try container.encodeIfPresent(self.intervalUnit, forKey: .intervalUnit)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
        try container.encodeIfPresent(self.discountPercent, forKey: .discountPercent)
        try container.encodeIfPresent(self.discountPercentValue, forKey: .discountPercentValue)
        try container.encodeIfPresent(self.discountPercentDisplay, forKey: .discountPercentDisplay)
        try container.encodeIfPresent(self.discountTotal, forKey: .discountTotal)
        try container.encodeIfPresent(self.discountTotalDisplay, forKey: .discountTotalDisplay)
        try container.encodeIfPresent(self.discountTotalInPayoutCurrency, forKey: .discountTotalInPayoutCurrency)
        try container.encodeIfPresent(self.discountTotalInPayoutCurrencyDisplay, forKey: .discountTotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.unitDiscount, forKey: .unitDiscount)
        try container.encodeIfPresent(self.unitDiscountDisplay, forKey: .unitDiscountDisplay)
        try container.encodeIfPresent(self.unitDiscountInPayoutCurrency, forKey: .unitDiscountInPayoutCurrency)
        try container.encodeIfPresent(self.unitDiscountInPayoutCurrencyDisplay, forKey: .unitDiscountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.priceDisplay, forKey: .priceDisplay)
        try container.encodeIfPresent(self.priceInPayoutCurrency, forKey: .priceInPayoutCurrency)
        try container.encodeIfPresent(self.priceInPayoutCurrencyDisplay, forKey: .priceInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.priceTotal, forKey: .priceTotal)
        try container.encodeIfPresent(self.priceTotalDisplay, forKey: .priceTotalDisplay)
        try container.encodeIfPresent(self.priceTotalInPayoutCurrency, forKey: .priceTotalInPayoutCurrency)
        try container.encodeIfPresent(self.priceTotalInPayoutCurrencyDisplay, forKey: .priceTotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.unitPrice, forKey: .unitPrice)
        try container.encodeIfPresent(self.unitPriceDisplay, forKey: .unitPriceDisplay)
        try container.encodeIfPresent(self.unitPriceInPayoutCurrency, forKey: .unitPriceInPayoutCurrency)
        try container.encodeIfPresent(self.unitPriceInPayoutCurrencyDisplay, forKey: .unitPriceInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.total, forKey: .total)
        try container.encodeIfPresent(self.totalDisplay, forKey: .totalDisplay)
        try container.encodeIfPresent(self.totalInPayoutCurrency, forKey: .totalInPayoutCurrency)
        try container.encodeIfPresent(self.totalInPayoutCurrencyDisplay, forKey: .totalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.totalWithTaxes, forKey: .totalWithTaxes)
        try container.encodeIfPresent(self.totalWithTaxesDisplay, forKey: .totalWithTaxesDisplay)
        try container.encodeIfPresent(self.totalWithTaxesInPayoutCurrency, forKey: .totalWithTaxesInPayoutCurrency)
        try container.encodeIfPresent(self.totalWithTaxesInPayoutCurrencyDisplay, forKey: .totalWithTaxesInPayoutCurrencyDisplay)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case product
        case type
        case isNotTrial
        case periodStartDate
        case periodStartDateValue
        case periodStartDateInSeconds
        case periodStartDateDisplay
        case periodStartDateDisplayIso8601 = "periodStartDateDisplayISO8601"
        case periodEndDate
        case periodEndDateValue
        case periodEndDateInSeconds
        case periodEndDateDisplay
        case periodEndDateDisplayIso8601 = "periodEndDateDisplayISO8601"
        case intervalUnit
        case intervalLength
        case discountPercent
        case discountPercentValue
        case discountPercentDisplay
        case discountTotal
        case discountTotalDisplay
        case discountTotalInPayoutCurrency
        case discountTotalInPayoutCurrencyDisplay
        case unitDiscount
        case unitDiscountDisplay
        case unitDiscountInPayoutCurrency
        case unitDiscountInPayoutCurrencyDisplay
        case price
        case priceDisplay
        case priceInPayoutCurrency
        case priceInPayoutCurrencyDisplay
        case priceTotal
        case priceTotalDisplay
        case priceTotalInPayoutCurrency
        case priceTotalInPayoutCurrencyDisplay
        case unitPrice
        case unitPriceDisplay
        case unitPriceInPayoutCurrency
        case unitPriceInPayoutCurrencyDisplay
        case total
        case totalDisplay
        case totalInPayoutCurrency
        case totalInPayoutCurrencyDisplay
        case totalWithTaxes
        case totalWithTaxesDisplay
        case totalWithTaxesInPayoutCurrency
        case totalWithTaxesInPayoutCurrencyDisplay
    }
}