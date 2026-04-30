//
//  NetworkClientServiceImp.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

final class NetworkClientServiceImp: NetworkClientProtocol {
  private let baseNetworkingSession: BaseNetworkingSessionProtocol
  private let decoder: JSONDecoder
  
  init(baseNetworkingSession: BaseNetworkingSessionProtocol,
       decoder: JSONDecoder = JSONDecoder()) {
    self.baseNetworkingSession = baseNetworkingSession
    self.decoder = decoder
  }
  
  func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
    let data = try await baseNetworkingSession.request(endpoint: endpoint)
    return try decoder.decode(T.self, from: data)
  }
}
