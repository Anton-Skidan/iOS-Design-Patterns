//
//  FetchMessageUseCase.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

final class FetchMessageUseCase {
  private let repository: MessageRepositoryProtocol
  
  init(repository: MessageRepositoryProtocol) {
    self.repository = repository
  }
  
  func execute() async throws -> Message {
    try await repository.fetchMessage()
  }
}
