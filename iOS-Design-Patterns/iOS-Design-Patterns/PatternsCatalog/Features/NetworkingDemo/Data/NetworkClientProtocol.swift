//
//  NetworkClientProtocol.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

protocol NetworkClientProtocol {
  func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}
