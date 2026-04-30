//
//  NetworkingProtocol.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

protocol BaseNetworkingSessionProtocol {
  func request(endpoint: Endpoint) async throws -> Data
}
