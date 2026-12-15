import Foundation
import Testing
import DFS

@Suite("EventsClient Wire Tests") struct EventsClientWireTests {
    @Test func listProcessed1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "events.get",
                  "result": "success",
                  "page": 1,
                  "limit": 50,
                  "nextPage": 1,
                  "total": 1,
                  "events": [
                    {
                      "id": "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
                      "processed": true,
                      "created": 1729545999690,
                      "type": "account.created",
                      "live": true,
                      "data": {
                        "id": "abcDEFgHiJklM1N-3OP9qRST",
                        "account": "abcDEFgHiJklM1N-3OP9qRST",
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
                          "country": "US",
                          "postalCode": "93101",
                          "region": "US-CA",
                          "company": "Company Name"
                        },
                        "language": "en",
                        "country": "US",
                        "lookup": {
                          "global": "ab-Cd9e8F6ghiJ-Okl3M3n"
                        },
                        "url": "https://user.test.onfastspring.com/account"
                      },
                      "event": "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB"
                    }
                  ],
                  "data": [
                    {
                      "id": "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
                      "processed": true,
                      "created": 1729545999690,
                      "type": "account.created",
                      "live": true,
                      "data": {
                        "id": "abcDEFgHiJklM1N-3OP9qRST",
                        "account": "abcDEFgHiJklM1N-3OP9qRST",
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
                          "country": "US",
                          "postalCode": "93101",
                          "region": "US-CA",
                          "company": "Company Name"
                        },
                        "language": "en",
                        "country": "US",
                        "lookup": {
                          "global": "ab-Cd9e8F6ghiJ-Okl3M3n"
                        },
                        "url": "https://user.test.onfastspring.com/account"
                      }
                    }
                  ],
                  "more": false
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
        let expectedResponse = GetEventsResponse(
            action: Optional("events.get"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(50),
            nextPage: Optional(1),
            total: Optional(1),
            events: Optional([
                GetEventsResponseEventsItem(
                    id: Optional("ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB"),
                    processed: Optional(true),
                    created: Optional(1729545999690),
                    type: Optional(EventType.accountCreated),
                    live: Optional(true),
                    data: Optional(GetEventsResponseEventsItemData(
                        id: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                        account: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                        contact: Optional(GetEventsResponseEventsItemDataContact(
                            first: Optional("First"),
                            last: Optional("Last"),
                            email: Optional("first.last@domain.com"),
                            company: Optional("Company Name"),
                            phone: Optional("555-555-5555"),
                            subscribed: Optional(true)
                        )),
                        address: Optional(GetEventsResponseEventsItemDataAddress(
                            addressLine1: Optional("123 Main Street"),
                            addressLine2: Optional("Apt. 456"),
                            city: Optional("Santa Barbara"),
                            country: Optional("US"),
                            postalCode: Optional("93101"),
                            region: Optional("US-CA"),
                            company: Optional("Company Name")
                        )),
                        language: Optional("en"),
                        country: Optional("US"),
                        lookup: Optional(GetEventsResponseEventsItemDataLookup(
                            global: Optional("ab-Cd9e8F6ghiJ-Okl3M3n")
                        )),
                        url: Optional("https://user.test.onfastspring.com/account")
                    )),
                    event: Optional("ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB")
                )
            ]),
            data: Optional([
                GetEventsResponseDataItem(
                    id: Optional("ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB"),
                    processed: Optional(true),
                    created: Optional(1729545999690),
                    type: Optional(EventType.accountCreated),
                    live: Optional(true),
                    data: Optional(InnerData(
                        id: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                        account: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                        contact: Optional(InnerDataContact(
                            first: Optional("First"),
                            last: Optional("Last"),
                            email: Optional("first.last@domain.com"),
                            company: Optional("Company Name"),
                            phone: Optional("555-555-5555"),
                            subscribed: Optional(true)
                        )),
                        address: Optional(InnerDataAddress(
                            addressLine1: Optional("123 Main Street"),
                            addressLine2: Optional("Apt. 456"),
                            city: Optional("Santa Barbara"),
                            country: Optional("US"),
                            postalCode: Optional("93101"),
                            region: Optional("US-CA"),
                            company: Optional("Company Name")
                        )),
                        language: Optional("en"),
                        country: Optional("US"),
                        lookup: Optional(InnerDataLookup(
                            global: Optional("ab-Cd9e8F6ghiJ-Okl3M3n")
                        )),
                        url: Optional("https://user.test.onfastspring.com/account")
                    ))
                )
            ]),
            more: Optional(false)
        )
        let response = try await client.events.listProcessed(
            begin: CalendarDate("2025-01-01")!,
            end: CalendarDate("2025-01-31")!,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listUnprocessed1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "action": "events.get",
                  "result": "success",
                  "page": 1,
                  "limit": 50,
                  "nextPage": 1,
                  "total": 1,
                  "events": [
                    {
                      "id": "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
                      "processed": false,
                      "created": 1729545999690,
                      "type": "account.created",
                      "live": true,
                      "data": {
                        "id": "abcDEFgHiJklM1N-3OP9qRST",
                        "account": "abcDEFgHiJklM1N-3OP9qRST",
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
                          "country": "US",
                          "postalCode": "93101",
                          "region": "US-CA",
                          "company": "Company Name"
                        },
                        "language": "en",
                        "country": "US",
                        "lookup": {
                          "global": "ab-Cd9e8F6ghiJ-Okl3M3n"
                        },
                        "url": "https://user.test.onfastspring.com/account"
                      },
                      "event": "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB"
                    }
                  ],
                  "data": [
                    {
                      "id": "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
                      "processed": true,
                      "created": 1729545999690,
                      "type": "account.created",
                      "live": true,
                      "data": {
                        "id": "abcDEFgHiJklM1N-3OP9qRST",
                        "account": "abcDEFgHiJklM1N-3OP9qRST",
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
                          "country": "US",
                          "postalCode": "93101",
                          "region": "US-CA",
                          "company": "Company Name"
                        },
                        "language": "en",
                        "country": "US",
                        "lookup": {
                          "global": "ab-Cd9e8F6ghiJ-Okl3M3n"
                        },
                        "url": "https://user.test.onfastspring.com/account"
                      }
                    }
                  ],
                  "more": false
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
        let expectedResponse = GetEventsResponseUnprocessed(
            action: Optional("events.get"),
            result: Optional("success"),
            page: Optional(1),
            limit: Optional(50),
            nextPage: Optional(1),
            total: Optional(1),
            events: Optional([
                GetEventsResponseUnprocessedEventsItem(
                    id: Optional("ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB"),
                    processed: Optional(false),
                    created: Optional(1729545999690),
                    type: Optional(EventType.accountCreated),
                    live: Optional(true),
                    data: Optional(GetEventsResponseUnprocessedEventsItemData(
                        id: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                        account: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                        contact: Optional(GetEventsResponseUnprocessedEventsItemDataContact(
                            first: Optional("First"),
                            last: Optional("Last"),
                            email: Optional("first.last@domain.com"),
                            company: Optional("Company Name"),
                            phone: Optional("555-555-5555"),
                            subscribed: Optional(true)
                        )),
                        address: Optional(GetEventsResponseUnprocessedEventsItemDataAddress(
                            addressLine1: Optional("123 Main Street"),
                            addressLine2: Optional("Apt. 456"),
                            city: Optional("Santa Barbara"),
                            country: Optional("US"),
                            postalCode: Optional("93101"),
                            region: Optional("US-CA"),
                            company: Optional("Company Name")
                        )),
                        language: Optional("en"),
                        country: Optional("US"),
                        lookup: Optional(GetEventsResponseUnprocessedEventsItemDataLookup(
                            global: Optional("ab-Cd9e8F6ghiJ-Okl3M3n")
                        )),
                        url: Optional("https://user.test.onfastspring.com/account")
                    )),
                    event: Optional("ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB")
                )
            ]),
            data: Optional([
                GetEventsResponseUnprocessedDataItem(
                    id: Optional("ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB"),
                    processed: Optional(true),
                    created: Optional(1729545999690),
                    type: Optional(EventType.accountCreated),
                    live: Optional(true),
                    data: Optional(InnerDataUnprocessed(
                        id: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                        account: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                        contact: Optional(InnerDataUnprocessedContact(
                            first: Optional("First"),
                            last: Optional("Last"),
                            email: Optional("first.last@domain.com"),
                            company: Optional("Company Name"),
                            phone: Optional("555-555-5555"),
                            subscribed: Optional(true)
                        )),
                        address: Optional(InnerDataUnprocessedAddress(
                            addressLine1: Optional("123 Main Street"),
                            addressLine2: Optional("Apt. 456"),
                            city: Optional("Santa Barbara"),
                            country: Optional("US"),
                            postalCode: Optional("93101"),
                            region: Optional("US-CA"),
                            company: Optional("Company Name")
                        )),
                        language: Optional("en"),
                        country: Optional("US"),
                        lookup: Optional(InnerDataUnprocessedLookup(
                            global: Optional("ab-Cd9e8F6ghiJ-Okl3M3n")
                        )),
                        url: Optional("https://user.test.onfastspring.com/account")
                    ))
                )
            ]),
            more: Optional(false)
        )
        let response = try await client.events.listUnprocessed(
            begin: CalendarDate("2025-01-01")!,
            end: CalendarDate("2025-01-31")!,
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
                  "id": "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
                  "processed": true,
                  "created": 1729545999690,
                  "type": "account.created",
                  "live": true,
                  "data": {
                    "id": "abcDEFgHiJklM1N-3OP9qRST",
                    "account": "abcDEFgHiJklM1N-3OP9qRST",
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
                      "country": "US",
                      "postalCode": "93101",
                      "region": "US-CA",
                      "regionCustom": "regionCustom",
                      "company": "Company Name"
                    },
                    "language": "en",
                    "country": "US",
                    "lookup": {
                      "global": "ab-Cd9e8F6ghiJ-Okl3M3n"
                    },
                    "url": "https://user.test.onfastspring.com/account"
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
        let expectedResponse = EventsUpdateResponse(
            id: Optional("ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB"),
            processed: Optional(true),
            created: Optional(1729545999690),
            type: Optional(EventType.accountCreated),
            live: Optional(true),
            data: Optional(EventsUpdateResponseData(
                id: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                account: Optional("abcDEFgHiJklM1N-3OP9qRST"),
                contact: Optional(EventsUpdateResponseDataContact(
                    first: Optional("First"),
                    last: Optional("Last"),
                    email: Optional("first.last@domain.com"),
                    company: Optional("Company Name"),
                    phone: Optional("555-555-5555"),
                    subscribed: Optional(true)
                )),
                address: Optional(EventsUpdateResponseDataAddress(
                    addressLine1: Optional("123 Main Street"),
                    addressLine2: Optional("Apt. 456"),
                    city: Optional("Santa Barbara"),
                    country: Optional("US"),
                    postalCode: Optional("93101"),
                    region: Optional("US-CA"),
                    regionCustom: Optional("regionCustom"),
                    company: Optional("Company Name")
                )),
                language: Optional("en"),
                country: Optional("US"),
                lookup: Optional(EventsUpdateResponseDataLookup(
                    global: Optional("ab-Cd9e8F6ghiJ-Okl3M3n")
                )),
                url: Optional("https://user.test.onfastspring.com/account")
            ))
        )
        let response = try await client.events.update(
            eventId: "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
            request: .init(processed: true),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}