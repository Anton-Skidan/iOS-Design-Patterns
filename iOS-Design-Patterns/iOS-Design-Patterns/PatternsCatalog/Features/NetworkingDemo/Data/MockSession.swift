//
//  MockSession.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

final class MockSession: BaseNetworkingSessionProtocol {
  func request(endpoint: Endpoint) async throws -> Data {
    return Data("{\"message\": \"Mock response\"}".utf8)
  }
}
