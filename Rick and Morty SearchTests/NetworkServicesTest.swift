//
//  NetworkServicesTest.swift
//  Rick and Morty Search
//
//  Created by Keli'i Martin on 12/23/25.
//

import Foundation
import Testing
@testable import Rick_and_Morty_Search
import XCTest

final class MockURLProtocol: URLProtocol {
    static var responseData: Data?
    static var statusCode: Int = 200
    static var error: Error?

    override class func canInit(with request: URLRequest) -> Bool {
        true
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        if let error = MockURLProtocol.error {
            client?.urlProtocol(self, didFailWithError: error)
        } else {
            let response = HTTPURLResponse(url: request.url!,
                                           statusCode: MockURLProtocol.statusCode,
                                           httpVersion: nil,
                                           headerFields: nil)!

            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)

            if let data = MockURLProtocol.responseData {
                client?.urlProtocol(self, didLoad: data)
            }
            client?.urlProtocolDidFinishLoading(self)
        }
    }

    override func stopLoading() { }
}

final class Rick_and_Morty_SearchTests: XCTestCase {
    func testSearchCharactersSuccess() async throws {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: config)
        let service = await NetworkService(session: session)

        let jsonResponse = """
        {
            "info": {
                "count": 1,
                "pages": 1,
                "next": null,
                "prev": null
            },
            "results": [
                { 
                    "id": 1, 
                    "name": "Rick Sanchez",
                    "status": "Alive",
                    "species": "Human",
                    "type": "",
                    "gender": "Male",
                    "origin": {
                        "name": "Earth",
                        "url": "https://test.com"
                    },
                    "location": {
                        "name": "Earth",
                        "url": "https://test.com"
                    },
                    "image": "https://test.com",
                    "episode": [
                        "https://test.com"
                    ],
                    "url": "https://test.com",
                    "created": "2017-11-04T18:48:46.250Z"
                }
            ]
        }
        """
        MockURLProtocol.responseData = jsonResponse.data(using: .utf8)
        MockURLProtocol.statusCode = 200
        MockURLProtocol.error = nil

        let characters = try await service.searchCharacters(name: "Rick Sanchez")
        XCTAssertEqual(characters.count, 1)
        XCTAssertEqual(characters.first?.name, "Rick Sanchez")
    }

    func testSearchCharactersServerError() async {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: config)
        let service = await NetworkService(session: session)

        MockURLProtocol.responseData = nil
        MockURLProtocol.statusCode = 500
        MockURLProtocol.error = nil

        do {
            _ = try await service.searchCharacters(name: "Morty")
            XCTFail("Expected error but got success")
        } catch {
            // Expected to catch an error due to server error status code 500
        }
    }
}
