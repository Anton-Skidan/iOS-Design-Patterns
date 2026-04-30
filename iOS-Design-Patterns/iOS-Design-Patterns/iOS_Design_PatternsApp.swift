//
//  iOS_Design_PatternsApp.swift
//  iOS-Design-Patterns
//
//  Created by Anton Skidan on 30.04.2026.
//

import SwiftUI

@main
struct iOS_Design_PatternsApp: App {
  private let container = AppContainer()
  
  var body: some Scene {
    WindowGroup {
      FeaturesListView(
        features: FeatureRegistry.makeFeatures(container: container)
      )
    }
  }
}
