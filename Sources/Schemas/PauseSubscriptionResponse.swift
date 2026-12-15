import Foundation

/// Detailed subscription information.
public struct PauseSubscriptionResponse: Codable, Hashable, Sendable {
    /// Unique identifier for the subscription.
    public let id: String?
    /// Quote associated with the subscription, if any.
    public let quote: Nullable<String>?
    /// Unique identifier for the subscription.
    public let subscription: String?
    /// Indicates if the subscription is active.
    public let active: Bool?
    /// Current state of the subscription (e.g., active, paused).
    public let state: String?
    /// Indicates if the subscription can be paused by the buyer.
    public let isSubscriptionEligibleForPauseByBuyer: Bool?
    /// Indicates if a pause is scheduled for the subscription.
    public let isPauseScheduled: Bool?
    /// Timestamp of the last change in milliseconds.
    public let changed: Int64?
    /// Value of the last change in milliseconds.
    public let changedValue: Int64?
    /// Timestamp of the last change in seconds.
    public let changedInSeconds: Int64?
    /// Formatted display of the last change date.
    public let changedDisplay: String?
    /// ISO 8601 formatted last change date.
    public let changedDisplayIso8601: CalendarDate?
    /// Email-friendly formatted last change date.
    public let changedDisplayEmailEnhancements: String?
    /// Email-friendly formatted last change date with time.
    public let changedDisplayEmailEnhancementsWithTime: String?
    /// Indicates if the subscription is live or in test mode.
    public let live: Bool?
    /// Currency code of the subscription.
    public let currency: String?
    /// Identifier for the account associated with the subscription.
    public let account: String?
    /// Identifier for the subscription product.
    public let product: String?
    /// SKU of the subscription product, if available.
    public let sku: Nullable<String>?
    /// Display name of the subscription product.
    public let display: String?
    /// Quantity of the subscription product.
    public let quantity: Int?
    /// Indicates if the subscription is ad hoc.
    public let adhoc: Bool?
    /// Indicates if the subscription auto-renews.
    public let autoRenew: Bool?
    /// Price of the subscription.
    public let price: Float?
    /// Formatted price of the subscription.
    public let priceDisplay: String?
    /// Price in the payout currency.
    public let priceInPayoutCurrency: Float?
    /// Formatted price in the payout currency.
    public let priceInPayoutCurrencyDisplay: String?
    /// Discount applied to the subscription.
    public let discount: Float?
    /// Formatted display of the discount.
    public let discountDisplay: String?
    /// Discount in the payout currency.
    public let discountInPayoutCurrency: Float?
    /// Formatted discount in the payout currency.
    public let discountInPayoutCurrencyDisplay: String?
    /// Subtotal of the subscription.
    public let subtotal: Float?
    /// Formatted display of the subtotal.
    public let subtotalDisplay: String?
    /// Subtotal in the payout currency.
    public let subtotalInPayoutCurrency: Float?
    /// Formatted subtotal in the payout currency.
    public let subtotalInPayoutCurrencyDisplay: String?
    /// Timestamp for the next billing date (in milliseconds).
    public let next: Int64?
    /// Value of the next billing date in milliseconds.
    public let nextValue: Int64?
    /// Timestamp for the next billing date in seconds.
    public let nextInSeconds: Int64?
    /// Formatted display of the next billing date.
    public let nextDisplay: String?
    /// ISO 8601 formatted next billing date.
    public let nextDisplayIso8601: CalendarDate?
    /// End date of the subscription, if applicable.
    public let end: Nullable<String>?
    /// Value of the end date of the subscription, if applicable.
    public let endValue: Nullable<String>?
    /// End date of the subscription in seconds.
    public let endInSeconds: Nullable<Int64>?
    /// Formatted display of the end date of the subscription.
    public let endDisplay: Nullable<String>?
    /// ISO 8601 formatted end date of the subscription.
    public let endDisplayIso8601: Nullable<CalendarDate>?
    /// Date the subscription was canceled, if applicable.
    public let canceledDate: Nullable<String>?
    /// Value of the canceled date of the subscription.
    public let canceledDateValue: Nullable<String>?
    /// Timestamp of the canceled date in seconds.
    public let canceledDateInSeconds: Nullable<Int64>?
    /// Formatted display of the canceled date.
    public let canceledDateDisplay: Nullable<String>?
    /// ISO 8601 formatted canceled date.
    public let canceledDateDisplayIso8601: Nullable<CalendarDate>?
    /// Date the subscription was deactivated, if applicable.
    public let deactivationDate: Nullable<String>?
    /// Value of the deactivation date of the subscription.
    public let deactivationDateValue: Nullable<String>?
    /// Deactivation date of the subscription in seconds.
    public let deactivationDateInSeconds: Nullable<Int64>?
    /// Formatted display of the deactivation date.
    public let deactivationDateDisplay: Nullable<String>?
    /// ISO 8601 formatted deactivation date.
    public let deactivationDateDisplayIso8601: Nullable<CalendarDate>?
    /// Sequence number of the subscription's billing cycle.
    public let sequence: Int?
    /// Total number of billing periods, if applicable.
    public let periods: Nullable<String>?
    /// Remaining billing periods, if applicable.
    public let remainingPeriods: Nullable<String>?
    /// Timestamp of the subscription start date in milliseconds.
    public let begin: Int64?
    /// Value of the subscription start date in milliseconds.
    public let beginValue: Int64?
    /// Subscription start date in seconds.
    public let beginInSeconds: Int64?
    /// Formatted display of the subscription start date.
    public let beginDisplay: String?
    /// ISO 8601 formatted subscription start date.
    public let beginDisplayIso8601: CalendarDate?
    /// Email-friendly formatted subscription start date.
    public let beginDisplayEmailEnhancements: String?
    /// Email-friendly formatted subscription start date with time.
    public let beginDisplayEmailEnhancementsWithTime: String?
    /// Email-friendly formatted next billing date.
    public let nextDisplayEmailEnhancements: String?
    /// Email-friendly formatted next billing date with time.
    public let nextDisplayEmailEnhancementsWithTime: String?
    /// Unit of the billing interval (e.g., year, month).
    public let intervalUnit: String?
    /// Abbreviation for the billing interval unit.
    public let intervalUnitAbbreviation: String?
    /// Length of the billing interval.
    public let intervalLength: Int?
    /// Indicates if the interval length is greater than one.
    public let intervalLengthGtOne: Bool?
    /// Currency for the next charge.
    public let nextChargeCurrency: String?
    /// Timestamp for the next charge date in milliseconds.
    public let nextChargeDate: Int64?
    /// Value of the next charge date in milliseconds.
    public let nextChargeDateValue: Int64?
    /// Next charge date in seconds.
    public let nextChargeDateInSeconds: Int64?
    /// Formatted display of the next charge date.
    public let nextChargeDateDisplay: String?
    /// ISO 8601 formatted next charge date.
    public let nextChargeDateDisplayIso8601: CalendarDate?
    /// Pre-tax amount of the next charge.
    public let nextChargePreTax: Float?
    /// Formatted pre-tax amount of the next charge.
    public let nextChargePreTaxDisplay: String?
    /// Pre-tax amount of the next charge in the payout currency.
    public let nextChargePreTaxInPayoutCurrency: Float?
    /// Formatted pre-tax amount in the payout currency.
    public let nextChargePreTaxInPayoutCurrencyDisplay: String?
    /// Total amount of the next charge.
    public let nextChargeTotal: Float?
    /// Formatted total amount of the next charge.
    public let nextChargeTotalDisplay: String?
    /// Total amount in the payout currency.
    public let nextChargeTotalInPayoutCurrency: Float?
    /// Formatted total amount in the payout currency.
    public let nextChargeTotalInPayoutCurrencyDisplay: String?
    /// Type of the next notification (e.g., PAYMENT_REMINDER).
    public let nextNotificationType: String?
    /// Timestamp for the next notification date in milliseconds.
    public let nextNotificationDate: Int64?
    /// Value of the next notification date in milliseconds.
    public let nextNotificationDateValue: Int64?
    /// Next notification date in seconds.
    public let nextNotificationDateInSeconds: Int64?
    /// Formatted display of the next notification date.
    public let nextNotificationDateDisplay: String?
    /// ISO 8601 formatted next notification date.
    public let nextNotificationDateDisplayIso8601: CalendarDate?
    /// Details about the payment reminder interval.
    public let paymentReminder: PauseSubscriptionResponsePaymentReminder?
    /// Details about overdue payment settings.
    public let paymentOverdue: PauseSubscriptionResponsePaymentOverdue?
    /// Settings related to subscription cancellation.
    public let cancellationSetting: PauseSubscriptionResponseCancellationSetting?
    /// Timestamp of the pause date in milliseconds.
    public let pauseDate: Int64?
    /// Value of the pause date in milliseconds.
    public let pauseDateValue: Int64?
    /// Pause date in seconds.
    public let pauseDateInSeconds: Int64?
    /// Formatted display of the pause date.
    public let pauseDateDisplay: String?
    /// ISO 8601 formatted pause date.
    public let pauseDateDisplayIso8601: CalendarDate?
    /// Timestamp of the resume date in milliseconds.
    public let resumeDate: Int64?
    /// Value of the resume date in milliseconds.
    public let resumeDateValue: Int64?
    /// Resume date in seconds.
    public let resumeDateInSeconds: Int64?
    /// Formatted display of the resume date.
    public let resumeDateDisplay: String?
    /// ISO 8601 formatted resume date.
    public let resumeDateDisplayIso8601: CalendarDate?
    /// Fulfillment details for the subscription.
    public let fulfillments: [String: JSONValue]?
    /// Array of instruction objects providing details about subscription periods.
    public let instructions: [PauseSubscriptionResponseInstructionsItem]?
    /// Unique identifier for the initial order associated with the subscription.
    public let initialOrderId: String?
    /// Reference number for the initial order associated with the subscription.
    public let initialOrderReference: String?
    /// Action performed on the subscription.
    public let action: String?
    /// Result of the action performed, indicating success or failure.
    public let result: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        quote: Nullable<String>? = nil,
        subscription: String? = nil,
        active: Bool? = nil,
        state: String? = nil,
        isSubscriptionEligibleForPauseByBuyer: Bool? = nil,
        isPauseScheduled: Bool? = nil,
        changed: Int64? = nil,
        changedValue: Int64? = nil,
        changedInSeconds: Int64? = nil,
        changedDisplay: String? = nil,
        changedDisplayIso8601: CalendarDate? = nil,
        changedDisplayEmailEnhancements: String? = nil,
        changedDisplayEmailEnhancementsWithTime: String? = nil,
        live: Bool? = nil,
        currency: String? = nil,
        account: String? = nil,
        product: String? = nil,
        sku: Nullable<String>? = nil,
        display: String? = nil,
        quantity: Int? = nil,
        adhoc: Bool? = nil,
        autoRenew: Bool? = nil,
        price: Float? = nil,
        priceDisplay: String? = nil,
        priceInPayoutCurrency: Float? = nil,
        priceInPayoutCurrencyDisplay: String? = nil,
        discount: Float? = nil,
        discountDisplay: String? = nil,
        discountInPayoutCurrency: Float? = nil,
        discountInPayoutCurrencyDisplay: String? = nil,
        subtotal: Float? = nil,
        subtotalDisplay: String? = nil,
        subtotalInPayoutCurrency: Float? = nil,
        subtotalInPayoutCurrencyDisplay: String? = nil,
        next: Int64? = nil,
        nextValue: Int64? = nil,
        nextInSeconds: Int64? = nil,
        nextDisplay: String? = nil,
        nextDisplayIso8601: CalendarDate? = nil,
        end: Nullable<String>? = nil,
        endValue: Nullable<String>? = nil,
        endInSeconds: Nullable<Int64>? = nil,
        endDisplay: Nullable<String>? = nil,
        endDisplayIso8601: Nullable<CalendarDate>? = nil,
        canceledDate: Nullable<String>? = nil,
        canceledDateValue: Nullable<String>? = nil,
        canceledDateInSeconds: Nullable<Int64>? = nil,
        canceledDateDisplay: Nullable<String>? = nil,
        canceledDateDisplayIso8601: Nullable<CalendarDate>? = nil,
        deactivationDate: Nullable<String>? = nil,
        deactivationDateValue: Nullable<String>? = nil,
        deactivationDateInSeconds: Nullable<Int64>? = nil,
        deactivationDateDisplay: Nullable<String>? = nil,
        deactivationDateDisplayIso8601: Nullable<CalendarDate>? = nil,
        sequence: Int? = nil,
        periods: Nullable<String>? = nil,
        remainingPeriods: Nullable<String>? = nil,
        begin: Int64? = nil,
        beginValue: Int64? = nil,
        beginInSeconds: Int64? = nil,
        beginDisplay: String? = nil,
        beginDisplayIso8601: CalendarDate? = nil,
        beginDisplayEmailEnhancements: String? = nil,
        beginDisplayEmailEnhancementsWithTime: String? = nil,
        nextDisplayEmailEnhancements: String? = nil,
        nextDisplayEmailEnhancementsWithTime: String? = nil,
        intervalUnit: String? = nil,
        intervalUnitAbbreviation: String? = nil,
        intervalLength: Int? = nil,
        intervalLengthGtOne: Bool? = nil,
        nextChargeCurrency: String? = nil,
        nextChargeDate: Int64? = nil,
        nextChargeDateValue: Int64? = nil,
        nextChargeDateInSeconds: Int64? = nil,
        nextChargeDateDisplay: String? = nil,
        nextChargeDateDisplayIso8601: CalendarDate? = nil,
        nextChargePreTax: Float? = nil,
        nextChargePreTaxDisplay: String? = nil,
        nextChargePreTaxInPayoutCurrency: Float? = nil,
        nextChargePreTaxInPayoutCurrencyDisplay: String? = nil,
        nextChargeTotal: Float? = nil,
        nextChargeTotalDisplay: String? = nil,
        nextChargeTotalInPayoutCurrency: Float? = nil,
        nextChargeTotalInPayoutCurrencyDisplay: String? = nil,
        nextNotificationType: String? = nil,
        nextNotificationDate: Int64? = nil,
        nextNotificationDateValue: Int64? = nil,
        nextNotificationDateInSeconds: Int64? = nil,
        nextNotificationDateDisplay: String? = nil,
        nextNotificationDateDisplayIso8601: CalendarDate? = nil,
        paymentReminder: PauseSubscriptionResponsePaymentReminder? = nil,
        paymentOverdue: PauseSubscriptionResponsePaymentOverdue? = nil,
        cancellationSetting: PauseSubscriptionResponseCancellationSetting? = nil,
        pauseDate: Int64? = nil,
        pauseDateValue: Int64? = nil,
        pauseDateInSeconds: Int64? = nil,
        pauseDateDisplay: String? = nil,
        pauseDateDisplayIso8601: CalendarDate? = nil,
        resumeDate: Int64? = nil,
        resumeDateValue: Int64? = nil,
        resumeDateInSeconds: Int64? = nil,
        resumeDateDisplay: String? = nil,
        resumeDateDisplayIso8601: CalendarDate? = nil,
        fulfillments: [String: JSONValue]? = nil,
        instructions: [PauseSubscriptionResponseInstructionsItem]? = nil,
        initialOrderId: String? = nil,
        initialOrderReference: String? = nil,
        action: String? = nil,
        result: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.quote = quote
        self.subscription = subscription
        self.active = active
        self.state = state
        self.isSubscriptionEligibleForPauseByBuyer = isSubscriptionEligibleForPauseByBuyer
        self.isPauseScheduled = isPauseScheduled
        self.changed = changed
        self.changedValue = changedValue
        self.changedInSeconds = changedInSeconds
        self.changedDisplay = changedDisplay
        self.changedDisplayIso8601 = changedDisplayIso8601
        self.changedDisplayEmailEnhancements = changedDisplayEmailEnhancements
        self.changedDisplayEmailEnhancementsWithTime = changedDisplayEmailEnhancementsWithTime
        self.live = live
        self.currency = currency
        self.account = account
        self.product = product
        self.sku = sku
        self.display = display
        self.quantity = quantity
        self.adhoc = adhoc
        self.autoRenew = autoRenew
        self.price = price
        self.priceDisplay = priceDisplay
        self.priceInPayoutCurrency = priceInPayoutCurrency
        self.priceInPayoutCurrencyDisplay = priceInPayoutCurrencyDisplay
        self.discount = discount
        self.discountDisplay = discountDisplay
        self.discountInPayoutCurrency = discountInPayoutCurrency
        self.discountInPayoutCurrencyDisplay = discountInPayoutCurrencyDisplay
        self.subtotal = subtotal
        self.subtotalDisplay = subtotalDisplay
        self.subtotalInPayoutCurrency = subtotalInPayoutCurrency
        self.subtotalInPayoutCurrencyDisplay = subtotalInPayoutCurrencyDisplay
        self.next = next
        self.nextValue = nextValue
        self.nextInSeconds = nextInSeconds
        self.nextDisplay = nextDisplay
        self.nextDisplayIso8601 = nextDisplayIso8601
        self.end = end
        self.endValue = endValue
        self.endInSeconds = endInSeconds
        self.endDisplay = endDisplay
        self.endDisplayIso8601 = endDisplayIso8601
        self.canceledDate = canceledDate
        self.canceledDateValue = canceledDateValue
        self.canceledDateInSeconds = canceledDateInSeconds
        self.canceledDateDisplay = canceledDateDisplay
        self.canceledDateDisplayIso8601 = canceledDateDisplayIso8601
        self.deactivationDate = deactivationDate
        self.deactivationDateValue = deactivationDateValue
        self.deactivationDateInSeconds = deactivationDateInSeconds
        self.deactivationDateDisplay = deactivationDateDisplay
        self.deactivationDateDisplayIso8601 = deactivationDateDisplayIso8601
        self.sequence = sequence
        self.periods = periods
        self.remainingPeriods = remainingPeriods
        self.begin = begin
        self.beginValue = beginValue
        self.beginInSeconds = beginInSeconds
        self.beginDisplay = beginDisplay
        self.beginDisplayIso8601 = beginDisplayIso8601
        self.beginDisplayEmailEnhancements = beginDisplayEmailEnhancements
        self.beginDisplayEmailEnhancementsWithTime = beginDisplayEmailEnhancementsWithTime
        self.nextDisplayEmailEnhancements = nextDisplayEmailEnhancements
        self.nextDisplayEmailEnhancementsWithTime = nextDisplayEmailEnhancementsWithTime
        self.intervalUnit = intervalUnit
        self.intervalUnitAbbreviation = intervalUnitAbbreviation
        self.intervalLength = intervalLength
        self.intervalLengthGtOne = intervalLengthGtOne
        self.nextChargeCurrency = nextChargeCurrency
        self.nextChargeDate = nextChargeDate
        self.nextChargeDateValue = nextChargeDateValue
        self.nextChargeDateInSeconds = nextChargeDateInSeconds
        self.nextChargeDateDisplay = nextChargeDateDisplay
        self.nextChargeDateDisplayIso8601 = nextChargeDateDisplayIso8601
        self.nextChargePreTax = nextChargePreTax
        self.nextChargePreTaxDisplay = nextChargePreTaxDisplay
        self.nextChargePreTaxInPayoutCurrency = nextChargePreTaxInPayoutCurrency
        self.nextChargePreTaxInPayoutCurrencyDisplay = nextChargePreTaxInPayoutCurrencyDisplay
        self.nextChargeTotal = nextChargeTotal
        self.nextChargeTotalDisplay = nextChargeTotalDisplay
        self.nextChargeTotalInPayoutCurrency = nextChargeTotalInPayoutCurrency
        self.nextChargeTotalInPayoutCurrencyDisplay = nextChargeTotalInPayoutCurrencyDisplay
        self.nextNotificationType = nextNotificationType
        self.nextNotificationDate = nextNotificationDate
        self.nextNotificationDateValue = nextNotificationDateValue
        self.nextNotificationDateInSeconds = nextNotificationDateInSeconds
        self.nextNotificationDateDisplay = nextNotificationDateDisplay
        self.nextNotificationDateDisplayIso8601 = nextNotificationDateDisplayIso8601
        self.paymentReminder = paymentReminder
        self.paymentOverdue = paymentOverdue
        self.cancellationSetting = cancellationSetting
        self.pauseDate = pauseDate
        self.pauseDateValue = pauseDateValue
        self.pauseDateInSeconds = pauseDateInSeconds
        self.pauseDateDisplay = pauseDateDisplay
        self.pauseDateDisplayIso8601 = pauseDateDisplayIso8601
        self.resumeDate = resumeDate
        self.resumeDateValue = resumeDateValue
        self.resumeDateInSeconds = resumeDateInSeconds
        self.resumeDateDisplay = resumeDateDisplay
        self.resumeDateDisplayIso8601 = resumeDateDisplayIso8601
        self.fulfillments = fulfillments
        self.instructions = instructions
        self.initialOrderId = initialOrderId
        self.initialOrderReference = initialOrderReference
        self.action = action
        self.result = result
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.quote = try container.decodeNullableIfPresent(String.self, forKey: .quote)
        self.subscription = try container.decodeIfPresent(String.self, forKey: .subscription)
        self.active = try container.decodeIfPresent(Bool.self, forKey: .active)
        self.state = try container.decodeIfPresent(String.self, forKey: .state)
        self.isSubscriptionEligibleForPauseByBuyer = try container.decodeIfPresent(Bool.self, forKey: .isSubscriptionEligibleForPauseByBuyer)
        self.isPauseScheduled = try container.decodeIfPresent(Bool.self, forKey: .isPauseScheduled)
        self.changed = try container.decodeIfPresent(Int64.self, forKey: .changed)
        self.changedValue = try container.decodeIfPresent(Int64.self, forKey: .changedValue)
        self.changedInSeconds = try container.decodeIfPresent(Int64.self, forKey: .changedInSeconds)
        self.changedDisplay = try container.decodeIfPresent(String.self, forKey: .changedDisplay)
        self.changedDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .changedDisplayIso8601)
        self.changedDisplayEmailEnhancements = try container.decodeIfPresent(String.self, forKey: .changedDisplayEmailEnhancements)
        self.changedDisplayEmailEnhancementsWithTime = try container.decodeIfPresent(String.self, forKey: .changedDisplayEmailEnhancementsWithTime)
        self.live = try container.decodeIfPresent(Bool.self, forKey: .live)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.account = try container.decodeIfPresent(String.self, forKey: .account)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.sku = try container.decodeNullableIfPresent(String.self, forKey: .sku)
        self.display = try container.decodeIfPresent(String.self, forKey: .display)
        self.quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
        self.adhoc = try container.decodeIfPresent(Bool.self, forKey: .adhoc)
        self.autoRenew = try container.decodeIfPresent(Bool.self, forKey: .autoRenew)
        self.price = try container.decodeIfPresent(Float.self, forKey: .price)
        self.priceDisplay = try container.decodeIfPresent(String.self, forKey: .priceDisplay)
        self.priceInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .priceInPayoutCurrency)
        self.priceInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .priceInPayoutCurrencyDisplay)
        self.discount = try container.decodeIfPresent(Float.self, forKey: .discount)
        self.discountDisplay = try container.decodeIfPresent(String.self, forKey: .discountDisplay)
        self.discountInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .discountInPayoutCurrency)
        self.discountInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .discountInPayoutCurrencyDisplay)
        self.subtotal = try container.decodeIfPresent(Float.self, forKey: .subtotal)
        self.subtotalDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalDisplay)
        self.subtotalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .subtotalInPayoutCurrency)
        self.subtotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .subtotalInPayoutCurrencyDisplay)
        self.next = try container.decodeIfPresent(Int64.self, forKey: .next)
        self.nextValue = try container.decodeIfPresent(Int64.self, forKey: .nextValue)
        self.nextInSeconds = try container.decodeIfPresent(Int64.self, forKey: .nextInSeconds)
        self.nextDisplay = try container.decodeIfPresent(String.self, forKey: .nextDisplay)
        self.nextDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .nextDisplayIso8601)
        self.end = try container.decodeNullableIfPresent(String.self, forKey: .end)
        self.endValue = try container.decodeNullableIfPresent(String.self, forKey: .endValue)
        self.endInSeconds = try container.decodeNullableIfPresent(Int64.self, forKey: .endInSeconds)
        self.endDisplay = try container.decodeNullableIfPresent(String.self, forKey: .endDisplay)
        self.endDisplayIso8601 = try container.decodeNullableIfPresent(CalendarDate.self, forKey: .endDisplayIso8601)
        self.canceledDate = try container.decodeNullableIfPresent(String.self, forKey: .canceledDate)
        self.canceledDateValue = try container.decodeNullableIfPresent(String.self, forKey: .canceledDateValue)
        self.canceledDateInSeconds = try container.decodeNullableIfPresent(Int64.self, forKey: .canceledDateInSeconds)
        self.canceledDateDisplay = try container.decodeNullableIfPresent(String.self, forKey: .canceledDateDisplay)
        self.canceledDateDisplayIso8601 = try container.decodeNullableIfPresent(CalendarDate.self, forKey: .canceledDateDisplayIso8601)
        self.deactivationDate = try container.decodeNullableIfPresent(String.self, forKey: .deactivationDate)
        self.deactivationDateValue = try container.decodeNullableIfPresent(String.self, forKey: .deactivationDateValue)
        self.deactivationDateInSeconds = try container.decodeNullableIfPresent(Int64.self, forKey: .deactivationDateInSeconds)
        self.deactivationDateDisplay = try container.decodeNullableIfPresent(String.self, forKey: .deactivationDateDisplay)
        self.deactivationDateDisplayIso8601 = try container.decodeNullableIfPresent(CalendarDate.self, forKey: .deactivationDateDisplayIso8601)
        self.sequence = try container.decodeIfPresent(Int.self, forKey: .sequence)
        self.periods = try container.decodeNullableIfPresent(String.self, forKey: .periods)
        self.remainingPeriods = try container.decodeNullableIfPresent(String.self, forKey: .remainingPeriods)
        self.begin = try container.decodeIfPresent(Int64.self, forKey: .begin)
        self.beginValue = try container.decodeIfPresent(Int64.self, forKey: .beginValue)
        self.beginInSeconds = try container.decodeIfPresent(Int64.self, forKey: .beginInSeconds)
        self.beginDisplay = try container.decodeIfPresent(String.self, forKey: .beginDisplay)
        self.beginDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .beginDisplayIso8601)
        self.beginDisplayEmailEnhancements = try container.decodeIfPresent(String.self, forKey: .beginDisplayEmailEnhancements)
        self.beginDisplayEmailEnhancementsWithTime = try container.decodeIfPresent(String.self, forKey: .beginDisplayEmailEnhancementsWithTime)
        self.nextDisplayEmailEnhancements = try container.decodeIfPresent(String.self, forKey: .nextDisplayEmailEnhancements)
        self.nextDisplayEmailEnhancementsWithTime = try container.decodeIfPresent(String.self, forKey: .nextDisplayEmailEnhancementsWithTime)
        self.intervalUnit = try container.decodeIfPresent(String.self, forKey: .intervalUnit)
        self.intervalUnitAbbreviation = try container.decodeIfPresent(String.self, forKey: .intervalUnitAbbreviation)
        self.intervalLength = try container.decodeIfPresent(Int.self, forKey: .intervalLength)
        self.intervalLengthGtOne = try container.decodeIfPresent(Bool.self, forKey: .intervalLengthGtOne)
        self.nextChargeCurrency = try container.decodeIfPresent(String.self, forKey: .nextChargeCurrency)
        self.nextChargeDate = try container.decodeIfPresent(Int64.self, forKey: .nextChargeDate)
        self.nextChargeDateValue = try container.decodeIfPresent(Int64.self, forKey: .nextChargeDateValue)
        self.nextChargeDateInSeconds = try container.decodeIfPresent(Int64.self, forKey: .nextChargeDateInSeconds)
        self.nextChargeDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeDateDisplay)
        self.nextChargeDateDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .nextChargeDateDisplayIso8601)
        self.nextChargePreTax = try container.decodeIfPresent(Float.self, forKey: .nextChargePreTax)
        self.nextChargePreTaxDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargePreTaxDisplay)
        self.nextChargePreTaxInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .nextChargePreTaxInPayoutCurrency)
        self.nextChargePreTaxInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargePreTaxInPayoutCurrencyDisplay)
        self.nextChargeTotal = try container.decodeIfPresent(Float.self, forKey: .nextChargeTotal)
        self.nextChargeTotalDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeTotalDisplay)
        self.nextChargeTotalInPayoutCurrency = try container.decodeIfPresent(Float.self, forKey: .nextChargeTotalInPayoutCurrency)
        self.nextChargeTotalInPayoutCurrencyDisplay = try container.decodeIfPresent(String.self, forKey: .nextChargeTotalInPayoutCurrencyDisplay)
        self.nextNotificationType = try container.decodeIfPresent(String.self, forKey: .nextNotificationType)
        self.nextNotificationDate = try container.decodeIfPresent(Int64.self, forKey: .nextNotificationDate)
        self.nextNotificationDateValue = try container.decodeIfPresent(Int64.self, forKey: .nextNotificationDateValue)
        self.nextNotificationDateInSeconds = try container.decodeIfPresent(Int64.self, forKey: .nextNotificationDateInSeconds)
        self.nextNotificationDateDisplay = try container.decodeIfPresent(String.self, forKey: .nextNotificationDateDisplay)
        self.nextNotificationDateDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .nextNotificationDateDisplayIso8601)
        self.paymentReminder = try container.decodeIfPresent(PauseSubscriptionResponsePaymentReminder.self, forKey: .paymentReminder)
        self.paymentOverdue = try container.decodeIfPresent(PauseSubscriptionResponsePaymentOverdue.self, forKey: .paymentOverdue)
        self.cancellationSetting = try container.decodeIfPresent(PauseSubscriptionResponseCancellationSetting.self, forKey: .cancellationSetting)
        self.pauseDate = try container.decodeIfPresent(Int64.self, forKey: .pauseDate)
        self.pauseDateValue = try container.decodeIfPresent(Int64.self, forKey: .pauseDateValue)
        self.pauseDateInSeconds = try container.decodeIfPresent(Int64.self, forKey: .pauseDateInSeconds)
        self.pauseDateDisplay = try container.decodeIfPresent(String.self, forKey: .pauseDateDisplay)
        self.pauseDateDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .pauseDateDisplayIso8601)
        self.resumeDate = try container.decodeIfPresent(Int64.self, forKey: .resumeDate)
        self.resumeDateValue = try container.decodeIfPresent(Int64.self, forKey: .resumeDateValue)
        self.resumeDateInSeconds = try container.decodeIfPresent(Int64.self, forKey: .resumeDateInSeconds)
        self.resumeDateDisplay = try container.decodeIfPresent(String.self, forKey: .resumeDateDisplay)
        self.resumeDateDisplayIso8601 = try container.decodeIfPresent(CalendarDate.self, forKey: .resumeDateDisplayIso8601)
        self.fulfillments = try container.decodeIfPresent([String: JSONValue].self, forKey: .fulfillments)
        self.instructions = try container.decodeIfPresent([PauseSubscriptionResponseInstructionsItem].self, forKey: .instructions)
        self.initialOrderId = try container.decodeIfPresent(String.self, forKey: .initialOrderId)
        self.initialOrderReference = try container.decodeIfPresent(String.self, forKey: .initialOrderReference)
        self.action = try container.decodeIfPresent(String.self, forKey: .action)
        self.result = try container.decodeIfPresent(String.self, forKey: .result)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeNullableIfPresent(self.quote, forKey: .quote)
        try container.encodeIfPresent(self.subscription, forKey: .subscription)
        try container.encodeIfPresent(self.active, forKey: .active)
        try container.encodeIfPresent(self.state, forKey: .state)
        try container.encodeIfPresent(self.isSubscriptionEligibleForPauseByBuyer, forKey: .isSubscriptionEligibleForPauseByBuyer)
        try container.encodeIfPresent(self.isPauseScheduled, forKey: .isPauseScheduled)
        try container.encodeIfPresent(self.changed, forKey: .changed)
        try container.encodeIfPresent(self.changedValue, forKey: .changedValue)
        try container.encodeIfPresent(self.changedInSeconds, forKey: .changedInSeconds)
        try container.encodeIfPresent(self.changedDisplay, forKey: .changedDisplay)
        try container.encodeIfPresent(self.changedDisplayIso8601, forKey: .changedDisplayIso8601)
        try container.encodeIfPresent(self.changedDisplayEmailEnhancements, forKey: .changedDisplayEmailEnhancements)
        try container.encodeIfPresent(self.changedDisplayEmailEnhancementsWithTime, forKey: .changedDisplayEmailEnhancementsWithTime)
        try container.encodeIfPresent(self.live, forKey: .live)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeNullableIfPresent(self.sku, forKey: .sku)
        try container.encodeIfPresent(self.display, forKey: .display)
        try container.encodeIfPresent(self.quantity, forKey: .quantity)
        try container.encodeIfPresent(self.adhoc, forKey: .adhoc)
        try container.encodeIfPresent(self.autoRenew, forKey: .autoRenew)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.priceDisplay, forKey: .priceDisplay)
        try container.encodeIfPresent(self.priceInPayoutCurrency, forKey: .priceInPayoutCurrency)
        try container.encodeIfPresent(self.priceInPayoutCurrencyDisplay, forKey: .priceInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.discount, forKey: .discount)
        try container.encodeIfPresent(self.discountDisplay, forKey: .discountDisplay)
        try container.encodeIfPresent(self.discountInPayoutCurrency, forKey: .discountInPayoutCurrency)
        try container.encodeIfPresent(self.discountInPayoutCurrencyDisplay, forKey: .discountInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.subtotalDisplay, forKey: .subtotalDisplay)
        try container.encodeIfPresent(self.subtotalInPayoutCurrency, forKey: .subtotalInPayoutCurrency)
        try container.encodeIfPresent(self.subtotalInPayoutCurrencyDisplay, forKey: .subtotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.next, forKey: .next)
        try container.encodeIfPresent(self.nextValue, forKey: .nextValue)
        try container.encodeIfPresent(self.nextInSeconds, forKey: .nextInSeconds)
        try container.encodeIfPresent(self.nextDisplay, forKey: .nextDisplay)
        try container.encodeIfPresent(self.nextDisplayIso8601, forKey: .nextDisplayIso8601)
        try container.encodeNullableIfPresent(self.end, forKey: .end)
        try container.encodeNullableIfPresent(self.endValue, forKey: .endValue)
        try container.encodeNullableIfPresent(self.endInSeconds, forKey: .endInSeconds)
        try container.encodeNullableIfPresent(self.endDisplay, forKey: .endDisplay)
        try container.encodeNullableIfPresent(self.endDisplayIso8601, forKey: .endDisplayIso8601)
        try container.encodeNullableIfPresent(self.canceledDate, forKey: .canceledDate)
        try container.encodeNullableIfPresent(self.canceledDateValue, forKey: .canceledDateValue)
        try container.encodeNullableIfPresent(self.canceledDateInSeconds, forKey: .canceledDateInSeconds)
        try container.encodeNullableIfPresent(self.canceledDateDisplay, forKey: .canceledDateDisplay)
        try container.encodeNullableIfPresent(self.canceledDateDisplayIso8601, forKey: .canceledDateDisplayIso8601)
        try container.encodeNullableIfPresent(self.deactivationDate, forKey: .deactivationDate)
        try container.encodeNullableIfPresent(self.deactivationDateValue, forKey: .deactivationDateValue)
        try container.encodeNullableIfPresent(self.deactivationDateInSeconds, forKey: .deactivationDateInSeconds)
        try container.encodeNullableIfPresent(self.deactivationDateDisplay, forKey: .deactivationDateDisplay)
        try container.encodeNullableIfPresent(self.deactivationDateDisplayIso8601, forKey: .deactivationDateDisplayIso8601)
        try container.encodeIfPresent(self.sequence, forKey: .sequence)
        try container.encodeNullableIfPresent(self.periods, forKey: .periods)
        try container.encodeNullableIfPresent(self.remainingPeriods, forKey: .remainingPeriods)
        try container.encodeIfPresent(self.begin, forKey: .begin)
        try container.encodeIfPresent(self.beginValue, forKey: .beginValue)
        try container.encodeIfPresent(self.beginInSeconds, forKey: .beginInSeconds)
        try container.encodeIfPresent(self.beginDisplay, forKey: .beginDisplay)
        try container.encodeIfPresent(self.beginDisplayIso8601, forKey: .beginDisplayIso8601)
        try container.encodeIfPresent(self.beginDisplayEmailEnhancements, forKey: .beginDisplayEmailEnhancements)
        try container.encodeIfPresent(self.beginDisplayEmailEnhancementsWithTime, forKey: .beginDisplayEmailEnhancementsWithTime)
        try container.encodeIfPresent(self.nextDisplayEmailEnhancements, forKey: .nextDisplayEmailEnhancements)
        try container.encodeIfPresent(self.nextDisplayEmailEnhancementsWithTime, forKey: .nextDisplayEmailEnhancementsWithTime)
        try container.encodeIfPresent(self.intervalUnit, forKey: .intervalUnit)
        try container.encodeIfPresent(self.intervalUnitAbbreviation, forKey: .intervalUnitAbbreviation)
        try container.encodeIfPresent(self.intervalLength, forKey: .intervalLength)
        try container.encodeIfPresent(self.intervalLengthGtOne, forKey: .intervalLengthGtOne)
        try container.encodeIfPresent(self.nextChargeCurrency, forKey: .nextChargeCurrency)
        try container.encodeIfPresent(self.nextChargeDate, forKey: .nextChargeDate)
        try container.encodeIfPresent(self.nextChargeDateValue, forKey: .nextChargeDateValue)
        try container.encodeIfPresent(self.nextChargeDateInSeconds, forKey: .nextChargeDateInSeconds)
        try container.encodeIfPresent(self.nextChargeDateDisplay, forKey: .nextChargeDateDisplay)
        try container.encodeIfPresent(self.nextChargeDateDisplayIso8601, forKey: .nextChargeDateDisplayIso8601)
        try container.encodeIfPresent(self.nextChargePreTax, forKey: .nextChargePreTax)
        try container.encodeIfPresent(self.nextChargePreTaxDisplay, forKey: .nextChargePreTaxDisplay)
        try container.encodeIfPresent(self.nextChargePreTaxInPayoutCurrency, forKey: .nextChargePreTaxInPayoutCurrency)
        try container.encodeIfPresent(self.nextChargePreTaxInPayoutCurrencyDisplay, forKey: .nextChargePreTaxInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.nextChargeTotal, forKey: .nextChargeTotal)
        try container.encodeIfPresent(self.nextChargeTotalDisplay, forKey: .nextChargeTotalDisplay)
        try container.encodeIfPresent(self.nextChargeTotalInPayoutCurrency, forKey: .nextChargeTotalInPayoutCurrency)
        try container.encodeIfPresent(self.nextChargeTotalInPayoutCurrencyDisplay, forKey: .nextChargeTotalInPayoutCurrencyDisplay)
        try container.encodeIfPresent(self.nextNotificationType, forKey: .nextNotificationType)
        try container.encodeIfPresent(self.nextNotificationDate, forKey: .nextNotificationDate)
        try container.encodeIfPresent(self.nextNotificationDateValue, forKey: .nextNotificationDateValue)
        try container.encodeIfPresent(self.nextNotificationDateInSeconds, forKey: .nextNotificationDateInSeconds)
        try container.encodeIfPresent(self.nextNotificationDateDisplay, forKey: .nextNotificationDateDisplay)
        try container.encodeIfPresent(self.nextNotificationDateDisplayIso8601, forKey: .nextNotificationDateDisplayIso8601)
        try container.encodeIfPresent(self.paymentReminder, forKey: .paymentReminder)
        try container.encodeIfPresent(self.paymentOverdue, forKey: .paymentOverdue)
        try container.encodeIfPresent(self.cancellationSetting, forKey: .cancellationSetting)
        try container.encodeIfPresent(self.pauseDate, forKey: .pauseDate)
        try container.encodeIfPresent(self.pauseDateValue, forKey: .pauseDateValue)
        try container.encodeIfPresent(self.pauseDateInSeconds, forKey: .pauseDateInSeconds)
        try container.encodeIfPresent(self.pauseDateDisplay, forKey: .pauseDateDisplay)
        try container.encodeIfPresent(self.pauseDateDisplayIso8601, forKey: .pauseDateDisplayIso8601)
        try container.encodeIfPresent(self.resumeDate, forKey: .resumeDate)
        try container.encodeIfPresent(self.resumeDateValue, forKey: .resumeDateValue)
        try container.encodeIfPresent(self.resumeDateInSeconds, forKey: .resumeDateInSeconds)
        try container.encodeIfPresent(self.resumeDateDisplay, forKey: .resumeDateDisplay)
        try container.encodeIfPresent(self.resumeDateDisplayIso8601, forKey: .resumeDateDisplayIso8601)
        try container.encodeIfPresent(self.fulfillments, forKey: .fulfillments)
        try container.encodeIfPresent(self.instructions, forKey: .instructions)
        try container.encodeIfPresent(self.initialOrderId, forKey: .initialOrderId)
        try container.encodeIfPresent(self.initialOrderReference, forKey: .initialOrderReference)
        try container.encodeIfPresent(self.action, forKey: .action)
        try container.encodeIfPresent(self.result, forKey: .result)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case quote
        case subscription
        case active
        case state
        case isSubscriptionEligibleForPauseByBuyer
        case isPauseScheduled
        case changed
        case changedValue
        case changedInSeconds
        case changedDisplay
        case changedDisplayIso8601 = "changedDisplayISO8601"
        case changedDisplayEmailEnhancements
        case changedDisplayEmailEnhancementsWithTime
        case live
        case currency
        case account
        case product
        case sku
        case display
        case quantity
        case adhoc
        case autoRenew
        case price
        case priceDisplay
        case priceInPayoutCurrency
        case priceInPayoutCurrencyDisplay
        case discount
        case discountDisplay
        case discountInPayoutCurrency
        case discountInPayoutCurrencyDisplay
        case subtotal
        case subtotalDisplay
        case subtotalInPayoutCurrency
        case subtotalInPayoutCurrencyDisplay
        case next
        case nextValue
        case nextInSeconds
        case nextDisplay
        case nextDisplayIso8601 = "nextDisplayISO8601"
        case end
        case endValue
        case endInSeconds
        case endDisplay
        case endDisplayIso8601 = "endDisplayISO8601"
        case canceledDate
        case canceledDateValue
        case canceledDateInSeconds
        case canceledDateDisplay
        case canceledDateDisplayIso8601 = "canceledDateDisplayISO8601"
        case deactivationDate
        case deactivationDateValue
        case deactivationDateInSeconds
        case deactivationDateDisplay
        case deactivationDateDisplayIso8601 = "deactivationDateDisplayISO8601"
        case sequence
        case periods
        case remainingPeriods
        case begin
        case beginValue
        case beginInSeconds
        case beginDisplay
        case beginDisplayIso8601 = "beginDisplayISO8601"
        case beginDisplayEmailEnhancements
        case beginDisplayEmailEnhancementsWithTime
        case nextDisplayEmailEnhancements
        case nextDisplayEmailEnhancementsWithTime
        case intervalUnit
        case intervalUnitAbbreviation
        case intervalLength
        case intervalLengthGtOne
        case nextChargeCurrency
        case nextChargeDate
        case nextChargeDateValue
        case nextChargeDateInSeconds
        case nextChargeDateDisplay
        case nextChargeDateDisplayIso8601 = "nextChargeDateDisplayISO8601"
        case nextChargePreTax
        case nextChargePreTaxDisplay
        case nextChargePreTaxInPayoutCurrency
        case nextChargePreTaxInPayoutCurrencyDisplay
        case nextChargeTotal
        case nextChargeTotalDisplay
        case nextChargeTotalInPayoutCurrency
        case nextChargeTotalInPayoutCurrencyDisplay
        case nextNotificationType
        case nextNotificationDate
        case nextNotificationDateValue
        case nextNotificationDateInSeconds
        case nextNotificationDateDisplay
        case nextNotificationDateDisplayIso8601 = "nextNotificationDateDisplayISO8601"
        case paymentReminder
        case paymentOverdue
        case cancellationSetting
        case pauseDate
        case pauseDateValue
        case pauseDateInSeconds
        case pauseDateDisplay
        case pauseDateDisplayIso8601 = "pauseDateDisplayISO8601"
        case resumeDate
        case resumeDateValue
        case resumeDateInSeconds
        case resumeDateDisplay
        case resumeDateDisplayIso8601 = "resumeDateDisplayISO8601"
        case fulfillments
        case instructions
        case initialOrderId
        case initialOrderReference
        case action
        case result
    }
}