//
//  CachingDemoScreen.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 02.05.2026.
//

import Foundation
import SwiftUI

struct CachingDemoScreen: View {
  @StateObject var viewModel: CachingDemoViewModel
  
  var body: some View {
    VStack(spacing: 20) {
      if viewModel.isLoading {
        ProgressView()
      } else {
        Text(viewModel.message)
      }
      
      Button(AppTextConstants.cachingFeatureButtonTitle) {
        Task {
          await viewModel.load()
        }
      }
    }
    .padding()
    .navigationTitle(AppTextConstants.cachingFeatureTitle)
  }
}
