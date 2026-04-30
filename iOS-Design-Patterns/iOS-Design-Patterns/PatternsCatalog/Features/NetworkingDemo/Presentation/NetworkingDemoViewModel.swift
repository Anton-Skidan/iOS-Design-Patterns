//
//  NetworkingDemoViewModel.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation
internal import Combine

@MainActor
final class NetworkingDemoViewModel: ObservableObject {
  @Published var message: String = ""
  @Published var isLoading = false
  
  private let useCase: FetchMessageUseCase
  
  init(useCase: FetchMessageUseCase) {
    self.useCase = useCase
  }
  
  func load() async {
    isLoading = true
    defer { isLoading = false }
    
    do {
      let result = try await useCase.execute()
      message = result.message
    } catch {
      message = "Error"
    }
  }
}
