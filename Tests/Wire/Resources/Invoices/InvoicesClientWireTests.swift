import Foundation
import Testing
import DFS

@Suite("InvoicesClient Wire Tests") struct InvoicesClientWireTests {
    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ",
                  "acquisitionTransactionId": "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ",
                  "companyName": "recipient@example.com",
                  "createdOn": "2026-04-02T16:08:24Z",
                  "currency": "USD",
                  "dueDate": "2026-12-31T00:00:00Z",
                  "items": [
                    {
                      "id": "AB0CDE1FGHIJKL2M3N4OPQRS5T6U",
                      "acquisitionTransactionItemId": "aB0Cd1E2FGh3Ij-K4LMNop",
                      "display": "Sample Product Display Name",
                      "invoiceId": "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ",
                      "parentId": "parentId",
                      "childItems": [
                        "childItems"
                      ],
                      "productFormat": "DIGITAL",
                      "productPath": "sample-product",
                      "productType": "BASE",
                      "listPrice": 25,
                      "freeTrialPeriod": "freeTrialPeriod",
                      "period": "period",
                      "periodCount": 1,
                      "periodEndDate": "2024-01-15T09:30:00Z",
                      "periodPrice": 1.1,
                      "shippingPrice": 1.1,
                      "totalPreShippingPrice": 100,
                      "itemTaxes": [
                        {
                          "id": "ABCDEF0G1HI2JK3LMN4OPQRSTU5V",
                          "itemId": "AB0CDE1FGHIJKL2M3N4OPQRS5T6U",
                          "value": 6,
                          "taxRate": 6,
                          "taxType": "US_SALES_TAX"
                        }
                      ],
                      "subscription": false,
                      "autoRenew": true,
                      "taxExempt": false,
                      "quantity": 4,
                      "siblingPosition": 1,
                      "extendedItemDescription": "Extended product description with additional details."
                    }
                  ],
                  "status": "OPEN",
                  "language": "en",
                  "invoiceSecret": "TAX01ABCDEFGHIJ2KLMNOP3QRSTUV4WXYZABC5DEFGHIJKLMNOPQ",
                  "invoiceType": "INVOICE",
                  "orderReference": "ABC012345-6789-01234",
                  "paymentReceiver": {
                    "id": "AB0CD1EFGHIJKLMNOPQRSTUVW23X",
                    "email": "invoicing@example.com",
                    "firstName": "Invoice",
                    "lastName": "Bot",
                    "fullName": "Invoice Bot",
                    "companyName": "Example Company",
                    "phoneNumber": "+1 555 000-0001",
                    "website": "https://example.com",
                    "contactType": "PAYMENT_FACILITATOR",
                    "contactServiceId": "contactServiceId",
                    "contactOrganizationId": "contactOrganizationId"
                  },
                  "paymentReceiverAddress": {
                    "id": "ABCDE01FGHIJK2LMNOP3QRST4UVW",
                    "addressLine1": "789 Payment Lane",
                    "addressLine2": "Suite 100",
                    "city": "Springfield",
                    "region": "IL",
                    "postalCode": "54321",
                    "country": "US",
                    "addressServiceId": "addressServiceId"
                  },
                  "purchaser": {
                    "id": "ABCDEF0GHIJKLMNO1PQRST2U3VWX",
                    "email": "billing@example.com",
                    "firstName": "Jane",
                    "lastName": "Doe",
                    "fullName": "Jane Doe",
                    "companyName": "Sample Corp",
                    "phoneNumber": "+1 555 000-0002",
                    "website": "https://samplecorp.example",
                    "contactType": "SHIP-TO",
                    "contactServiceId": "contactServiceId",
                    "contactOrganizationId": "contactOrganizationId"
                  },
                  "purchaserAddress": {
                    "id": "ABCDEFGHI01JKLMNOPQRSTUVW2XY",
                    "addressLine1": "456 Elm Street",
                    "addressLine2": "Building B",
                    "city": "Gotham",
                    "region": "CA",
                    "postalCode": "90210",
                    "country": "US",
                    "addressServiceId": "addressServiceId"
                  },
                  "purchaserOrganization": {
                    "organizationId": "ORG0ABCDEF1GHIJ2KLMN3OPQRST45",
                    "organizationName": "Sample Corp",
                    "organizationType": "Corporation",
                    "organizationReference": "REF-001"
                  },
                  "receiver": {
                    "id": "ABC0DEFGHI1JKL2MN3OPQRS4TUVW",
                    "email": "recipient@example.com",
                    "firstName": "John",
                    "lastName": "Smith",
                    "fullName": "John Smith",
                    "companyName": "Example Company",
                    "phoneNumber": "+1 555 000-0001",
                    "website": "https://example.com",
                    "contactType": "SHIP-TO",
                    "contactServiceId": "contactServiceId",
                    "contactOrganizationId": "contactOrganizationId"
                  },
                  "receiverAddress": {
                    "id": "ABC0DEFGHIJKL1MNOP23Q4RSTUVW",
                    "addressLine1": "123 Main Street",
                    "addressLine2": "Suite 100",
                    "city": "Metropolis",
                    "region": "CA",
                    "postalCode": "12345",
                    "country": "US",
                    "addressServiceId": "addressServiceId"
                  },
                  "receiverOrganization": {
                    "organizationId": "ORGABCDEFGHIJKLMNOPQRST0U1VWX",
                    "organizationName": "Example Company",
                    "organizationType": "S Corporation",
                    "organizationReference": "REF-001"
                  },
                  "shippingTotal": 0,
                  "subTotal": 100,
                  "siteId": "ABC0DE1GHIJ2",
                  "taxRate": 6,
                  "taxType": "US_SALES_TAX",
                  "totalOrderValue": 106,
                  "totalDiscountValue": 0,
                  "totalTaxValue": 6,
                  "version": "2",
                  "notes": "Sample invoice note for reference.",
                  "paymentInvoiceWebLink": "https://example.com/account/order/ABC012345-6789-01234/invoice/ABCD0EF1GHIJKLMNOPQRSTUVWXYZ",
                  "paymentInvoicePdfLink": "https://example.com/account/order/ABC012345-6789-01234/invoice/ABCD0EF1GHIJKLMNOPQRSTUVWXYZ/pdf",
                  "paymentInvoiceWebPayLink": "https://example.com/session/ABC012345-6789-01234/pay",
                  "paymentCurrencyCode": "USD",
                  "paymentOrderReference": "ABC012345-6789-01234",
                  "paymentDueDate": "2026-12-01T00:00:00Z",
                  "paymentTotals": {
                    "payableTotalDisplay": "$106.00",
                    "subTotalDisplay": "$100.00",
                    "discountTotalDisplay": "$0.00",
                    "taxTotalDisplay": "$6.00",
                    "shippingTotalDisplay": "$0.00",
                    "taxExemptionReason": "US_SALES_TAX",
                    "payableTotal": 106,
                    "subTotal": 100,
                    "discountTotal": 0,
                    "taxTotal": 6,
                    "feesTotal": 0,
                    "shippingTotal": 0,
                    "incomeTotal": 0,
                    "payoutFeesTotal": 0,
                    "payoutTaxTotal": 0,
                    "payoutTotal": 0
                  },
                  "tagsJson": "{\"costCenter\": \"CC-1042\", \"purchaseOrder\": \"PO-2026-Q2-0042\"}"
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
        let expectedResponse = InvoicePostResponse(
            id: Optional("ABCD0EF1GHIJKLMNOPQRSTUVWXYZ"),
            acquisitionTransactionId: Optional("ABCD0EF1GHIJKLMNOPQRSTUVWXYZ"),
            companyName: Optional("recipient@example.com"),
            createdOn: Optional("2026-04-02T16:08:24Z"),
            currency: Optional("USD"),
            dueDate: Optional(try! Date("2026-12-31T00:00:00Z", strategy: .iso8601)),
            items: Optional([
                InvoiceItem(
                    id: Optional("AB0CDE1FGHIJKL2M3N4OPQRS5T6U"),
                    acquisitionTransactionItemId: Optional("aB0Cd1E2FGh3Ij-K4LMNop"),
                    display: Optional("Sample Product Display Name"),
                    invoiceId: Optional("ABCD0EF1GHIJKLMNOPQRSTUVWXYZ"),
                    parentId: Optional("parentId"),
                    childItems: Optional([
                        "childItems"
                    ]),
                    productFormat: Optional("DIGITAL"),
                    productPath: Optional("sample-product"),
                    productType: Optional("BASE"),
                    listPrice: Optional(25),
                    freeTrialPeriod: Optional("freeTrialPeriod"),
                    period: Optional("period"),
                    periodCount: Optional(1),
                    periodEndDate: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    periodPrice: Optional(1.1),
                    shippingPrice: Optional(1.1),
                    totalPreShippingPrice: Optional(100),
                    itemTaxes: Optional([
                        InvoiceItemItemTaxesItem(
                            id: Optional("ABCDEF0G1HI2JK3LMN4OPQRSTU5V"),
                            itemId: Optional("AB0CDE1FGHIJKL2M3N4OPQRS5T6U"),
                            value: Optional(6),
                            taxRate: Optional(6),
                            taxType: Optional("US_SALES_TAX")
                        )
                    ]),
                    subscription: Optional(false),
                    autoRenew: Optional(true),
                    taxExempt: Optional(false),
                    quantity: Optional(4),
                    siblingPosition: Optional(1),
                    extendedItemDescription: Optional("Extended product description with additional details.")
                )
            ]),
            status: Optional(InvoiceStatus.open),
            language: Optional("en"),
            invoiceSecret: Optional("TAX01ABCDEFGHIJ2KLMNOP3QRSTUV4WXYZABC5DEFGHIJKLMNOPQ"),
            invoiceType: Optional(InvoiceType.invoice),
            orderReference: Optional("ABC012345-6789-01234"),
            paymentReceiver: Optional(Contact(
                id: Optional("AB0CD1EFGHIJKLMNOPQRSTUVW23X"),
                email: Optional("invoicing@example.com"),
                firstName: Optional("Invoice"),
                lastName: Optional("Bot"),
                fullName: Optional("Invoice Bot"),
                companyName: Optional("Example Company"),
                phoneNumber: Optional("+1 555 000-0001"),
                website: Optional("https://example.com"),
                contactType: Optional("PAYMENT_FACILITATOR"),
                contactServiceId: Optional("contactServiceId"),
                contactOrganizationId: Optional("contactOrganizationId")
            )),
            paymentReceiverAddress: Optional(Address(
                id: Optional("ABCDE01FGHIJK2LMNOP3QRST4UVW"),
                addressLine1: Optional("789 Payment Lane"),
                addressLine2: Optional("Suite 100"),
                city: Optional("Springfield"),
                region: Optional("IL"),
                postalCode: Optional("54321"),
                country: Optional("US"),
                addressServiceId: Optional("addressServiceId")
            )),
            purchaser: Optional(Contact(
                id: Optional("ABCDEF0GHIJKLMNO1PQRST2U3VWX"),
                email: Optional("billing@example.com"),
                firstName: Optional("Jane"),
                lastName: Optional("Doe"),
                fullName: Optional("Jane Doe"),
                companyName: Optional("Sample Corp"),
                phoneNumber: Optional("+1 555 000-0002"),
                website: Optional("https://samplecorp.example"),
                contactType: Optional("SHIP-TO"),
                contactServiceId: Optional("contactServiceId"),
                contactOrganizationId: Optional("contactOrganizationId")
            )),
            purchaserAddress: Optional(Address(
                id: Optional("ABCDEFGHI01JKLMNOPQRSTUVW2XY"),
                addressLine1: Optional("456 Elm Street"),
                addressLine2: Optional("Building B"),
                city: Optional("Gotham"),
                region: Optional("CA"),
                postalCode: Optional("90210"),
                country: Optional("US"),
                addressServiceId: Optional("addressServiceId")
            )),
            purchaserOrganization: Optional(Organization(
                organizationId: Optional("ORG0ABCDEF1GHIJ2KLMN3OPQRST45"),
                organizationName: Optional("Sample Corp"),
                organizationType: Optional("Corporation"),
                organizationReference: Optional("REF-001")
            )),
            receiver: Optional(Contact(
                id: Optional("ABC0DEFGHI1JKL2MN3OPQRS4TUVW"),
                email: Optional("recipient@example.com"),
                firstName: Optional("John"),
                lastName: Optional("Smith"),
                fullName: Optional("John Smith"),
                companyName: Optional("Example Company"),
                phoneNumber: Optional("+1 555 000-0001"),
                website: Optional("https://example.com"),
                contactType: Optional("SHIP-TO"),
                contactServiceId: Optional("contactServiceId"),
                contactOrganizationId: Optional("contactOrganizationId")
            )),
            receiverAddress: Optional(Address(
                id: Optional("ABC0DEFGHIJKL1MNOP23Q4RSTUVW"),
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional("Suite 100"),
                city: Optional("Metropolis"),
                region: Optional("CA"),
                postalCode: Optional("12345"),
                country: Optional("US"),
                addressServiceId: Optional("addressServiceId")
            )),
            receiverOrganization: Optional(Organization(
                organizationId: Optional("ORGABCDEFGHIJKLMNOPQRST0U1VWX"),
                organizationName: Optional("Example Company"),
                organizationType: Optional("S Corporation"),
                organizationReference: Optional("REF-001")
            )),
            shippingTotal: Optional(0),
            subTotal: Optional(100),
            siteId: Optional("ABC0DE1GHIJ2"),
            taxRate: Optional(6),
            taxType: Optional("US_SALES_TAX"),
            totalOrderValue: Optional(106),
            totalDiscountValue: Optional(0),
            totalTaxValue: Optional(6),
            version: Optional("2"),
            notes: Optional("Sample invoice note for reference."),
            paymentInvoiceWebLink: Optional("https://example.com/account/order/ABC012345-6789-01234/invoice/ABCD0EF1GHIJKLMNOPQRSTUVWXYZ"),
            paymentInvoicePdfLink: Optional("https://example.com/account/order/ABC012345-6789-01234/invoice/ABCD0EF1GHIJKLMNOPQRSTUVWXYZ/pdf"),
            paymentInvoiceWebPayLink: Optional("https://example.com/session/ABC012345-6789-01234/pay"),
            paymentCurrencyCode: Optional("USD"),
            paymentOrderReference: Optional("ABC012345-6789-01234"),
            paymentDueDate: Optional("2026-12-01T00:00:00Z"),
            paymentTotals: Optional(InvoiceTotals(
                payableTotalDisplay: Optional("$106.00"),
                subTotalDisplay: Optional("$100.00"),
                discountTotalDisplay: Optional("$0.00"),
                taxTotalDisplay: Optional("$6.00"),
                shippingTotalDisplay: Optional("$0.00"),
                taxExemptionReason: Optional("US_SALES_TAX"),
                payableTotal: Optional(106),
                subTotal: Optional(100),
                discountTotal: Optional(0),
                taxTotal: Optional(6),
                feesTotal: Optional(0),
                shippingTotal: Optional(0),
                incomeTotal: Optional(0),
                payoutFeesTotal: Optional(0),
                payoutTaxTotal: Optional(0),
                payoutTotal: Optional(0)
            )),
            tagsJson: Optional("{\"costCenter\": \"CC-1042\", \"purchaseOrder\": \"PO-2026-Q2-0042\"}")
        )
        let response = try await client.invoices.create(
            request: .init(
                currencyCode: "USD",
                languageCode: "en",
                autoConvertPaymentCurrency: true,
                contacts: [
                    InvoiceRequestContactsItem(
                        contactType: .deliverTo,
                        contact: InvoiceRequestContact(
                            email: "recipient@example.com",
                            firstName: "John",
                            lastName: "Smith",
                            phoneNumber: "+1 555 000-0001",
                            companyName: "Example Company",
                            website: "https://example.com"
                        ),
                        address: InvoiceRequestContactsItemAddress(
                            addressLine1: "123 Main Street",
                            addressLine2: "Suite 100",
                            city: "Metropolis",
                            postalCode: "12345",
                            country: "US"
                        ),
                        organization: InvoiceRequestContactsItemOrganization(
                            organizationName: "Example Company",
                            organizationType: "S Corporation"
                        )
                    ),
                    InvoiceRequestContactsItem(
                        contactType: .billTo,
                        contact: InvoiceRequestContact(
                            email: "billing@example.com",
                            firstName: "Jane",
                            lastName: "Doe",
                            phoneNumber: "+1 555 000-0002",
                            companyName: "Sample Corp",
                            website: "https://samplecorp.example",
                            fullName: "Jane Doe"
                        ),
                        address: InvoiceRequestContactsItemAddress(
                            addressLine1: "456 Elm Street",
                            addressLine2: "Building B",
                            city: "Gotham",
                            region: "CA",
                            postalCode: "90210",
                            country: "US"
                        ),
                        organization: InvoiceRequestContactsItemOrganization(
                            organizationName: "Sample Corp",
                            organizationType: "Corporation",
                            organizationReference: "REF-001"
                        )
                    )
                ],
                dueDate: try! Date("2026-12-01T00:00:00Z", strategy: .iso8601),
                invoiceNote: "Sample invoice note for reference.",
                invoiceItems: [
                    InvoiceRequestInvoiceItemsItem(
                        productPath: "sample-product",
                        quantity: 4,
                        sku: "SKU-123",
                        useCatalogPricing: true,
                        display: "Sample Product Display Name",
                        summary: "Short product summary here.",
                        extendedItemDescription: "Extended product description with additional details."
                    )
                ],
                paymentMethod: "CARD",
                mode: .test,
                tagsJson: "{\"costCenter\": \"CC-1042\", \"purchaseOrder\": \"PO-2026-Q2-0042\"}"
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
                  "id": "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ",
                  "acquisitionTransactionId": "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ",
                  "acquisitionReturnTransactionId": "acquisitionReturnTransactionId",
                  "bankPaymentInstruction": "bankPaymentInstruction",
                  "companyName": "recipient@example.com",
                  "createdOn": "2026-11-17T15:37:882",
                  "currency": "USD",
                  "customerReference": "customerReference",
                  "dueDate": "2026-12-17T00:00:000",
                  "eguiNumber": "eguiNumber",
                  "items": [
                    {
                      "id": "AB0CDE1FGHIJKL2M3N4OPQRS5T6U",
                      "acquisitionTransactionItemId": "aB0Cd1E2FGh3Ij-K4LMNop",
                      "display": "Sample Product Display Name",
                      "invoiceId": "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ",
                      "parentId": "parentId",
                      "childItems": [
                        "childItems"
                      ],
                      "productFormat": "DIGITAL",
                      "productPath": "sample-product",
                      "productType": "BASE",
                      "listPrice": 25,
                      "freeTrialPeriod": "freeTrialPeriod",
                      "period": "period",
                      "periodCount": 1,
                      "periodEndDate": "2024-01-15T09:30:00Z",
                      "periodPrice": 1.1,
                      "shippingPrice": 1.1,
                      "totalPreShippingPrice": 100,
                      "itemTaxes": [
                        {
                          "id": "ABCDEF0G1HI2JK3LMN4OPQRSTU5V",
                          "itemId": "AB0CDE1FGHIJKL2M3N4OPQRS5T6U",
                          "value": 6,
                          "taxRate": 6,
                          "taxType": "US_SALES_TAX"
                        }
                      ],
                      "subscription": false,
                      "autoRenew": true,
                      "taxExempt": false,
                      "quantity": 4,
                      "siblingPosition": 1,
                      "extendedItemDescription": "Extended product description with additional details."
                    }
                  ],
                  "status": "CANCELED",
                  "language": "en",
                  "invoiceOrderType": "invoiceOrderType",
                  "invoiceSecret": "TAX01ABCDEFGHIJ2KLMNOP3QRSTUV4WXYZABC5DEFGHIJKLMNOPQ",
                  "invoiceType": "CREDIT_MEMO",
                  "netTermsDays": 10,
                  "orderApprovalType": "orderApprovalType",
                  "orderIsResumable": true,
                  "orderReference": "ABC012345-6789-01234",
                  "paymentDate": "2026-12-31T23:10:30Z",
                  "paymentReceiverAddress": {
                    "id": "ABC0DEFGHIJKL1MNOP23Q4RSTUVW",
                    "addressLine1": "123 Main Street",
                    "addressLine2": "Suite 100",
                    "city": "Metropolis",
                    "region": "CA",
                    "postalCode": "12345",
                    "country": "US",
                    "regionCustom": "regionCustom",
                    "addressServiceId": "addressServiceId"
                  },
                  "paymentReceiver": {
                    "id": "ABC0DEFGHI1JKL2MN3OPQRS4TUVW",
                    "email": "recipient@example.com",
                    "firstName": "John",
                    "lastName": "Smith",
                    "fullName": "John Smith",
                    "companyName": "Example Company",
                    "phoneNumber": "+1 555 000-0001",
                    "website": "https://example.com",
                    "contactType": "SHIP-TO",
                    "contactServiceId": "contactServiceId",
                    "contactOrganizationId": "contactOrganizationId"
                  },
                  "purchaser": {
                    "id": "ABC0DEFGHI1JKL2MN3OPQRS4TUVW",
                    "email": "recipient@example.com",
                    "firstName": "John",
                    "lastName": "Smith",
                    "fullName": "John Smith",
                    "companyName": "Example Company",
                    "phoneNumber": "+1 555 000-0001",
                    "website": "https://example.com",
                    "contactType": "SHIP-TO",
                    "contactServiceId": "contactServiceId",
                    "contactOrganizationId": "contactOrganizationId"
                  },
                  "purchaserAddress": {
                    "id": "ABC0DEFGHIJKL1MNOP23Q4RSTUVW",
                    "addressLine1": "123 Main Street",
                    "addressLine2": "Suite 100",
                    "city": "Metropolis",
                    "region": "CA",
                    "postalCode": "12345",
                    "country": "US",
                    "regionCustom": "regionCustom",
                    "addressServiceId": "addressServiceId"
                  },
                  "purchaserOrganization": {
                    "organizationId": "ORGABCDEFGHIJKLMNOPQRST0U1VWX",
                    "organizationName": "Example Company",
                    "organizationType": "S Corporation",
                    "organizationReference": "REF-001"
                  },
                  "receiver": {
                    "id": "ABC0DEFGHI1JKL2MN3OPQRS4TUVW",
                    "email": "recipient@example.com",
                    "firstName": "John",
                    "lastName": "Smith",
                    "fullName": "John Smith",
                    "companyName": "Example Company",
                    "phoneNumber": "+1 555 000-0001",
                    "website": "https://example.com",
                    "contactType": "SHIP-TO",
                    "contactServiceId": "contactServiceId",
                    "contactOrganizationId": "contactOrganizationId"
                  },
                  "receiverAddress": {
                    "id": "ABC0DEFGHIJKL1MNOP23Q4RSTUVW",
                    "addressLine1": "123 Main Street",
                    "addressLine2": "Suite 100",
                    "city": "Metropolis",
                    "region": "CA",
                    "postalCode": "12345",
                    "country": "US",
                    "regionCustom": "regionCustom",
                    "addressServiceId": "addressServiceId"
                  },
                  "receiverOrganization": {
                    "organizationId": "ORGABCDEFGHIJKLMNOPQRST0U1VWX",
                    "organizationName": "Example Company",
                    "organizationType": "S Corporation",
                    "organizationReference": "REF-001"
                  },
                  "refunds": [
                    "refunds"
                  ],
                  "reminderDate": "2024-01-15T09:30:00Z",
                  "shippingTotal": 0,
                  "subTotal": 59.8,
                  "siteId": "ABC0DE1GHIJ2",
                  "siteMainUrl": "siteMainUrl",
                  "siteSupportEmail": "siteSupportEmail",
                  "taxExemptionId": "taxExemptionId",
                  "taxRate": 6,
                  "taxType": "US_SALES_TAX",
                  "totalOrderValue": 63.39,
                  "totalDiscountValue": 0,
                  "totalListPriceValue": 1.1,
                  "totalTaxValue": 3.59,
                  "updatedOn": "2024-01-15T09:30:00Z",
                  "version": "2",
                  "notes": "Add notes here.",
                  "tagsJson": "{\"costCenter\": \"CC-1042\", \"purchaseOrder\": \"PO-2026-Q2-0042\"}"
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
        let expectedResponse = InvoiceGetResponse(
            id: Optional("ABCD0EF1GHIJKLMNOPQRSTUVWXYZ"),
            acquisitionTransactionId: Optional("ABCD0EF1GHIJKLMNOPQRSTUVWXYZ"),
            acquisitionReturnTransactionId: Optional(Nullable<String>.value("acquisitionReturnTransactionId")),
            bankPaymentInstruction: Optional(Nullable<String>.value("bankPaymentInstruction")),
            companyName: Optional("recipient@example.com"),
            createdOn: Optional("2026-11-17T15:37:882"),
            currency: Optional("USD"),
            customerReference: Optional(Nullable<String>.value("customerReference")),
            dueDate: Optional("2026-12-17T00:00:000"),
            eguiNumber: Optional(Nullable<String>.value("eguiNumber")),
            items: Optional([
                InvoiceItem(
                    id: Optional("AB0CDE1FGHIJKL2M3N4OPQRS5T6U"),
                    acquisitionTransactionItemId: Optional("aB0Cd1E2FGh3Ij-K4LMNop"),
                    display: Optional("Sample Product Display Name"),
                    invoiceId: Optional("ABCD0EF1GHIJKLMNOPQRSTUVWXYZ"),
                    parentId: Optional("parentId"),
                    childItems: Optional([
                        "childItems"
                    ]),
                    productFormat: Optional("DIGITAL"),
                    productPath: Optional("sample-product"),
                    productType: Optional("BASE"),
                    listPrice: Optional(25),
                    freeTrialPeriod: Optional("freeTrialPeriod"),
                    period: Optional("period"),
                    periodCount: Optional(1),
                    periodEndDate: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    periodPrice: Optional(1.1),
                    shippingPrice: Optional(1.1),
                    totalPreShippingPrice: Optional(100),
                    itemTaxes: Optional([
                        InvoiceItemItemTaxesItem(
                            id: Optional("ABCDEF0G1HI2JK3LMN4OPQRSTU5V"),
                            itemId: Optional("AB0CDE1FGHIJKL2M3N4OPQRS5T6U"),
                            value: Optional(6),
                            taxRate: Optional(6),
                            taxType: Optional("US_SALES_TAX")
                        )
                    ]),
                    subscription: Optional(false),
                    autoRenew: Optional(true),
                    taxExempt: Optional(false),
                    quantity: Optional(4),
                    siblingPosition: Optional(1),
                    extendedItemDescription: Optional("Extended product description with additional details.")
                )
            ]),
            status: Optional(InvoiceStatus.canceled),
            language: Optional("en"),
            invoiceOrderType: Optional(Nullable<String>.value("invoiceOrderType")),
            invoiceSecret: Optional("TAX01ABCDEFGHIJ2KLMNOP3QRSTUV4WXYZABC5DEFGHIJKLMNOPQ"),
            invoiceType: Optional(InvoiceType.creditMemo),
            netTermsDays: Optional(Nullable<Int>.value(10)),
            orderApprovalType: Optional(Nullable<String>.value("orderApprovalType")),
            orderIsResumable: Optional(Nullable<Bool>.value(true)),
            orderReference: Optional("ABC012345-6789-01234"),
            paymentDate: Optional(Nullable<Date>.value(try! Date("2026-12-31T23:10:30Z", strategy: .iso8601))),
            paymentReceiverAddress: Optional(Address(
                id: Optional("ABC0DEFGHIJKL1MNOP23Q4RSTUVW"),
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional("Suite 100"),
                city: Optional("Metropolis"),
                region: Optional("CA"),
                postalCode: Optional("12345"),
                country: Optional("US"),
                regionCustom: Optional(Nullable<String>.value("regionCustom")),
                addressServiceId: Optional("addressServiceId")
            )),
            paymentReceiver: Optional(Contact(
                id: Optional("ABC0DEFGHI1JKL2MN3OPQRS4TUVW"),
                email: Optional("recipient@example.com"),
                firstName: Optional("John"),
                lastName: Optional("Smith"),
                fullName: Optional("John Smith"),
                companyName: Optional("Example Company"),
                phoneNumber: Optional("+1 555 000-0001"),
                website: Optional("https://example.com"),
                contactType: Optional("SHIP-TO"),
                contactServiceId: Optional("contactServiceId"),
                contactOrganizationId: Optional("contactOrganizationId")
            )),
            purchaser: Optional(Contact(
                id: Optional("ABC0DEFGHI1JKL2MN3OPQRS4TUVW"),
                email: Optional("recipient@example.com"),
                firstName: Optional("John"),
                lastName: Optional("Smith"),
                fullName: Optional("John Smith"),
                companyName: Optional("Example Company"),
                phoneNumber: Optional("+1 555 000-0001"),
                website: Optional("https://example.com"),
                contactType: Optional("SHIP-TO"),
                contactServiceId: Optional("contactServiceId"),
                contactOrganizationId: Optional("contactOrganizationId")
            )),
            purchaserAddress: Optional(Address(
                id: Optional("ABC0DEFGHIJKL1MNOP23Q4RSTUVW"),
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional("Suite 100"),
                city: Optional("Metropolis"),
                region: Optional("CA"),
                postalCode: Optional("12345"),
                country: Optional("US"),
                regionCustom: Optional(Nullable<String>.value("regionCustom")),
                addressServiceId: Optional("addressServiceId")
            )),
            purchaserOrganization: Optional(Organization(
                organizationId: Optional("ORGABCDEFGHIJKLMNOPQRST0U1VWX"),
                organizationName: Optional("Example Company"),
                organizationType: Optional("S Corporation"),
                organizationReference: Optional("REF-001")
            )),
            receiver: Optional(Contact(
                id: Optional("ABC0DEFGHI1JKL2MN3OPQRS4TUVW"),
                email: Optional("recipient@example.com"),
                firstName: Optional("John"),
                lastName: Optional("Smith"),
                fullName: Optional("John Smith"),
                companyName: Optional("Example Company"),
                phoneNumber: Optional("+1 555 000-0001"),
                website: Optional("https://example.com"),
                contactType: Optional("SHIP-TO"),
                contactServiceId: Optional("contactServiceId"),
                contactOrganizationId: Optional("contactOrganizationId")
            )),
            receiverAddress: Optional(Address(
                id: Optional("ABC0DEFGHIJKL1MNOP23Q4RSTUVW"),
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional("Suite 100"),
                city: Optional("Metropolis"),
                region: Optional("CA"),
                postalCode: Optional("12345"),
                country: Optional("US"),
                regionCustom: Optional(Nullable<String>.value("regionCustom")),
                addressServiceId: Optional("addressServiceId")
            )),
            receiverOrganization: Optional(Organization(
                organizationId: Optional("ORGABCDEFGHIJKLMNOPQRST0U1VWX"),
                organizationName: Optional("Example Company"),
                organizationType: Optional("S Corporation"),
                organizationReference: Optional("REF-001")
            )),
            refunds: Optional([
                "refunds"
            ]),
            reminderDate: Optional(Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))),
            shippingTotal: Optional(0),
            subTotal: Optional(59.8),
            siteId: Optional("ABC0DE1GHIJ2"),
            siteMainUrl: Optional(Nullable<String>.value("siteMainUrl")),
            siteSupportEmail: Optional(Nullable<String>.value("siteSupportEmail")),
            taxExemptionId: Optional(Nullable<String>.value("taxExemptionId")),
            taxRate: Optional(6),
            taxType: Optional("US_SALES_TAX"),
            totalOrderValue: Optional(63.39),
            totalDiscountValue: Optional(0),
            totalListPriceValue: Optional(Nullable<Double>.value(1.1)),
            totalTaxValue: Optional(3.59),
            updatedOn: Optional(Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))),
            version: Optional("2"),
            notes: Optional("Add notes here."),
            tagsJson: Optional("{\"costCenter\": \"CC-1042\", \"purchaseOrder\": \"PO-2026-Q2-0042\"}")
        )
        let response = try await client.invoices.retrieve(
            invoiceId: "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}