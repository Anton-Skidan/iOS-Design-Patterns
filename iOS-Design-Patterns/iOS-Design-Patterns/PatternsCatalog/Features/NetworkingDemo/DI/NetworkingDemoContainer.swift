//
//  NetworkingDemoContainer.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation

final class NetworkingDemoContainer {
  func makeViewModel(useMock: Bool = false) -> NetworkingDemoViewModel {
    let baseNetworkingSession: BaseNetworkingSessionProtocol = useMock
    ? MockSession()
    : NetworkSession()
    
    let client = NetworkClientServiceImp(baseNetworkingSession: baseNetworkingSession)
    let repo = MessageRepositoryImp(client: client)
    let useCase = FetchMessageUseCase(repository: repo)
    
    return NetworkingDemoViewModel(useCase: useCase)
  }
}
