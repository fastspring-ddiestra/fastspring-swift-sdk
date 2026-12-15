import Foundation

public struct PostSubscriptionSyncResponseReportItem: Codable, Hashable, Sendable {
    /// Cumulative Annual Run Rate until the endDate selected.
    public let arr: Double?
    /// Cumulative number of subscriptions until the endDate selected.
    public let subscriptions: Double?
    /// Subscribers lost in the selected period of time.
    public let subscriberLoss: Double?
    /// Sum of subscriber loss over the prior 30 days divided by the active customers 30 days ago.
    public let customerChurn: Double?
    /// Cumulative number of subscribers until the endDate selected.
    public let subscribers: Double?
    /// (MRR for the current day - MRR 30 days ago)/ MRR 30 days ago.
    public let mrrGrowthRate: Double?
    /// New subscribers in the selected period of time.
    public let newSubscribers: Double?
    /// Cumulative Average Monthly Recurring Revenue until the endDate selected.
    public let averageMrr: Double?
    /// Cumulative Monthly Recurring Revenue until the endDate selected.
    public let mrr: Double?
    /// The product name.
    public let productName: String?
    /// Date of the subscription.
    public let occurredDate: CalendarDate?
    /// Number of cancellations in the selected period of time.
    public let cancellations: Int?
    /// Sum of MRR decrease over the prior 30 days divided by the MRR 30 days ago.
    public let revenueChurn: Double?
    /// The AVG MRR divided by the customer churn (percentage).
    public let lifetimeValue: Double?
    /// MRR decrease in the selected period.
    public let mrrDecrease: Double?
    /// MRR increase in the selected period.
    public let mrrIncrease: Double?
    /// An identifier for the store or site associated with the quote/report.
    public let siteId: String?
    /// The country name.
    public let countryName: String?
    /// Number of activations in the selected period of time.
    public let activations: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        arr: Double? = nil,
        subscriptions: Double? = nil,
        subscriberLoss: Double? = nil,
        customerChurn: Double? = nil,
        subscribers: Double? = nil,
        mrrGrowthRate: Double? = nil,
        newSubscribers: Double? = nil,
        averageMrr: Double? = nil,
        mrr: Double? = nil,
        productName: String? = nil,
        occurredDate: CalendarDate? = nil,
        cancellations: Int? = nil,
        revenueChurn: Double? = nil,
        lifetimeValue: Double? = nil,
        mrrDecrease: Double? = nil,
        mrrIncrease: Double? = nil,
        siteId: String? = nil,
        countryName: String? = nil,
        activations: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.arr = arr
        self.subscriptions = subscriptions
        self.subscriberLoss = subscriberLoss
        self.customerChurn = customerChurn
        self.subscribers = subscribers
        self.mrrGrowthRate = mrrGrowthRate
        self.newSubscribers = newSubscribers
        self.averageMrr = averageMrr
        self.mrr = mrr
        self.productName = productName
        self.occurredDate = occurredDate
        self.cancellations = cancellations
        self.revenueChurn = revenueChurn
        self.lifetimeValue = lifetimeValue
        self.mrrDecrease = mrrDecrease
        self.mrrIncrease = mrrIncrease
        self.siteId = siteId
        self.countryName = countryName
        self.activations = activations
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.arr = try container.decodeIfPresent(Double.self, forKey: .arr)
        self.subscriptions = try container.decodeIfPresent(Double.self, forKey: .subscriptions)
        self.subscriberLoss = try container.decodeIfPresent(Double.self, forKey: .subscriberLoss)
        self.customerChurn = try container.decodeIfPresent(Double.self, forKey: .customerChurn)
        self.subscribers = try container.decodeIfPresent(Double.self, forKey: .subscribers)
        self.mrrGrowthRate = try container.decodeIfPresent(Double.self, forKey: .mrrGrowthRate)
        self.newSubscribers = try container.decodeIfPresent(Double.self, forKey: .newSubscribers)
        self.averageMrr = try container.decodeIfPresent(Double.self, forKey: .averageMrr)
        self.mrr = try container.decodeIfPresent(Double.self, forKey: .mrr)
        self.productName = try container.decodeIfPresent(String.self, forKey: .productName)
        self.occurredDate = try container.decodeIfPresent(CalendarDate.self, forKey: .occurredDate)
        self.cancellations = try container.decodeIfPresent(Int.self, forKey: .cancellations)
        self.revenueChurn = try container.decodeIfPresent(Double.self, forKey: .revenueChurn)
        self.lifetimeValue = try container.decodeIfPresent(Double.self, forKey: .lifetimeValue)
        self.mrrDecrease = try container.decodeIfPresent(Double.self, forKey: .mrrDecrease)
        self.mrrIncrease = try container.decodeIfPresent(Double.self, forKey: .mrrIncrease)
        self.siteId = try container.decodeIfPresent(String.self, forKey: .siteId)
        self.countryName = try container.decodeIfPresent(String.self, forKey: .countryName)
        self.activations = try container.decodeIfPresent(Double.self, forKey: .activations)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.arr, forKey: .arr)
        try container.encodeIfPresent(self.subscriptions, forKey: .subscriptions)
        try container.encodeIfPresent(self.subscriberLoss, forKey: .subscriberLoss)
        try container.encodeIfPresent(self.customerChurn, forKey: .customerChurn)
        try container.encodeIfPresent(self.subscribers, forKey: .subscribers)
        try container.encodeIfPresent(self.mrrGrowthRate, forKey: .mrrGrowthRate)
        try container.encodeIfPresent(self.newSubscribers, forKey: .newSubscribers)
        try container.encodeIfPresent(self.averageMrr, forKey: .averageMrr)
        try container.encodeIfPresent(self.mrr, forKey: .mrr)
        try container.encodeIfPresent(self.productName, forKey: .productName)
        try container.encodeIfPresent(self.occurredDate, forKey: .occurredDate)
        try container.encodeIfPresent(self.cancellations, forKey: .cancellations)
        try container.encodeIfPresent(self.revenueChurn, forKey: .revenueChurn)
        try container.encodeIfPresent(self.lifetimeValue, forKey: .lifetimeValue)
        try container.encodeIfPresent(self.mrrDecrease, forKey: .mrrDecrease)
        try container.encodeIfPresent(self.mrrIncrease, forKey: .mrrIncrease)
        try container.encodeIfPresent(self.siteId, forKey: .siteId)
        try container.encodeIfPresent(self.countryName, forKey: .countryName)
        try container.encodeIfPresent(self.activations, forKey: .activations)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case arr
        case subscriptions
        case subscriberLoss = "subscriber_loss"
        case customerChurn = "customer_churn"
        case subscribers
        case mrrGrowthRate = "mrr_growth_rate"
        case newSubscribers = "new_subscribers"
        case averageMrr = "average_mrr"
        case mrr
        case productName = "product_name"
        case occurredDate = "occurred_date"
        case cancellations
        case revenueChurn = "revenue_churn"
        case lifetimeValue = "lifetime_value"
        case mrrDecrease = "mrr_decrease"
        case mrrIncrease = "mrr_increase"
        case siteId = "site_id"
        case countryName = "country_name"
        case activations
    }
}