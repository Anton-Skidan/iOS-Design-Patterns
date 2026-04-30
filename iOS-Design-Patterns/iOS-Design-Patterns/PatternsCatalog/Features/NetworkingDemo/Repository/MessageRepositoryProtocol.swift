//
//  MessageRepositoryProtocol.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

protocol MessageRepositoryProtocol {
  func fetchMessage() async throws -> Message
}
