import Foundation
import Testing
import DFS

@Suite("ProformaInvoiceClient Wire Tests") struct ProformaInvoiceClientWireTests {
    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invoice": {
                    "id": "proforma12345",
                    "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                    "product": "subscription1monthly",
                    "quantity": 2,
                    "total_price": {
                      "USD": 200
                    },
                    "prorated": false,
                    "language": "es",
                    "created_at": "2025-01-01T12:34:56Z"
                  },
                  "proformaInvoiceHeader": {
                    "currency": "USD",
                    "timezone": "UTC",
                    "language": "es",
                    "message": "Esta factura y el monto en la proxima fecha de pago son validos siempre y cuando no haya cambios en el plan de suscripcion y/o los detalles de facturacion desde la fecha de hoy hasta la proxima fecha de cobro.",
                    "logoUrl": "https://example.com/logo.png",
                    "proFormaInvoiceCreationDate": 1656016000000,
                    "proFormaInvoiceCreationDateDisplay": "02/14/25",
                    "proFormaInvoiceCreationDateDisplayISO8601": "2025-02-14",
                    "proFormaInvoiceExpirationDate": 1658617600000,
                    "proFormaInvoiceExpirationDateDisplay": "02/14/25",
                    "proFormaInvoiceExpirationDateDisplayISO8601": "2025-02-14"
                  },
                  "supportContact": {
                    "name": "FastSpring Support",
                    "email": "support@fastspring.com",
                    "url": "https://www.fastspring.com/support"
                  },
                  "merchantContact": {
                    "merchantName": "FastSpring",
                    "merchantAddress": "11 W Victoria St Suite 207A Santa Barbara, CA 93101 US"
                  },
                  "coTerm": {
                    "account": "account123",
                    "coTermGroupId": "coTermGroup123"
                  },
                  "contact": {
                    "email": "customer@example.com",
                    "firstName": "John",
                    "phone": "123-456-7890",
                    "company": "Customer Company",
                    "address": {
                      "accountId": "account123",
                      "addressLine1": "123 Main St",
                      "city": "Anytown",
                      "region": "CA",
                      "postalCode": "12345",
                      "country": "US"
                    }
                  },
                  "items": {
                    "subscription": "aBCDE12fGH3iJkL4mNOpqr",
                    "product": "subscription1monthly",
                    "quantity": 2,
                    "price": {
                      "USD": 200
                    }
                  }
                }
                """#.utf8
            )
        )
        let client = DFSClient(
            baseURL: "https://api.fern.com",
            username: "<username>",
            password: "<password>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ProformaCreateInvoiceResponse(
            invoice: Optional(ProformaCreateInvoiceResponseInvoice(
                id: Optional("proforma12345"),
                subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                product: Optional("subscription1monthly"),
                quantity: Optional(2),
                totalPrice: Optional(ProformaCreateInvoiceResponseInvoiceTotalPrice(
                    usd: Optional(200)
                )),
                prorated: Optional(false),
                language: Optional("es"),
                createdAt: Optional(try! Date("2025-01-01T12:34:56Z", strategy: .iso8601))
            )),
            proformaInvoiceHeader: Optional(ProformaCreateInvoiceResponseProformaInvoiceHeader(
                currency: Optional("USD"),
                timezone: Optional("UTC"),
                language: Optional("es"),
                message: Optional("Esta factura y el monto en la proxima fecha de pago son validos siempre y cuando no haya cambios en el plan de suscripcion y/o los detalles de facturacion desde la fecha de hoy hasta la proxima fecha de cobro."),
                logoUrl: Optional("https://example.com/logo.png"),
                proFormaInvoiceCreationDate: Optional(1656016000000),
                proFormaInvoiceCreationDateDisplay: Optional("02/14/25"),
                proFormaInvoiceCreationDateDisplayIso8601: Optional("2025-02-14"),
                proFormaInvoiceExpirationDate: Optional(1658617600000),
                proFormaInvoiceExpirationDateDisplay: Optional("02/14/25"),
                proFormaInvoiceExpirationDateDisplayIso8601: Optional("2025-02-14")
            )),
            supportContact: Optional(ProformaCreateInvoiceResponseSupportContact(
                name: Optional("FastSpring Support"),
                email: Optional("support@fastspring.com"),
                url: Optional("https://www.fastspring.com/support")
            )),
            merchantContact: Optional(ProformaCreateInvoiceResponseMerchantContact(
                merchantName: Optional("FastSpring"),
                merchantAddress: Optional("11 W Victoria St Suite 207A Santa Barbara, CA 93101 US")
            )),
            coTerm: Optional(ProformaCreateInvoiceResponseCoTerm(
                account: Optional("account123"),
                coTermGroupId: Optional("coTermGroup123")
            )),
            contact: Optional(ProformaCreateInvoiceResponseContact(
                email: Optional("customer@example.com"),
                firstName: Optional("John"),
                phone: Optional("123-456-7890"),
                company: Optional("Customer Company"),
                address: Optional(ProformaCreateInvoiceResponseContactAddress(
                    accountId: Optional("account123"),
                    addressLine1: Optional("123 Main St"),
                    city: Optional("Anytown"),
                    region: Optional("CA"),
                    postalCode: Optional("12345"),
                    country: Optional("US")
                ))
            )),
            items: Optional(ProformaCreateInvoiceResponseItems(
                subscription: Optional("aBCDE12fGH3iJkL4mNOpqr"),
                product: Optional("subscription1monthly"),
                quantity: Optional(2),
                price: Optional(ProformaCreateInvoiceResponseItemsPrice(
                    usd: Optional(200)
                ))
            ))
        )
        let response = try await client.subscriptions.proformaInvoice.create(
            request: .init(
                subscription: "1abc2DE_FGhIjKLm3NoPQR",
                product: "subscription1monthly",
                prorate: false,
                quantity: 2
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "proformaInvoiceHeader": {
                    "currency": "USD",
                    "timezone": "UTC",
                    "language": "en",
                    "message": "This invoice and the renewal amount on the next charge date are valid as long as there are no changes to the subscription plan or billing details from today's date until the next charge date.",
                    "proFormaInvoiceCreationDate": 1719111203381,
                    "proFormaInvoiceCreationDateDisplay": "02/14/25",
                    "proFormaInvoiceCreationDateDisplayISO8601": "2025-01-01",
                    "proFormaInvoiceExpirationDate": 1720569600000,
                    "proFormaInvoiceExpirationDateDisplay": "02/14/2025",
                    "proFormaInvoiceExpirationDateDisplayISO8601": "2025-02-14"
                  },
                  "supportContact": {
                    "name": "My Tiered Pricing Model",
                    "email": "john@fastspring.com",
                    "url": "http://subscriptionmarketplace"
                  },
                  "merchantContact": {
                    "merchantName": "FastSpring",
                    "merchantAddress": "11 W Victoria St Suite 207A Santa Barbara, CA 93101 US"
                  },
                  "contact": {
                    "email": "john@fastspring.com",
                    "firstName": "John",
                    "phone": "5555555555",
                    "company": "FastSpring",
                    "address": {
                      "accountId": "Ip4hy3CCThi9Mnukvi3CAA",
                      "addressLine1": "addressLine1",
                      "city": "Santa Barbara",
                      "region": "US-CA",
                      "postalCode": "93101",
                      "country": "US"
                    }
                  },
                  "items": {
                    "subscription": "O99xUogETs-M7Ks28M4wuw",
                    "currency": "USD",
                    "timezone": "UTC",
                    "periodStartDate": 1718064000000,
                    "periodStartDateDisplay": "1/01/25",
                    "periodStartDateDisplayISO8601": "2025-01-01",
                    "periodEndDate": 1720569600000,
                    "periodEndDateDisplay": "7/10/24",
                    "periodEndDateDisplayISO8601": "2025-02-14",
                    "remainingPeriods": -1,
                    "nextChargeDate": 1720656000000,
                    "nextChargeDateDisplay": "01/08/25",
                    "nextChargeDateDisplayISO8601": "2025-01-08",
                    "isProratable": true,
                    "prorationStatus": "Available",
                    "currentPlan": {
                      "display": "Pro",
                      "product": "pro",
                      "billingFrequency": "1 month",
                      "price": 19,
                      "priceDisplay": "$19.00",
                      "discount": 5.28,
                      "discountDisplay": "$5.28",
                      "discounts": [
                        {
                          "applyDiscountImmediately": true,
                          "discountPath": "pro",
                          "percentValue": 15,
                          "discountValue": 20
                        },
                        {
                          "applyDiscountImmediately": true,
                          "discountPath": "CYBER-SALE-SELECTED-PRODUCTS",
                          "percentValue": 15,
                          "discountValue": 20
                        }
                      ],
                      "quantity": 1,
                      "subtotal": 13.72,
                      "subtotalDisplay": "$13.72",
                      "tax": 0,
                      "taxDisplay": "$0.00",
                      "total": 13.72,
                      "totalDisplay": "$13.72",
                      "taxPercent": 0,
                      "taxPercentDisplay": "0%",
                      "periodStartDate": 1718064000000,
                      "periodStartDateDisplay": "1/01/25",
                      "periodStartDateDisplayISO8601": "2025-01-01",
                      "periodEndDate": 1719100800000,
                      "periodEndDateDisplay": "6/23/24",
                      "periodEndDateDisplayISO8601": "2025-01-01",
                      "prorationUtilizedDays": 12,
                      "prorationRemainingDays": 18,
                      "prorationTotalDays": 30,
                      "proratedItemCharge": 8.23,
                      "proratedItemChargeDisplay": "$8.23",
                      "proratedItemCredit": 8.23,
                      "proratedItemCreditDisplay": "$8.23",
                      "proratedItemSubtotal": 0,
                      "proratedItemSubtotalDisplay": "$0.00",
                      "proratedItemTax": 0,
                      "proratedItemTaxDisplay": "$0.00",
                      "proratedItemTotal": 0,
                      "proratedItemTotalDisplay": "$0.00",
                      "addons": [
                        {
                          "display": "Analytics Dashboard",
                          "product": "analytics-dashboard",
                          "price": 4,
                          "priceDisplay": "$4.00",
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discounts": [
                            {
                              "discountValue": 20
                            }
                          ],
                          "quantity": 1,
                          "subtotal": 4,
                          "subtotalDisplay": "$4.00",
                          "tax": 0,
                          "taxDisplay": "$0.00",
                          "total": 4,
                          "totalDisplay": "$4.00",
                          "taxPercent": 0,
                          "taxPercentDisplay": "0%",
                          "proratedItemCharge": 0,
                          "proratedItemChargeDisplay": "$0.00",
                          "proratedItemCredit": 0,
                          "proratedItemCreditDisplay": "$0.00",
                          "proratedItemSubtotal": 0,
                          "proratedItemSubtotalDisplay": "$0.00",
                          "proratedItemTax": 0,
                          "proratedItemTaxDisplay": "$0.00",
                          "proratedItemTotal": 0,
                          "proratedItemTotalDisplay": "$0.00"
                        },
                        {
                          "display": "Marketing Automation",
                          "product": "marketing-automation",
                          "price": 7,
                          "priceDisplay": "$7.00",
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discounts": [
                            {
                              "discountValue": 20
                            }
                          ],
                          "quantity": 1,
                          "subtotal": 7,
                          "subtotalDisplay": "$7.00",
                          "tax": 0,
                          "taxDisplay": "$0.00",
                          "total": 7,
                          "totalDisplay": "$7.00",
                          "taxPercent": 0,
                          "taxPercentDisplay": "0%",
                          "proratedItemCharge": 0,
                          "proratedItemChargeDisplay": "$0.00",
                          "proratedItemCredit": 0,
                          "proratedItemCreditDisplay": "$0.00",
                          "proratedItemSubtotal": 0,
                          "proratedItemSubtotalDisplay": "$0.00",
                          "proratedItemTax": 0,
                          "proratedItemTaxDisplay": "$0.00",
                          "proratedItemTotal": 0,
                          "proratedItemTotalDisplay": "$0.00"
                        },
                        {
                          "display": "Social Media Monitoring",
                          "product": "social-media-monitoring",
                          "price": 7,
                          "priceDisplay": "$7.00",
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discounts": [
                            {
                              "discountValue": 20
                            }
                          ],
                          "quantity": 1,
                          "subtotal": 7,
                          "subtotalDisplay": "$7.00",
                          "tax": 0,
                          "taxDisplay": "$0.00",
                          "total": 7,
                          "totalDisplay": "$7.00",
                          "taxPercent": 0,
                          "taxPercentDisplay": "0%",
                          "proratedItemCharge": 0,
                          "proratedItemChargeDisplay": "$0.00",
                          "proratedItemCredit": 0,
                          "proratedItemCreditDisplay": "$0.00",
                          "proratedItemSubtotal": 0,
                          "proratedItemSubtotalDisplay": "$0.00",
                          "proratedItemTax": 0,
                          "proratedItemTaxDisplay": "$0.00",
                          "proratedItemTotal": 0,
                          "proratedItemTotalDisplay": "$0.00"
                        },
                        {
                          "display": "Email Integration",
                          "product": "email-integration",
                          "price": 5,
                          "priceDisplay": "$5.00",
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discounts": [
                            {
                              "discountValue": 20
                            }
                          ],
                          "quantity": 1,
                          "subtotal": 5,
                          "subtotalDisplay": "$5.00",
                          "tax": 0,
                          "taxDisplay": "$0.00",
                          "total": 5,
                          "totalDisplay": "$5.00",
                          "taxPercent": 0,
                          "taxPercentDisplay": "0%",
                          "proratedItemCharge": 0,
                          "proratedItemChargeDisplay": "$0.00",
                          "proratedItemCredit": 0,
                          "proratedItemCreditDisplay": "$0.00",
                          "proratedItemSubtotal": 0,
                          "proratedItemSubtotalDisplay": "$0.00",
                          "proratedItemTax": 0,
                          "proratedItemTaxDisplay": "$0.00",
                          "proratedItemTotal": 0,
                          "proratedItemTotalDisplay": "$0.00"
                        }
                      ],
                      "subscriptionSubtotal": 1.1,
                      "subscriptionSubtotalDisplay": "subscriptionSubtotalDisplay",
                      "subscriptionTax": 1.1,
                      "subscriptionTaxDisplay": "subscriptionTaxDisplay",
                      "subscriptionTotal": 1.1,
                      "subscriptionTotalDisplay": "subscriptionTotalDisplay",
                      "subscriptionProratedCharge": 1.1,
                      "subscriptionProratedChargeDisplay": "subscriptionProratedChargeDisplay",
                      "subscriptionProratedCredit": 1.1,
                      "subscriptionProratedCreditDisplay": "subscriptionProratedCreditDisplay"
                    },
                    "proposedPlan": {
                      "display": "Pro",
                      "product": "pro",
                      "billingFrequency": "1 month",
                      "price": 19,
                      "priceDisplay": "$19.00",
                      "discount": 5.28,
                      "discountDisplay": "$5.28",
                      "discounts": [
                        {
                          "applyDiscountImmediately": true,
                          "discountPath": "pro",
                          "percentValue": 15,
                          "discountValue": 20
                        },
                        {
                          "applyDiscountImmediately": true,
                          "discountPath": "CYBER-SALE-SELECTED-PRODUCTS",
                          "percentValue": 15,
                          "discountValue": 20
                        }
                      ],
                      "quantity": 1,
                      "subtotal": 13.72,
                      "subtotalDisplay": "$13.72",
                      "tax": 0,
                      "taxDisplay": "$0.00",
                      "total": 13.72,
                      "totalDisplay": "$13.72",
                      "taxPercent": 0,
                      "taxPercentDisplay": "0%",
                      "periodStartDate": 1719100800000,
                      "periodStartDateDisplay": "6/23/24",
                      "periodStartDateDisplayISO8601": "2025-01-01",
                      "periodEndDate": 1720569600000,
                      "periodEndDateDisplay": "7/10/24",
                      "periodEndDateDisplayISO8601": "2025-02-14",
                      "prorationUtilizedDays": 12,
                      "prorationRemainingDays": 18,
                      "prorationTotalDays": 30,
                      "proratedItemCharge": 8.23,
                      "proratedItemChargeDisplay": "$8.23",
                      "proratedItemCredit": 8.23,
                      "proratedItemCreditDisplay": "$8.23",
                      "proratedItemSubtotal": 0,
                      "proratedItemSubtotalDisplay": "$0.00",
                      "proratedItemTax": 0,
                      "proratedItemTaxDisplay": "$0.00",
                      "proratedItemTotal": 0,
                      "proratedItemTotalDisplay": "$0.00",
                      "addons": [
                        {
                          "display": "Analytics Dashboard",
                          "product": "analytics-dashboard",
                          "price": 4,
                          "priceDisplay": "$4.00",
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discounts": [
                            {
                              "discountValue": 20
                            }
                          ],
                          "quantity": 1,
                          "subtotal": 4,
                          "subtotalDisplay": "$4.00",
                          "tax": 0,
                          "taxDisplay": "$0.00",
                          "total": 4,
                          "totalDisplay": "$4.00",
                          "taxPercent": 0,
                          "taxPercentDisplay": "0%",
                          "proratedItemCharge": 0,
                          "proratedItemChargeDisplay": "$0.00",
                          "proratedItemCredit": 0,
                          "proratedItemCreditDisplay": "$0.00",
                          "proratedItemSubtotal": 0,
                          "proratedItemSubtotalDisplay": "$0.00",
                          "proratedItemTax": 0,
                          "proratedItemTaxDisplay": "$0.00",
                          "proratedItemTotal": 0,
                          "proratedItemTotalDisplay": "$0.00"
                        },
                        {
                          "display": "Marketing Automation",
                          "product": "marketing-automation",
                          "price": 7,
                          "priceDisplay": "$7.00",
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discounts": [
                            {
                              "discountValue": 20
                            }
                          ],
                          "quantity": 1,
                          "subtotal": 7,
                          "subtotalDisplay": "$7.00",
                          "tax": 0,
                          "taxDisplay": "$0.00",
                          "total": 7,
                          "totalDisplay": "$7.00",
                          "taxPercent": 0,
                          "taxPercentDisplay": "0%",
                          "proratedItemCharge": 0,
                          "proratedItemChargeDisplay": "$0.00",
                          "proratedItemCredit": 0,
                          "proratedItemCreditDisplay": "$0.00",
                          "proratedItemSubtotal": 0,
                          "proratedItemSubtotalDisplay": "$0.00",
                          "proratedItemTax": 0,
                          "proratedItemTaxDisplay": "$0.00",
                          "proratedItemTotal": 0,
                          "proratedItemTotalDisplay": "$0.00"
                        },
                        {
                          "display": "Social Media Monitoring",
                          "product": "social-media-monitoring",
                          "price": 7,
                          "priceDisplay": "$7.00",
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discounts": [
                            {
                              "discountValue": 20
                            }
                          ],
                          "quantity": 1,
                          "subtotal": 7,
                          "subtotalDisplay": "$7.00",
                          "tax": 0,
                          "taxDisplay": "$0.00",
                          "total": 7,
                          "totalDisplay": "$7.00",
                          "taxPercent": 0,
                          "taxPercentDisplay": "0%",
                          "proratedItemCharge": 0,
                          "proratedItemChargeDisplay": "$0.00",
                          "proratedItemCredit": 0,
                          "proratedItemCreditDisplay": "$0.00",
                          "proratedItemSubtotal": 0,
                          "proratedItemSubtotalDisplay": "$0.00",
                          "proratedItemTax": 0,
                          "proratedItemTaxDisplay": "$0.00",
                          "proratedItemTotal": 0,
                          "proratedItemTotalDisplay": "$0.00"
                        },
                        {
                          "display": "Email Integration",
                          "product": "email-integration",
                          "price": 5,
                          "priceDisplay": "$5.00",
                          "discount": 0,
                          "discountDisplay": "$0.00",
                          "discounts": [
                            {
                              "discountValue": 20
                            }
                          ],
                          "quantity": 1,
                          "subtotal": 5,
                          "subtotalDisplay": "$5.00",
                          "tax": 0,
                          "taxDisplay": "$0.00",
                          "total": 5,
                          "totalDisplay": "$5.00",
                          "taxPercent": 0,
                          "taxPercentDisplay": "0%",
                          "proratedItemCharge": 0,
                          "proratedItemChargeDisplay": "$0.00",
                          "proratedItemCredit": 0,
                          "proratedItemCreditDisplay": "$0.00",
                          "proratedItemSubtotal": 0,
                          "proratedItemSubtotalDisplay": "$0.00",
                          "proratedItemTax": 0,
                          "proratedItemTaxDisplay": "$0.00",
                          "proratedItemTotal": 0,
                          "proratedItemTotalDisplay": "$0.00"
                        }
                      ],
                      "subscriptionSubtotal": 1.1,
                      "subscriptionSubtotalDisplay": "subscriptionSubtotalDisplay",
                      "subscriptionTax": 1.1,
                      "subscriptionTaxDisplay": "subscriptionTaxDisplay",
                      "subscriptionTotal": 1.1,
                      "subscriptionTotalDisplay": "subscriptionTotalDisplay",
                      "subscriptionProratedCharge": 1.1,
                      "subscriptionProratedChargeDisplay": "subscriptionProratedChargeDisplay",
                      "subscriptionProratedCredit": 1.1,
                      "subscriptionProratedCreditDisplay": "subscriptionProratedCreditDisplay"
                    },
                    "amountDue": {
                      "prorationSubtotal": 0,
                      "prorationSubtotalDisplay": "$0.00",
                      "prorationTax": 0,
                      "prorationTaxDisplay": "$0.00",
                      "totalAmountDue": 0,
                      "totalAmountDueDisplay": "$0.00",
                      "nextChargeDate": 1720656000000,
                      "nextChargeDateDisplay": "01/08/25",
                      "nextChargeDateDisplayISO8601": "2025-01-08",
                      "nextChargeAmount": 36.72,
                      "nextChargeAmountDisplay": "$36.72"
                    }
                  }
                }
                """#.utf8
            )
        )
        let client = DFSClient(
            baseURL: "https://api.fern.com",
            username: "<username>",
            password: "<password>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ProformaInvoiceResponse(
            proformaInvoiceHeader: Optional(ProformaInvoiceResponseProformaInvoiceHeader(
                currency: Optional("USD"),
                timezone: Optional("UTC"),
                language: Optional("en"),
                message: Optional("This invoice and the renewal amount on the next charge date are valid as long as there are no changes to the subscription plan or billing details from today's date until the next charge date."),
                proFormaInvoiceCreationDate: Optional(1719111203381),
                proFormaInvoiceCreationDateDisplay: Optional("02/14/25"),
                proFormaInvoiceCreationDateDisplayIso8601: Optional("2025-01-01"),
                proFormaInvoiceExpirationDate: Optional(1720569600000),
                proFormaInvoiceExpirationDateDisplay: Optional("02/14/2025"),
                proFormaInvoiceExpirationDateDisplayIso8601: Optional("2025-02-14")
            )),
            supportContact: Optional(ProformaInvoiceResponseSupportContact(
                name: Optional("My Tiered Pricing Model"),
                email: Optional("john@fastspring.com"),
                url: Optional("http://subscriptionmarketplace")
            )),
            merchantContact: Optional(ProformaInvoiceResponseMerchantContact(
                merchantName: Optional("FastSpring"),
                merchantAddress: Optional("11 W Victoria St Suite 207A Santa Barbara, CA 93101 US")
            )),
            contact: Optional(ProformaInvoiceResponseContact(
                email: Optional("john@fastspring.com"),
                firstName: Optional("John"),
                phone: Optional("5555555555"),
                company: Optional("FastSpring"),
                address: Optional(ProformaInvoiceResponseContactAddress(
                    accountId: Optional("Ip4hy3CCThi9Mnukvi3CAA"),
                    addressLine1: Optional("addressLine1"),
                    city: Optional("Santa Barbara"),
                    region: Optional("US-CA"),
                    postalCode: Optional("93101"),
                    country: Optional("US")
                ))
            )),
            items: Optional(ProformaInvoiceResponseItems(
                subscription: Optional("O99xUogETs-M7Ks28M4wuw"),
                currency: Optional("USD"),
                timezone: Optional("UTC"),
                periodStartDate: Optional(1718064000000),
                periodStartDateDisplay: Optional("1/01/25"),
                periodStartDateDisplayIso8601: Optional("2025-01-01"),
                periodEndDate: Optional(1720569600000),
                periodEndDateDisplay: Optional("7/10/24"),
                periodEndDateDisplayIso8601: Optional("2025-02-14"),
                remainingPeriods: Optional(-1),
                nextChargeDate: Optional(1720656000000),
                nextChargeDateDisplay: Optional("01/08/25"),
                nextChargeDateDisplayIso8601: Optional("2025-01-08"),
                isProratable: Optional(true),
                prorationStatus: Optional("Available"),
                currentPlan: Optional(ProformaInvoiceResponseItemsCurrentPlan(
                    display: Optional("Pro"),
                    product: Optional("pro"),
                    billingFrequency: Optional("1 month"),
                    price: Optional(19),
                    priceDisplay: Optional("$19.00"),
                    discount: Optional(5.28),
                    discountDisplay: Optional("$5.28"),
                    discounts: Optional([
                        DiscountAddOn(
                            applyDiscountImmediately: Optional(true),
                            discountPath: Optional("pro"),
                            percentValue: Optional(15),
                            discountValue: Optional(20)
                        ),
                        DiscountAddOn(
                            applyDiscountImmediately: Optional(true),
                            discountPath: Optional("CYBER-SALE-SELECTED-PRODUCTS"),
                            percentValue: Optional(15),
                            discountValue: Optional(20)
                        )
                    ]),
                    quantity: Optional(1),
                    subtotal: Optional(13.72),
                    subtotalDisplay: Optional("$13.72"),
                    tax: Optional(0),
                    taxDisplay: Optional("$0.00"),
                    total: Optional(13.72),
                    totalDisplay: Optional("$13.72"),
                    taxPercent: Optional(0),
                    taxPercentDisplay: Optional("0%"),
                    periodStartDate: Optional(1718064000000),
                    periodStartDateDisplay: Optional("1/01/25"),
                    periodStartDateDisplayIso8601: Optional("2025-01-01"),
                    periodEndDate: Optional(1719100800000),
                    periodEndDateDisplay: Optional("6/23/24"),
                    periodEndDateDisplayIso8601: Optional("2025-01-01"),
                    prorationUtilizedDays: Optional(Nullable<Int>.value(12)),
                    prorationRemainingDays: Optional(Nullable<Int>.value(18)),
                    prorationTotalDays: Optional(Nullable<Int>.value(30)),
                    proratedItemCharge: Optional(Nullable<Double>.value(8.23)),
                    proratedItemChargeDisplay: Optional(Nullable<String>.value("$8.23")),
                    proratedItemCredit: Optional(Nullable<Double>.value(8.23)),
                    proratedItemCreditDisplay: Optional(Nullable<String>.value("$8.23")),
                    proratedItemSubtotal: Optional(Nullable<Double>.value(0)),
                    proratedItemSubtotalDisplay: Optional(Nullable<String>.value("$0.00")),
                    proratedItemTax: Optional(Nullable<Double>.value(0)),
                    proratedItemTaxDisplay: Optional(Nullable<String>.value("$0.00")),
                    proratedItemTotal: Optional(Nullable<Double>.value(0)),
                    proratedItemTotalDisplay: Optional(Nullable<String>.value("$0.00")),
                    addons: Optional([
                        ProformaInvoiceResponseItemsCurrentPlanAddonsItem(
                            display: Optional("Analytics Dashboard"),
                            product: Optional("analytics-dashboard"),
                            price: Optional(4),
                            priceDisplay: Optional("$4.00"),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discounts: Optional([
                                DiscountAddOn(
                                    discountValue: Optional(20)
                                )
                            ]),
                            quantity: Optional(1),
                            subtotal: Optional(4),
                            subtotalDisplay: Optional("$4.00"),
                            tax: Optional(0),
                            taxDisplay: Optional("$0.00"),
                            total: Optional(4),
                            totalDisplay: Optional("$4.00"),
                            taxPercent: Optional(0),
                            taxPercentDisplay: Optional("0%"),
                            proratedItemCharge: Optional(0),
                            proratedItemChargeDisplay: Optional("$0.00"),
                            proratedItemCredit: Optional(0),
                            proratedItemCreditDisplay: Optional("$0.00"),
                            proratedItemSubtotal: Optional(0),
                            proratedItemSubtotalDisplay: Optional("$0.00"),
                            proratedItemTax: Optional(0),
                            proratedItemTaxDisplay: Optional("$0.00"),
                            proratedItemTotal: Optional(0),
                            proratedItemTotalDisplay: Optional("$0.00")
                        ),
                        ProformaInvoiceResponseItemsCurrentPlanAddonsItem(
                            display: Optional("Marketing Automation"),
                            product: Optional("marketing-automation"),
                            price: Optional(7),
                            priceDisplay: Optional("$7.00"),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discounts: Optional([
                                DiscountAddOn(
                                    discountValue: Optional(20)
                                )
                            ]),
                            quantity: Optional(1),
                            subtotal: Optional(7),
                            subtotalDisplay: Optional("$7.00"),
                            tax: Optional(0),
                            taxDisplay: Optional("$0.00"),
                            total: Optional(7),
                            totalDisplay: Optional("$7.00"),
                            taxPercent: Optional(0),
                            taxPercentDisplay: Optional("0%"),
                            proratedItemCharge: Optional(0),
                            proratedItemChargeDisplay: Optional("$0.00"),
                            proratedItemCredit: Optional(0),
                            proratedItemCreditDisplay: Optional("$0.00"),
                            proratedItemSubtotal: Optional(0),
                            proratedItemSubtotalDisplay: Optional("$0.00"),
                            proratedItemTax: Optional(0),
                            proratedItemTaxDisplay: Optional("$0.00"),
                            proratedItemTotal: Optional(0),
                            proratedItemTotalDisplay: Optional("$0.00")
                        ),
                        ProformaInvoiceResponseItemsCurrentPlanAddonsItem(
                            display: Optional("Social Media Monitoring"),
                            product: Optional("social-media-monitoring"),
                            price: Optional(7),
                            priceDisplay: Optional("$7.00"),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discounts: Optional([
                                DiscountAddOn(
                                    discountValue: Optional(20)
                                )
                            ]),
                            quantity: Optional(1),
                            subtotal: Optional(7),
                            subtotalDisplay: Optional("$7.00"),
                            tax: Optional(0),
                            taxDisplay: Optional("$0.00"),
                            total: Optional(7),
                            totalDisplay: Optional("$7.00"),
                            taxPercent: Optional(0),
                            taxPercentDisplay: Optional("0%"),
                            proratedItemCharge: Optional(0),
                            proratedItemChargeDisplay: Optional("$0.00"),
                            proratedItemCredit: Optional(0),
                            proratedItemCreditDisplay: Optional("$0.00"),
                            proratedItemSubtotal: Optional(0),
                            proratedItemSubtotalDisplay: Optional("$0.00"),
                            proratedItemTax: Optional(0),
                            proratedItemTaxDisplay: Optional("$0.00"),
                            proratedItemTotal: Optional(0),
                            proratedItemTotalDisplay: Optional("$0.00")
                        ),
                        ProformaInvoiceResponseItemsCurrentPlanAddonsItem(
                            display: Optional("Email Integration"),
                            product: Optional("email-integration"),
                            price: Optional(5),
                            priceDisplay: Optional("$5.00"),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discounts: Optional([
                                DiscountAddOn(
                                    discountValue: Optional(20)
                                )
                            ]),
                            quantity: Optional(1),
                            subtotal: Optional(5),
                            subtotalDisplay: Optional("$5.00"),
                            tax: Optional(0),
                            taxDisplay: Optional("$0.00"),
                            total: Optional(5),
                            totalDisplay: Optional("$5.00"),
                            taxPercent: Optional(0),
                            taxPercentDisplay: Optional("0%"),
                            proratedItemCharge: Optional(0),
                            proratedItemChargeDisplay: Optional("$0.00"),
                            proratedItemCredit: Optional(0),
                            proratedItemCreditDisplay: Optional("$0.00"),
                            proratedItemSubtotal: Optional(0),
                            proratedItemSubtotalDisplay: Optional("$0.00"),
                            proratedItemTax: Optional(0),
                            proratedItemTaxDisplay: Optional("$0.00"),
                            proratedItemTotal: Optional(0),
                            proratedItemTotalDisplay: Optional("$0.00")
                        )
                    ]),
                    subscriptionSubtotal: Optional(1.1),
                    subscriptionSubtotalDisplay: Optional("subscriptionSubtotalDisplay"),
                    subscriptionTax: Optional(1.1),
                    subscriptionTaxDisplay: Optional("subscriptionTaxDisplay"),
                    subscriptionTotal: Optional(1.1),
                    subscriptionTotalDisplay: Optional("subscriptionTotalDisplay"),
                    subscriptionProratedCharge: Optional(1.1),
                    subscriptionProratedChargeDisplay: Optional("subscriptionProratedChargeDisplay"),
                    subscriptionProratedCredit: Optional(Nullable<Double>.value(1.1)),
                    subscriptionProratedCreditDisplay: Optional(Nullable<String>.value("subscriptionProratedCreditDisplay"))
                )),
                proposedPlan: Optional(ProformaInvoiceResponseItemsProposedPlan(
                    display: Optional("Pro"),
                    product: Optional("pro"),
                    billingFrequency: Optional("1 month"),
                    price: Optional(19),
                    priceDisplay: Optional("$19.00"),
                    discount: Optional(5.28),
                    discountDisplay: Optional("$5.28"),
                    discounts: Optional([
                        DiscountAddOn(
                            applyDiscountImmediately: Optional(true),
                            discountPath: Optional("pro"),
                            percentValue: Optional(15),
                            discountValue: Optional(20)
                        ),
                        DiscountAddOn(
                            applyDiscountImmediately: Optional(true),
                            discountPath: Optional("CYBER-SALE-SELECTED-PRODUCTS"),
                            percentValue: Optional(15),
                            discountValue: Optional(20)
                        )
                    ]),
                    quantity: Optional(1),
                    subtotal: Optional(13.72),
                    subtotalDisplay: Optional("$13.72"),
                    tax: Optional(0),
                    taxDisplay: Optional("$0.00"),
                    total: Optional(13.72),
                    totalDisplay: Optional("$13.72"),
                    taxPercent: Optional(0),
                    taxPercentDisplay: Optional("0%"),
                    periodStartDate: Optional(1719100800000),
                    periodStartDateDisplay: Optional("6/23/24"),
                    periodStartDateDisplayIso8601: Optional("2025-01-01"),
                    periodEndDate: Optional(1720569600000),
                    periodEndDateDisplay: Optional("7/10/24"),
                    periodEndDateDisplayIso8601: Optional("2025-02-14"),
                    prorationUtilizedDays: Optional(Nullable<Int>.value(12)),
                    prorationRemainingDays: Optional(Nullable<Int>.value(18)),
                    prorationTotalDays: Optional(Nullable<Int>.value(30)),
                    proratedItemCharge: Optional(Nullable<Double>.value(8.23)),
                    proratedItemChargeDisplay: Optional(Nullable<String>.value("$8.23")),
                    proratedItemCredit: Optional(Nullable<Double>.value(8.23)),
                    proratedItemCreditDisplay: Optional(Nullable<String>.value("$8.23")),
                    proratedItemSubtotal: Optional(Nullable<Double>.value(0)),
                    proratedItemSubtotalDisplay: Optional(Nullable<String>.value("$0.00")),
                    proratedItemTax: Optional(Nullable<Double>.value(0)),
                    proratedItemTaxDisplay: Optional(Nullable<String>.value("$0.00")),
                    proratedItemTotal: Optional(Nullable<Double>.value(0)),
                    proratedItemTotalDisplay: Optional(Nullable<String>.value("$0.00")),
                    addons: Optional([
                        ProformaInvoiceResponseItemsProposedPlanAddonsItem(
                            display: Optional("Analytics Dashboard"),
                            product: Optional("analytics-dashboard"),
                            price: Optional(4),
                            priceDisplay: Optional("$4.00"),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discounts: Optional([
                                DiscountAddOn(
                                    discountValue: Optional(20)
                                )
                            ]),
                            quantity: Optional(1),
                            subtotal: Optional(4),
                            subtotalDisplay: Optional("$4.00"),
                            tax: Optional(0),
                            taxDisplay: Optional("$0.00"),
                            total: Optional(4),
                            totalDisplay: Optional("$4.00"),
                            taxPercent: Optional(0),
                            taxPercentDisplay: Optional("0%"),
                            proratedItemCharge: Optional(0),
                            proratedItemChargeDisplay: Optional("$0.00"),
                            proratedItemCredit: Optional(0),
                            proratedItemCreditDisplay: Optional("$0.00"),
                            proratedItemSubtotal: Optional(0),
                            proratedItemSubtotalDisplay: Optional("$0.00"),
                            proratedItemTax: Optional(0),
                            proratedItemTaxDisplay: Optional("$0.00"),
                            proratedItemTotal: Optional(0),
                            proratedItemTotalDisplay: Optional("$0.00")
                        ),
                        ProformaInvoiceResponseItemsProposedPlanAddonsItem(
                            display: Optional("Marketing Automation"),
                            product: Optional("marketing-automation"),
                            price: Optional(7),
                            priceDisplay: Optional("$7.00"),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discounts: Optional([
                                DiscountAddOn(
                                    discountValue: Optional(20)
                                )
                            ]),
                            quantity: Optional(1),
                            subtotal: Optional(7),
                            subtotalDisplay: Optional("$7.00"),
                            tax: Optional(0),
                            taxDisplay: Optional("$0.00"),
                            total: Optional(7),
                            totalDisplay: Optional("$7.00"),
                            taxPercent: Optional(0),
                            taxPercentDisplay: Optional("0%"),
                            proratedItemCharge: Optional(0),
                            proratedItemChargeDisplay: Optional("$0.00"),
                            proratedItemCredit: Optional(0),
                            proratedItemCreditDisplay: Optional("$0.00"),
                            proratedItemSubtotal: Optional(0),
                            proratedItemSubtotalDisplay: Optional("$0.00"),
                            proratedItemTax: Optional(0),
                            proratedItemTaxDisplay: Optional("$0.00"),
                            proratedItemTotal: Optional(0),
                            proratedItemTotalDisplay: Optional("$0.00")
                        ),
                        ProformaInvoiceResponseItemsProposedPlanAddonsItem(
                            display: Optional("Social Media Monitoring"),
                            product: Optional("social-media-monitoring"),
                            price: Optional(7),
                            priceDisplay: Optional("$7.00"),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discounts: Optional([
                                DiscountAddOn(
                                    discountValue: Optional(20)
                                )
                            ]),
                            quantity: Optional(1),
                            subtotal: Optional(7),
                            subtotalDisplay: Optional("$7.00"),
                            tax: Optional(0),
                            taxDisplay: Optional("$0.00"),
                            total: Optional(7),
                            totalDisplay: Optional("$7.00"),
                            taxPercent: Optional(0),
                            taxPercentDisplay: Optional("0%"),
                            proratedItemCharge: Optional(0),
                            proratedItemChargeDisplay: Optional("$0.00"),
                            proratedItemCredit: Optional(0),
                            proratedItemCreditDisplay: Optional("$0.00"),
                            proratedItemSubtotal: Optional(0),
                            proratedItemSubtotalDisplay: Optional("$0.00"),
                            proratedItemTax: Optional(0),
                            proratedItemTaxDisplay: Optional("$0.00"),
                            proratedItemTotal: Optional(0),
                            proratedItemTotalDisplay: Optional("$0.00")
                        ),
                        ProformaInvoiceResponseItemsProposedPlanAddonsItem(
                            display: Optional("Email Integration"),
                            product: Optional("email-integration"),
                            price: Optional(5),
                            priceDisplay: Optional("$5.00"),
                            discount: Optional(0),
                            discountDisplay: Optional("$0.00"),
                            discounts: Optional([
                                DiscountAddOn(
                                    discountValue: Optional(20)
                                )
                            ]),
                            quantity: Optional(1),
                            subtotal: Optional(5),
                            subtotalDisplay: Optional("$5.00"),
                            tax: Optional(0),
                            taxDisplay: Optional("$0.00"),
                            total: Optional(5),
                            totalDisplay: Optional("$5.00"),
                            taxPercent: Optional(0),
                            taxPercentDisplay: Optional("0%"),
                            proratedItemCharge: Optional(0),
                            proratedItemChargeDisplay: Optional("$0.00"),
                            proratedItemCredit: Optional(0),
                            proratedItemCreditDisplay: Optional("$0.00"),
                            proratedItemSubtotal: Optional(0),
                            proratedItemSubtotalDisplay: Optional("$0.00"),
                            proratedItemTax: Optional(0),
                            proratedItemTaxDisplay: Optional("$0.00"),
                            proratedItemTotal: Optional(0),
                            proratedItemTotalDisplay: Optional("$0.00")
                        )
                    ]),
                    subscriptionSubtotal: Optional(1.1),
                    subscriptionSubtotalDisplay: Optional("subscriptionSubtotalDisplay"),
                    subscriptionTax: Optional(1.1),
                    subscriptionTaxDisplay: Optional("subscriptionTaxDisplay"),
                    subscriptionTotal: Optional(1.1),
                    subscriptionTotalDisplay: Optional("subscriptionTotalDisplay"),
                    subscriptionProratedCharge: Optional(Nullable<Double>.value(1.1)),
                    subscriptionProratedChargeDisplay: Optional(Nullable<String>.value("subscriptionProratedChargeDisplay")),
                    subscriptionProratedCredit: Optional(1.1),
                    subscriptionProratedCreditDisplay: Optional("subscriptionProratedCreditDisplay")
                )),
                amountDue: Optional(ProformaInvoiceResponseItemsAmountDue(
                    prorationSubtotal: Optional(Nullable<Double>.value(0)),
                    prorationSubtotalDisplay: Optional(Nullable<String>.value("$0.00")),
                    prorationTax: Optional(Nullable<Double>.value(0)),
                    prorationTaxDisplay: Optional(Nullable<String>.value("$0.00")),
                    totalAmountDue: Optional(Nullable<Double>.value(0)),
                    totalAmountDueDisplay: Optional(Nullable<String>.value("$0.00")),
                    nextChargeDate: Optional(1720656000000),
                    nextChargeDateDisplay: Optional("01/08/25"),
                    nextChargeDateDisplayIso8601: Optional("2025-01-08"),
                    nextChargeAmount: Optional(36.72),
                    nextChargeAmountDisplay: Optional("$36.72")
                ))
            ))
        )
        let response = try await client.subscriptions.proformaInvoice.retrieve(
            subscriptionId: "1abc2DE_FGhIjKLm3NoPQR",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}