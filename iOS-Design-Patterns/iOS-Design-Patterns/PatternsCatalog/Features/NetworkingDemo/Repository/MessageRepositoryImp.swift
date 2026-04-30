//
//  MessageRepositoryImp.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

final class MessageRepositoryImp: MessageRepositoryProtocol {
  private let client: NetworkClientProtocol
  
  init(client: NetworkClientProtocol) {
    self.client = client
  }
  
  func fetchMessage() async throws -> Message {
    try await client.request(Endpoint(path: "/message", method: "GET"))
  }
}
