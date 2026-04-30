//
//  NetworkSession.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

final class NetworkSession: BaseNetworkingSessionProtocol {
  func request(endpoint: Endpoint) async throws -> Data {
    guard let url = URL(string: "https://api.example.com\(endpoint.path)") else {
      throw URLError(.badURL)
    }
    
    var request = URLRequest(url: url)
    request.httpMethod = endpoint.method
    
    let (data, _) = try await URLSession.shared.data(for: request)
    return data
  }
}
