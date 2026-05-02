//
//  CachingDemoContainer.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 02.05.2026.
//

import Foundation
import SwiftUI

final class CachingDemoContainer {
  func makeScreen() -> some View {
    let session = NetworkSession()
    let cachedSession = CachedSession(wrapped: session)
    
    let client = NetworkClientServiceImp(baseNetworkingSession: cachedSession)
    let repository = MessageRepositoryImp(client: client)
    let useCase = FetchMessageUseCase(repository: repository)
    
    let viewModel = CachingDemoViewModel(useCase: useCase)
    
    return CachingDemoScreen(viewModel: viewModel)
  }
}
