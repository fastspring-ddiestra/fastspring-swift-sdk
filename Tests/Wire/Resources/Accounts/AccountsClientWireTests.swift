import Foundation
import Testing
import DFS

@Suite("AccountsClient Wire Tests") struct AccountsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "account.getall",
                  "result": "success",
                  "page": 1,
                  "limit": 50,
                  "nextPage": 2,
                  "total": 2,
                  "accounts": [
                    "aAB0cdefGHiJkL0m8n8OpQ",
                    "rST2uv1wXy279zABCd_E2f"
                  ]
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
        let expectedResponse = GetAllAccounts(
            action: Optional("account.getall"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(50),
            nextPage: Optional(2),
            total: Optional(2),
            accounts: Optional([
                GetAllAccountsAccountsItem.string(
                    "aAB0cdefGHiJkL0m8n8OpQ"
                ),
                GetAllAccountsAccountsItem.string(
                    "rST2uv1wXy279zABCd_E2f"
                )
            ])
        )
        let response = try await client.accounts.list(
            email: "first.last@domain.com",
            custom: "customKey",
            global: "ab-Cd9e8F6ghiJ-Okl3M3n",
            orderId: "aAB0cdefGHiJkL0m8n8OpQ",
            orderReference: "ABC230906-7581-30108",
            subscriptionId: "84a1bCDEf86g_-HijK_LMN",
            products: "product-testing",
            refunds: "true",
            limit: 50,
            page: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "account": "abcDEFgHiJklM1N-3OP9q",
                  "id": "abcDEFgHiJklM1N-3OP9q",
                  "action": "account.create",
                  "result": "success"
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
        let expectedResponse = CreateOneAccountResponse(
            account: Optional("abcDEFgHiJklM1N-3OP9q"),
            id: Optional("abcDEFgHiJklM1N-3OP9q"),
            action: Optional("account.create"),
            result: Optional("success")
        )
        let response = try await client.accounts.create(
            request: .init(contact: CreateOneAccountRequestContact(
                first: "First",
                last: "Last",
                email: "first.last@domain.com"
            )),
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
                  "id": "abcDEFgHiJklM1N-3OP9q",
                  "account": "abcDEFgHiJklM1N-3OP9q",
                  "action": "account.get",
                  "contact": {
                    "first": "First",
                    "last": "Last",
                    "email": "first.last@domain.com",
                    "company": "Company Name",
                    "phone": "555-555-5555",
                    "subscribed": true
                  },
                  "address": {
                    "addressLine1": "123 Main Street",
                    "addressLine2": "Apt. 456",
                    "city": "Santa Barbara",
                    "region": "US-CA",
                    "regionCustom": "California",
                    "postalCode": "93101",
                    "company": "Company Name"
                  },
                  "language": "en",
                  "country": "US",
                  "lookup": {
                    "global": "ab-Cd9e8F6ghiJ-Okl3M3n",
                    "custom": "customKey"
                  },
                  "url": "https://user.test.onfastspring.com/account",
                  "payment": {
                    "methods": 1,
                    "active": 1
                  },
                  "orders": [
                    "aAB0cdefGHiJkL0m8n8OpQ",
                    "rST2uv1wXy279zABCd_E2f"
                  ],
                  "subscriptions": [
                    "84a1bCDEf86g_-HijK_LMN"
                  ],
                  "charges": [
                    {
                      "currency": "USD",
                      "total": 100,
                      "payoutCurrency": "USD",
                      "totalInPayoutCurrency": 100,
                      "status": "successful",
                      "order": "aAB0cdefGHiJkL0m8n8OpQ",
                      "orderReference": "ABC230906-7581-30108",
                      "subscription": "84a1bCDEf86g_-HijK_LMN",
                      "timestamp": 1693959029538,
                      "timestampValue": 1693959029538,
                      "timestampInSeconds": 1693959029,
                      "timestampDisplay": "8/2/24",
                      "timestampDisplayISO8601": "2024-08-02"
                    }
                  ],
                  "subscribed": true,
                  "result": "success",
                  "taxExemptionData": "US-12345678"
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
        let expectedResponse = GetOneAccount(
            id: "abcDEFgHiJklM1N-3OP9q",
            account: "abcDEFgHiJklM1N-3OP9q",
            action: Optional("account.get"),
            contact: Optional(GetOneAccountContact(
                first: Optional("First"),
                last: Optional("Last"),
                email: Optional("first.last@domain.com"),
                company: Optional("Company Name"),
                phone: Optional("555-555-5555"),
                subscribed: Optional(true)
            )),
            address: Optional(GetOneAccountAddress(
                addressLine1: Optional("123 Main Street"),
                addressLine2: Optional("Apt. 456"),
                city: Optional("Santa Barbara"),
                region: Optional("US-CA"),
                regionCustom: Optional("California"),
                postalCode: Optional("93101"),
                company: Optional("Company Name")
            )),
            language: Optional("en"),
            country: Optional("US"),
            lookup: Optional(GetOneAccountLookup(
                global: Optional("ab-Cd9e8F6ghiJ-Okl3M3n"),
                custom: Optional("customKey")
            )),
            url: Optional("https://user.test.onfastspring.com/account"),
            payment: Optional(GetOneAccountPayment(
                methods: Optional(1),
                active: Optional(1)
            )),
            orders: Optional([
                "aAB0cdefGHiJkL0m8n8OpQ",
                "rST2uv1wXy279zABCd_E2f"
            ]),
            subscriptions: Optional([
                "84a1bCDEf86g_-HijK_LMN"
            ]),
            charges: Optional([
                RetrieveCharges(
                    currency: Optional("USD"),
                    total: Optional(100),
                    payoutCurrency: Optional("USD"),
                    totalInPayoutCurrency: Optional(100),
                    status: Optional(RetrieveChargesStatus.successful),
                    order: Optional("aAB0cdefGHiJkL0m8n8OpQ"),
                    orderReference: Optional("ABC230906-7581-30108"),
                    subscription: Optional(Nullable<String>.value("84a1bCDEf86g_-HijK_LMN")),
                    timestamp: Optional(1693959029538),
                    timestampValue: Optional(1693959029538),
                    timestampInSeconds: Optional(1693959029),
                    timestampDisplay: Optional("8/2/24"),
                    timestampDisplayIso8601: Optional(CalendarDate("2024-08-02")!)
                )
            ]),
            subscribed: Optional(true),
            result: Optional("success"),
            taxExemptionData: Optional("US-12345678")
        )
        let response = try await client.accounts.retrieve(
            accountId: "abcDEFgHiJklM1N-3OP9q",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "abcDEFgHiJklM1N-3OP9q",
                  "account": "abcDEFgHiJklM1N-3OP9q",
                  "action": "account.update",
                  "result": "success",
                  "accounts": [
                    {
                      "id": "abcDEFgHiJklM1N-3OP9q",
                      "account": "abcDEFgHiJklM1N-3OP9q",
                      "action": "account.update",
                      "result": "success"
                    }
                  ]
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
        let expectedResponse = UpdateOneAccountResponse(
            id: Optional("abcDEFgHiJklM1N-3OP9q"),
            account: Optional("abcDEFgHiJklM1N-3OP9q"),
            action: Optional("account.update"),
            result: Optional("success"),
            accounts: Optional([
                RetrieveUpdateAccountResponse(
                    id: Optional("abcDEFgHiJklM1N-3OP9q"),
                    account: Optional("abcDEFgHiJklM1N-3OP9q"),
                    action: Optional("account.update"),
                    result: Optional("success")
                )
            ])
        )
        let response = try await client.accounts.update(
            accountId: "account_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func retrieveAuthenticate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accounts": [
                    {
                      "action": "account.authenticate.get",
                      "result": "success",
                      "account": "abcDEFgHiJklM1N-3OP9q",
                      "expires": "2024-09-17T15:15:35.366",
                      "url": "https://company.onfastspring.com/account/50HsQS1-QcOR3dzEF_rm3w/ydYUZOVrQ24"
                    }
                  ]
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
        let expectedResponse = AuthenticateAccount(
            accounts: Optional([
                RetrieveAuthenticateAccount(
                    action: Optional("account.authenticate.get"),
                    result: Optional("success"),
                    account: Optional("abcDEFgHiJklM1N-3OP9q"),
                    expires: Optional("2024-09-17T15:15:35.366"),
                    url: Optional("https://company.onfastspring.com/account/50HsQS1-QcOR3dzEF_rm3w/ydYUZOVrQ24")
                )
            ])
        )
        let response = try await client.accounts.retrieveAuthenticate(
            accountId: "abcDEFgHiJklM1N-3OP9q",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}