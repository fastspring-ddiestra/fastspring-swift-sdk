import Foundation
import Testing
import DFS

@Suite("JobsClient Wire Tests") struct JobsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "id": "JOBABCDEFGHIJKLMNOPQRS1TUVWX",
                    "status": "COMPLETE",
                    "name": "RevenueReport",
                    "created": "2025-01-01T12:10:01Z",
                    "completeDate": "2025-01-01T12:11:01Z",
                    "downloadUrl": "https://api.fastspring.com/data/v1/downloads/JOBABCDEFGHIJKLMNOPQRS1TUVWX",
                    "notificationEmails": [
                      "jane.doe@example.com"
                    ]
                  },
                  {
                    "id": "JOBABCDEFGHIJKLMNOPQRS1TUVYZ",
                    "status": "COMPLETE",
                    "name": "SubscriptionReport",
                    "created": "2025-01-01T12:12:01Z",
                    "completeDate": "2025-01-01T12:13:01Z",
                    "downloadUrl": "https://api.fastspring.com/data/v1/downloads/JOBABCDEFGHIJKLMNOPQRS1TUVYZ",
                    "notificationEmails": [
                      "jane.doe@example.com"
                    ]
                  }
                ]
                """#.utf8
            )
        )
        let client = DFSClient(
            baseURL: "https://api.fern.com",
            username: "<username>",
            password: "<password>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            GetJobsResponseItem(
                id: Optional("JOBABCDEFGHIJKLMNOPQRS1TUVWX"),
                status: Optional("COMPLETE"),
                name: Optional("RevenueReport"),
                created: Optional("2025-01-01T12:10:01Z"),
                completeDate: Optional("2025-01-01T12:11:01Z"),
                downloadUrl: Optional("https://api.fastspring.com/data/v1/downloads/JOBABCDEFGHIJKLMNOPQRS1TUVWX"),
                notificationEmails: Optional([
                    "jane.doe@example.com"
                ])
            ),
            GetJobsResponseItem(
                id: Optional("JOBABCDEFGHIJKLMNOPQRS1TUVYZ"),
                status: Optional("COMPLETE"),
                name: Optional("SubscriptionReport"),
                created: Optional("2025-01-01T12:12:01Z"),
                completeDate: Optional("2025-01-01T12:13:01Z"),
                downloadUrl: Optional("https://api.fastspring.com/data/v1/downloads/JOBABCDEFGHIJKLMNOPQRS1TUVYZ"),
                notificationEmails: Optional([
                    "jane.doe@example.com"
                ])
            )
        ]
        let response = try await client.data.v1.jobs.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func retrieve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "JOBABCDEFGHIJKLMNOPQRS1TUVWX",
                  "status": "COMPLETE",
                  "name": "RevenueReport",
                  "created": "2025-01-01T12:11:01",
                  "completeDate": "2025-01-01T12:12:35",
                  "downloadUrl": "https://api.fastspring.com/data/v1/downloads/JOBABCDEFGHIJKLMNOPQRS1TUVWX",
                  "notificationEmails": [
                    "jane.doe@example.com"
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
        let expectedResponse = GetJobIdResponse(
            id: Optional("JOBABCDEFGHIJKLMNOPQRS1TUVWX"),
            status: Optional("COMPLETE"),
            name: Optional("RevenueReport"),
            created: Optional("2025-01-01T12:11:01"),
            completeDate: Optional("2025-01-01T12:12:35"),
            downloadUrl: Optional("https://api.fastspring.com/data/v1/downloads/JOBABCDEFGHIJKLMNOPQRS1TUVWX"),
            notificationEmails: Optional([
                "jane.doe@example.com"
            ])
        )
        let response = try await client.data.v1.jobs.retrieve(
            jobId: "JOBABCDEFGHIJKLMNOPQRS1TUVWX",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}