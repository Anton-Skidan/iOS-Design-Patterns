//
//  FeatureRegistry.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import Foundation
import SwiftUI

final class FeatureRegistry {
  static func makeFeatures(container: AppContainer) -> [DemoFeature] {
    [
      DemoFeature(
        title: AppTextConstants.networkingFeatureTitle,
        description: AppTextConstants.networkingFeatureDescription,
        makeView: {
          AnyView(
            NetworkingDemoScreen(
              viewModel: container.networkingDemo.makeViewModel()
            )
          )
        }
      ),
      
      DemoFeature(
        title: AppTextConstants.cachingFeatureTitle,
        description: AppTextConstants.cachingFeatureDescription,
        makeView: {
          AnyView(
            container.cachingDemo.makeScreen()
          )
        }
      )
    ]
  }
}
