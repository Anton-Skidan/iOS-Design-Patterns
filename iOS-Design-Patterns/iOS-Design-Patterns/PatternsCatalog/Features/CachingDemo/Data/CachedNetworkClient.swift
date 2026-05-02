//
//  CachedNetworkClient.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 02.05.2026.
//

import Foundation

final class CachedSession: BaseNetworkingSessionProtocol {
  private let wrapped: BaseNetworkingSessionProtocol
  private var cache: [String: Data] = [:]
  
  init(wrapped: BaseNetworkingSessionProtocol) {
    self.wrapped = wrapped
  }
  
  func request(endpoint: Endpoint) async throws -> Data {
    let key = cacheKey(for: endpoint)
    
    if let cached = cache[key] {
      return cached
    }
    
    let data = try await wrapped.request(endpoint: endpoint)
    
    cache[key] = data
    
    return data
  }
  
  private func cacheKey(for endpoint: Endpoint) -> String {
    "\(endpoint.method)_\(endpoint.path)"
  }
}
