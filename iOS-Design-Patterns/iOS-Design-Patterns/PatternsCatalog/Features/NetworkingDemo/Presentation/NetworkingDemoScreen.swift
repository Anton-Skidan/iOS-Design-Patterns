//
//  NetworkingDemoScreen.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import SwiftUI

struct NetworkingDemoScreen: View {
  @StateObject var viewModel: NetworkingDemoViewModel
  
  var body: some View {
    VStack(spacing: 16) {
      if viewModel.isLoading {
        ProgressView()
      } else {
        Text(viewModel.message)
      }
      
      Button(AppTextConstants.networkButtonTitle) {
        Task {
          await viewModel.load()
        }
      }
    }
    .padding()
  }
}

#Preview {
  NetworkingDemoScreen(
    viewModel: NetworkingDemoViewModel(
      useCase: .init(
        repository: MessageRepositoryImp(
          client: NetworkClientServiceImp(
            baseNetworkingSession: MockSession()
          )
        )
      )
    )
  )
}
