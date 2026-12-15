import Foundation

extension Requests {
    public struct GenerateSubscriptionReportRequest: Codable, Hashable, Sendable {
        /// Filtering criteria for the subscription report, including date ranges, product filters, country codes, and segments.
        public let filter: GenerateSubscriptionReportRequestFilter
        /// Columns to include in the subscription report:
        ///
        /// | Column                     | Description                                                                                                     |
        /// |----------------------------|-----------------------------------------------------------------------------------------------------------------|
        /// | `activations`             | Number of activations in the selected period.                                                                    |
        /// | `arr`                     | Cumulative Annual Run Rate until endDate.                                                                        |
        /// | `average_mrr`             | Cumulative Average MRR until endDate.                                                                            |
        /// | `buyer_email`             | Buyer’s email address.                                                                                           |
        /// | `buyer_id`                | Unique ID for the buyer.                                                                                         |
        /// | `cancellations`           | Number of cancellations in the selected period.                                                                  |
        /// | `chargeback_true_false`   | `true` if the order was charged back, `false` if successful.                                                     |
        /// | `churn_type`              | Churn type if canceled.                                                                                          |
        /// | `company_id`              | Seller's unique ID.                                                                                              |
        /// | `company_name`            | Seller's name.                                                                                                   |
        /// | `country_iso`             | 2-letter ISO country code.                                                                                       |
        /// | `country_name`            | English country name.                                                                                            |
        /// | `coupon`                  | The coupon code used.                                                                                            |
        /// | `customer_churn`          | Subscriber loss over prior 30 days / active customers 30 days ago.                                              |
        /// | `discount`                | Discount amount.                                                                                                 |
        /// | `driving_offer_type`      | e.g., cross-sell, upsell, bundle, addon, etc.                                                                    |
        /// | `driving_product_path`    | Parent product path.                                                                                             |
        /// | `lifetime_value`          | Average MRR / customer churn.                                                                                    |
        /// | `mrr`                     | Cumulative Monthly Recurring Revenue until endDate.                                                               |
        /// | `mrr_decrease`            | MRR decrease.                                                                                                    |
        /// | `mrr_downgrade`           | MRR from downgrades in the selected period.                                                                      |
        /// | `mrr_growth_rate`         | (current MRR - MRR 30 days ago) / (MRR 30 days ago).                                                              |
        /// | `mrr_increase`            | MRR increase in the selected period.                                                                             |
        /// | `mrr_paused`              | MRR from pauses in the selected period.                                                                          |
        /// | `mrr_resumed`             | MRR from resumes in the selected period.                                                                         |
        /// | `mrr_upgrade`             | MRR from upgrades in the selected period.                                                                        |
        /// | `new_subscribers`         | Number of new subscribers in the selected period.                                                                |
        /// | `occurred_date`           | Date of the subscription.                                                                                        |
        /// | `order_id`                | Order ID.                                                                                                        |
        /// | `product_display_name`    | Display name of the product.                                                                                     |
        /// | `product_id`              | Internal product ID.                                                                                             |
        /// | `product_name`            | Product name.                                                                                                    |
        /// | `product_path`            | Primary key for the product.                                                                                     |
        /// | `purchase_type`           | `first` or `recurring` (renewal).                                                                                |
        /// | `return_true_false`       | `true` if returned, `false` otherwise.                                                                           |
        /// | `revenue_churn`           | (MRR decrease) / (MRR 30 days ago).                                                                              |
        /// | `segment`                 | Group label for a product/country set.                                                                           |
        /// | `store_id`                | ID of the store.                                                                                                 |
        /// | `store_name`              | Name of the store.                                                                                               |
        /// | `subscriber_loss`         | Subscribers lost in the selected period.                                                                         |
        /// | `subscribers`             | Cumulative subscribers until endDate.                                                                            |
        /// | `subscription_id`         | Unique subscription identifier.                                                                                  |
        /// | `subscription_period`     | Length of the subscription.                                                                                      |
        /// | `subscription_period_end` | End date of the subscription period.                                                                             |
        /// | `subscription_period_start` | Start date of the subscription period.                                                                         |
        /// | `subscription_quantity`   | Subscription units from order creation.                                                                          |
        /// | `subscription_start_date` | The subscription’s start date.                                                                                   |
        /// | `subscription_status`     | The subscription status.                                                                                         |
        /// | `subscription_true_false` | `true` if subscription product, `false` for a one-time product.                                                  |
        /// | `subscriptions`           | Cumulative subscriptions until endDate.                                                                          |
        /// | `sync_date`               | The last sync date for the data.                                                                                 |
        /// | `transaction_currency`    | Currency of the order.                                                                                           |
        /// | `transaction_date`        | Date of the order.                                                                                               |
        /// | `transaction_day`         | Day-month of the transaction.                                                                                    |
        /// | `transaction_month`       | Month of the transaction.                                                                                        |
        /// | `transaction_time_utc`    | UTC time of the transaction.                                                                                     |
        /// | `transaction_year`        | Year of the transaction.                                                                                         |
        public let reportColumns: [String]
        /// Fields used to group or aggregate the data:
        ///
        /// | Field                      | Description                                    |
        /// |----------------------------|------------------------------------------------|
        /// | `buyer_email`             | Buyer’s email address.                         |
        /// | `buyer_id`                | Unique ID for the buyer’s orders.             |
        /// | `company_id`              | The seller’s unique ID.                       |
        /// | `company_name`            | The seller’s name.                            |
        /// | `country_iso`             | 2-letter ISO country code.                    |
        /// | `country_name`            | English name for the country.                 |
        /// | `coupon`                  | The coupon code used.                         |
        /// | `chargeback_true_false`   | `true` if order charged back, `false` if not. |
        /// | `churn_type`              | Churn type when canceled.                     |
        /// | `discount`                | The discount amount.                          |
        /// | `driving_offer_type`      | e.g., cross-sell, upsell, addon, etc.         |
        /// | `driving_product_path`    | The parent product path.                      |
        /// | `occurred_date`           | The date of the subscription.                |
        /// | `order_id`                | The order ID.                                 |
        /// | `product_display_name`    | Display name of the product.                  |
        /// | `product_id`              | Internal product ID.                          |
        /// | `product_name`            | Product name.                                 |
        /// | `product_path`            | Primary product path.                         |
        /// | `purchase_type`           | `first` or `recurring` (renewal).            |
        /// | `return_true_false`       | `true` if returned, `false` otherwise.        |
        /// | `segment`                 | Groups products/countries with shared traits. |
        /// | `store_id`                | The store’s ID.                               |
        /// | `store_name`              | The store’s name.                             |
        /// | `subscription_id`         | Unique subscription identifier.              |
        /// | `subscription_period`     | The subscription length.                      |
        /// | `subscription_period_end` | End date of the subscription period.          |
        /// | `subscription_period_start`| Start date of the subscription period.       |
        /// | `subscription_start_date` | The subscription start date.                  |
        /// | `subscription_status`     | The subscription status.                      |
        /// | `subscription_true_false` | `true` if subscription product, `false` if not.|
        /// | `sync_date`               | Last sync date.                               |
        /// | `transaction_currency`    | The currency of the order.                    |
        /// | `transaction_date`        | The date of the order.                        |
        /// | `transaction_day`         | Day-month of the subscription transaction.    |
        /// | `transaction_month`       | Month of the transaction.                     |
        /// | `transaction_year`        | Year of the transaction.                      |
        public let groupBy: [String]
        /// Number of records to return per page.
        public let pageCount: Int?
        /// Specifies the page number of results to be returned.
        public let pageNumber: Int?
        /// Indicates if the report generation was requested asynchronously.
        public let async: Bool?
        /// List of emails to notify upon job completion.
        public let notificationEmails: [String]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            filter: GenerateSubscriptionReportRequestFilter,
            reportColumns: [String],
            groupBy: [String],
            pageCount: Int? = nil,
            pageNumber: Int? = nil,
            async: Bool? = nil,
            notificationEmails: [String]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.filter = filter
            self.reportColumns = reportColumns
            self.groupBy = groupBy
            self.pageCount = pageCount
            self.pageNumber = pageNumber
            self.async = async
            self.notificationEmails = notificationEmails
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.filter = try container.decode(GenerateSubscriptionReportRequestFilter.self, forKey: .filter)
            self.reportColumns = try container.decode([String].self, forKey: .reportColumns)
            self.groupBy = try container.decode([String].self, forKey: .groupBy)
            self.pageCount = try container.decodeIfPresent(Int.self, forKey: .pageCount)
            self.pageNumber = try container.decodeIfPresent(Int.self, forKey: .pageNumber)
            self.async = try container.decodeIfPresent(Bool.self, forKey: .async)
            self.notificationEmails = try container.decodeIfPresent([String].self, forKey: .notificationEmails)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.filter, forKey: .filter)
            try container.encode(self.reportColumns, forKey: .reportColumns)
            try container.encode(self.groupBy, forKey: .groupBy)
            try container.encodeIfPresent(self.pageCount, forKey: .pageCount)
            try container.encodeIfPresent(self.pageNumber, forKey: .pageNumber)
            try container.encodeIfPresent(self.async, forKey: .async)
            try container.encodeIfPresent(self.notificationEmails, forKey: .notificationEmails)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case filter
            case reportColumns
            case groupBy
            case pageCount
            case pageNumber
            case async
            case notificationEmails
        }
    }
}